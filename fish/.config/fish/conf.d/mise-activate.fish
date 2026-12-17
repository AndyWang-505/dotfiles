# Named after the file Homebrew's mise puts in fish's vendor_conf.d, so fish
# sources this one instead: that one activates mise in every fish, this one only
# in interactive shells. Tide renders every prompt in a background `fish -c`
# that loads conf.d too, and it already gets PATH from its parent.
#
# Runs after 00-path.fish, so mise's tools land in front of brew's. A project's
# .nvmrc or .node-version switches Node on cd; see mise/.config/mise/config.toml.
if status is-interactive; and type -q mise
    mise activate fish | source
end
