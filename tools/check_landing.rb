# Checks the landing page's words: every language in _data/landing has the keys
# of uk.yml, no more and no fewer, none of them twice, lists of the same length,
# and every value a text that is not empty (`more: yes` is a boolean: quote it).
# A translation has the numbers of the Ukrainian text and no Cyrillic letters.
# GitHub Actions do not run for this account, so it is run by hand before a push:
#
#   ruby tools/check_landing.rb
#
# It exits with 1 and names each difference when there is one.
require 'date'
require 'yaml'

DIR = File.expand_path('../_data/landing', __dir__)
SOURCE = 'uk'
# The languages the README says are written: add each new one here.
WRITTEN = %w[uk en].freeze
# An example in money: each language has its own currency, so its own amounts.
OWN_NUMBERS = /\Awidgets\.sample\.attention\[1\]\./

# Every path to a text: "hero.chart.plan", "faq.items[2].q".
def paths(node, at = '', into = {})
  case node
  when Hash then node.each { |key, value| paths(value, at.empty? ? key.to_s : "#{at}.#{key}", into) }
  when Array then node.each_with_index { |value, index| paths(value, "#{at}[#{index}]", into) }
  else into[at] = node
  end
  into
end

# The keys written twice in one mapping, with their lines: YAML keeps the last
# one and says nothing.
def repeated(node)
  keys = node.is_a?(Psych::Nodes::Mapping) ? node.children.each_slice(2).map(&:first) : []
  twice = keys.group_by(&:value).values.select { |same| same.size > 1 }
  twice.map { |same| "#{same.first.value} (lines #{same.map { |key| key.start_line + 1 }.join(', ')})" } +
    (node.children || []).flat_map { |child| repeated(child) }
end

# The numbers in a text, in any order: "1,500", "1.500" and "1 500" (a no-break
# space) are one number, and so are "7,5" and "7.5".
def numbers(text)
  text.gsub(/(?<=\d)[.,\u00A0\u202F](?=\d{3}(?!\d))/, '').scan(/\d+(?:[.,]\d+)?/).map { |number| number.tr(',', '.') }.sort
end

files = Dir[File.join(DIR, '*.yml')].to_h { |file| [File.basename(file, '.yml'), file] }.sort.to_h
absent = WRITTEN - files.keys
abort "no #{absent.join(', ')} in #{DIR}" unless absent.empty?

words = files.transform_values { |file| paths(YAML.safe_load_file(file, permitted_classes: [Date, Time, Symbol])) }
source = words.fetch(SOURCE)
problems = []

words.each do |language, texts|
  repeated(YAML.parse_file(files[language])).each { |key| problems << "#{language}: written twice: #{key}" }
  (source.keys - texts.keys).each { |path| problems << "#{language}: missing #{path}" }
  (texts.keys - source.keys).each { |path| problems << "#{language}: not in #{SOURCE}.yml: #{path}" }
  texts.each do |path, text|
    next problems << "#{language}: not a text: #{path} (#{text.inspect})" unless text.is_a?(String)

    problems << "#{language}: empty #{path}" if text.strip.empty?
    next if language == SOURCE

    problems << "#{language}: Cyrillic in #{path}" if text.match?(/\p{Cyrillic}/)
    original = source[path]
    next if !original.is_a?(String) || path.match?(OWN_NUMBERS) || numbers(text) == numbers(original)

    problems << "#{language}: numbers in #{path}: #{numbers(text).join(' ')}, in #{SOURCE}.yml: #{numbers(original).join(' ')}"
  end
end

if problems.empty?
  puts "#{words.size} languages (#{words.keys.join(' ')}), #{source.size} texts each: the same keys and numbers, none empty."
else
  puts problems
  exit 1
end
