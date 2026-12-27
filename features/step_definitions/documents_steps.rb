# Steps of features/documents.feature.
#
# A path is a code span such as `lib/a.rb` whose first part is a file or folder
# at the top of the project. One that git ignores is a build result. One listed
# in .docs-elsewhere, with a tab and a reason, belongs to another project.

Given("the living documents of the project") do
  # Records describe the past, and plans name files that are not built yet.
  @documents = Dir["*.md", "docs/**/*.md"].reject { |f| f.start_with?("docs/record/", "docs/journal", "docs/tasks/", "docs/backlog/tasks/") }
  raise "the project has no document" if @documents.empty?
end

When("each relative link and each path of the project in them is followed") do
  elsewhere = File.exist?(".docs-elsewhere") ? File.readlines(".docs-elsewhere").map { |l| l.split("\t").first } : []
  there = ->(file, target) { File.exist?(target) || File.exist?(File.join(File.dirname(file), target)) }
  @dead = @documents.flat_map do |file|
    text = File.read(file, encoding: "UTF-8").gsub(/^ *(```|~~~).*?^ *\1/m, "")
    paths = text.scan(/`([\w.@+-]+(?:\/[\w.@+-]+)+\/?)`/).flatten
                .select { |path| File.exist?(path.split("/").first) }
                .reject { |path| there.(file, path) || elsewhere.include?(path) || system("git", "check-ignore", "-q", path) }
    links = text.gsub(/`[^`\n]*`/, "").scan(/\]\(<?([^)\s>]+)>?(?:\s+"[^"]*")?\)/).flatten
                .reject { |link| link.match?(/\A(#|\/|[a-z][a-z0-9+.-]*:)/i) }
                .reject { |link| File.exist?(File.join(File.dirname(file), link.sub(/#.*/, "").gsub("%20", " "))) }
    (paths + links).uniq.map { |target| "#{file}: #{target}" }
  end
end

Then("every one leads to a file or a folder") do
  raise "nothing is there:\n#{@dead.join("\n")}" unless @dead.empty?
end
