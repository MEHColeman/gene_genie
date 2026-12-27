# Runbook

How the gem is installed, published, taken back and restored. It is a library,
so nothing runs as a service.

## Install

**To use it:** follow "Installation" in `README.md`. Version 0.4.0 comes from GitHub, because rubygems.org holds versions up to 0.1.1 only.

**To work on it:**

1. Clone the repository and install Ruby 3.1 or later.
2. Run `bundle install`.
3. Run `bundle exec rspec` and `bundle exec rubocop`.

## Deploy

A program that takes the gem from GitHub gets the tip of `master` at its next `bundle update`. So a merge reaches those programs before any version is published.

To publish a version on rubygems.org:

1. Change the number in `lib/gene_genie/version.rb`, and add the version to `CHANGELOG.md`. Merge both into `master`.
2. Check that the CI run on `master` passed.
3. In a clean checkout of `master`, run `bundle exec rake build`. It writes the gem file into `pkg/`. Look at what is in it.
4. Run `bundle exec rake release`. It makes the tag, pushes it to GitHub and publishes the gem. It needs the owner's rubygems.org account and its second sign-in step.
5. Correct "Installation" in `README.md`, which says what rubygems.org holds.

These steps come from the tasks that Bundler adds in the `Rakefile`. They have not been tried with version 0.4.0.

## Roll back

- **A change on `master`:** on a new branch, run `git revert <commit>`, or `git revert -m 1 <merge commit>` for a merge. Open the pull request and merge it.
- **A published version:** publish a corrected version with a higher number. When the bad version does harm, also run `gem yank gene_genie -v <version>`. The number of a withdrawn version cannot be used again.
- **In your own program:** name an earlier commit with `ref:` in the `Gemfile`, then run `bundle install`.

## Back up and restore

GitHub holds the code, and rubygems.org holds the published versions. To restore a copy, clone the repository again. The gem stores no data.

## When something is wrong

- `gem install gene_genie` gives a library that does not match the README: it is version 0.1.1. Install from GitHub.
- A run does not end: a target was given alone and is never reached. Add `max_generations:` or `max_time:`.
- `ArgumentError` from `Genie.new`: give one scoring function, and put braces around the template.
- Two runs differ: give both the same `seed:`, and do not stop them with `max_time:`.
- The lint step fails on a change that is not at fault: the newest RuboCop has a new rule.
