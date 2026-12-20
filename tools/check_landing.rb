# Checks the landing page's words: every language in _data/landing has the keys
# of uk.yml, no more and no fewer, lists of the same length, and no empty text.
# GitHub Actions do not run for this account, so it is run by hand before a push:
#
#   ruby tools/check_landing.rb
#
# It exits with 1 and names each difference when there is one.
require 'yaml'

DIR = File.expand_path('../_data/landing', __dir__)
SOURCE = 'uk'

# Every path to a text: "hero.chart.plan", "faq.items[2].q".
def paths(node, at = '', into = {})
  case node
  when Hash then node.each { |key, value| paths(value, at.empty? ? key.to_s : "#{at}.#{key}", into) }
  when Array then node.each_with_index { |value, index| paths(value, "#{at}[#{index}]", into) }
  else into[at] = node
  end
  into
end

files = Dir[File.join(DIR, '*.yml')].sort
abort "no #{SOURCE}.yml in #{DIR}" unless files.any? { |file| File.basename(file, '.yml') == SOURCE }

words = files.to_h { |file| [File.basename(file, '.yml'), paths(YAML.safe_load_file(file))] }
source = words.fetch(SOURCE)
problems = []

words.each do |language, texts|
  (source.keys - texts.keys).each { |path| problems << "#{language}: missing #{path}" }
  (texts.keys - source.keys).each { |path| problems << "#{language}: not in #{SOURCE}.yml: #{path}" }
  texts.each do |path, text|
    problems << "#{language}: empty #{path}" if text.to_s.strip.empty?
  end
end

if problems.empty?
  puts "#{words.size} languages (#{words.keys.join(' ')}), #{source.size} texts each: the same keys, none empty."
else
  puts problems
  exit 1
end
