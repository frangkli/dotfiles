# `*` replaces arrays, so keep existing hooks in place and append only missing managed ones.
# Codex stores hook trust by position.
.[0] as $current | .[1] as $managed
| $current * $managed
| .hooks = reduce ($managed.hooks | to_entries[]) as $event ($current.hooks // {};
    (.[$event.key] // []) as $existing
    | .[$event.key] = $existing + [
        $event.value[] as $group
        | select(any($existing[]; .matcher == $group.matcher and $group.hooks - .hooks == []) | not)
        | $group
      ])
