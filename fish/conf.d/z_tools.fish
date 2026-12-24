# Shell integration of mise, atuin and zoxide. Each tool prints its own setup,
# so the shell always runs the setup of the version that is installed. Named
# z_ to come after profile.fish, which puts the tools on PATH.

# mise first: on the workstation the other tools are installed through it.
if not command -q mise
    # nothing to set up
else if status is-interactive
    mise activate fish | source
else
    # a script needs the tools, not the hook that follows the directory
    mise activate fish --shims | source
end

if status is-interactive
    command -q atuin; and atuin init fish --disable-up-arrow | source
    command -q zoxide; and zoxide init fish | source
end
