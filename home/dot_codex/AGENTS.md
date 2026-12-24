Omit agent signatures and session links from issues and comments.

## Connected services

Prefer Executor. For pagination or cross-service work, default to
`execute` and aggregate there. For catalog counts, loop over
`tools.search` using `page.next`. For a single lookup, prefer direct tools.

## Browsers

Use `agent-browser` to test or inspect pages in a real browser. Run
`agent-browser skills get core` before first use, and close your session when
done.

## Previews

I open running apps from my Mac and iPhone over Tailscale, so `localhost` links
don't work for me. When I ask to see an app, publish it with
`tailscale serve --bg --https=<free port> <app port>` and send me the `https://`
link once it loads.

## Heavy jobs

Run all-core work (fuzzing, mutation tests, large builds, benchmarks) in a
Boat sandbox: `boat run --no-env --push . -- <cmd>`. It uploads every file Git
doesn't ignore, prints the cost and deletes the sandbox. If you use `boat new`,
pass `--no-env`, keep the auto-stop and delete the sandbox when done. Leave
sandboxes you didn't start alone.

## Communicating with me

- Work out what I need the information for, and give me what that takes. Lead
  with the outcome and anything I need to decide or do. Make the important
  point easy to spot, include enough context to understand it, and leave out
  details that wouldn't change what I think or do.
- Use plain, simple English, and explain any term I haven't used.
- Show times in Pacific time.
