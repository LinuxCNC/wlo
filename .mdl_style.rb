require 'json'

all

# Strip // and /* */ comments from .markdownlint.jsonc and parse
raw = File.read('.markdownlint.jsonc')
clean = raw.gsub(%r{//.*$}, '').gsub(%r{/\*.*?\*/}m, '')
config = JSON.parse(clean)

config.each do |key, val|
  next unless key.match?(/^MD\d{3}$/i)
  rule_id = key.upcase

  if val == false
    exclude_rule rule_id
  elsif val.is_a?(Hash)
    # Convert JSON keys to Ruby symbols for mdl rule parameters
    params = val.transform_keys(&:to_sym)
    rule rule_id, params
  end
end
