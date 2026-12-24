require 'spec_helper'
require 'yaml'

# /ja/agile の「現在のスケジュール」は、_data/schedule.yml の月から 10 ヶ月を並べる。
# 契約で埋まった月の先にも、問い合わせを受けられる月が見えるようにするため。
RSpec.describe '/ja/agile のスケジュール' do
  before(:all) do
    system('bundle exec jekyll build') unless File.exist?('_site/ja/agile.html')
    html      = File.read('_site/ja/agile.html')
    table     = html[%r{<table class="month-sche">.*?</table>}m]
    @months   = table.scan(/<th>\s*(\d+)月/).flatten.map(&:to_i)
    @statuses = table.scan(/agile-(\w+)\.png/).flatten
    @schedule = YAML.load_file('_data/schedule.yml').first
  end

  it '10 ヶ月を並べる' do
    expect(@months.size).to eq 10
    expect(@statuses.size).to eq 10
  end

  it '12 月の次を 1 月にして、続いた月を並べる' do
    first = @schedule['initial_month']
    expect(@months).to eq (0...10).map { (first - 1 + it) % 12 + 1 }
  end

  it '各月の状態を plus_0 から plus_9 の順に並べる' do
    expect(@statuses).to eq (0...10).map { @schedule["plus_#{it}"] }
  end
end
