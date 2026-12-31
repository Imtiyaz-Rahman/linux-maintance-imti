#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -eq 0 ]]; then
  echo "Do not run this installer as root."
  echo "Run it as your normal user so lazyupdate is installed in your home directory."
  exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -r /etc/os-release ]]; then
  echo "Unable to detect the operating system: /etc/os-release is missing."
  exit 1
fi

# shellcheck disable=SC1091
source /etc/os-release

case "${ID:-}" in
  arch)
    maintenance_script="${SCRIPT_DIR}/arch-maintance/maintenance.sh"
    distribution_name="Arch Linux"
    ;;
  linuxmint)
    maintenance_script="${SCRIPT_DIR}/ubuntu-maintance/maintenance.sh"
    distribution_name="Linux Mint"
    ;;
  *)
    echo "Unsupported distribution: ${PRETTY_NAME:-unknown}"
    echo "This installer currently supports Arch Linux and Linux Mint."
    exit 1
    ;;
esac

if [[ ! -f "${maintenance_script}" ]]; then
  echo "Maintenance script not found:"
  echo "  ${maintenance_script}"
  exit 1
fi

install_dir="${HOME}/.local/bin"
lazyupdate_path="${install_dir}/lazyupdate"
mkdir -p "${install_dir}"

if [[ -e "${lazyupdate_path}" ]]; then
  read -r -p "${lazyupdate_path} already exists. Replace it? [y/N] " replace
  if [[ ! "${replace}" =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 0
  fi
fi

install -m 755 "${maintenance_script}" "${lazyupdate_path}"

user_shell="${SHELL##*/}"
if [[ "${user_shell}" == "zsh" ]] && command -v zsh >/dev/null 2>&1; then
  shell_config="${HOME}/.zshrc"
else
  user_shell="bash"
  shell_config="${HOME}/.bashrc"
fi

path_export='export PATH="$HOME/.local/bin:$PATH"'
if [[ ":${PATH}:" != *":${install_dir}:" ]]; then
  touch "${shell_config}"
  if ! awk -v install_dir="${install_dir}" '
    /^[[:space:]]*(export[[:space:]]+)?PATH=/ &&
    (index($0, install_dir) ||
     index($0, "$HOME/.local/bin") ||
     index($0, "${HOME}/.local/bin")) {
      found = 1
    }
    END { exit !found }
  ' "${shell_config}"; then
    {
      echo
      echo "# Added by linux-maintance-imti setup-lazyupdate.sh"
      echo "${path_export}"
    } >> "${shell_config}"
    path_message="PATH update added to ${shell_config}. Open a new terminal or run: source ${shell_config}"
  else
    path_message="~/.local/bin is already configured in ${shell_config}."
  fi
else
  path_message="~/.local/bin is already in PATH."
fi

echo
echo "lazyupdate was installed for ${distribution_name}:"
echo "  ${lazyupdate_path}"
echo "Shell configuration: ${shell_config} (${user_shell})"
echo "${path_message}"
echo
echo "lazyupdate will show a confirmation prompt before making changes."
echo "It uses sudo when the selected maintenance script needs administrator access."
echo
echo "Installation complete."
echo "Open a new terminal, then run:"
echo "  lazyupdate"
