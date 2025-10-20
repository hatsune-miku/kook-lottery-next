# frozen_string_literal: true

require 'net/http'
require 'json'

def die(message)
  puts "Error: #{message}"
  exit 1
end

def get_index_value(code)
  now = Time.now.to_i
  url = "https://sqt.gtimg.cn/?q=#{code}&fmt=json&app=wzq&t=#{now}"
  response = Net::HTTP.get(URI.parse(url))
  begin
    JSON.parse(response)[code][3].to_f
  rescue JSON::ParserError
    nil
  end
end

def get_lottery_number(code0, code1, user_count)
  1 + ((code0 * 100 * (code1 * 100).to_i.to_s.reverse.to_i).to_i.to_s.reverse.to_i % user_count)
end

def main
  print 'Enter user count: '
  user_count = gets.chomp.to_i
  die 'User count must be greater than 0' if user_count <= 0

  codes = %w[sh000001 sz399001]
  c0, c1 = codes.map do |code|
    v = get_index_value(code)
    die "Failed to get index value for #{code}" if v.nil?

    v
  end
  puts "Lottery number: #{get_lottery_number(c0, c1, user_count)}"
end

main
