require 'spec_helper'

# 埋め込んだ Google フォーム (ja/doorkeeper.md) は、送信すると iframe の中が短い確認の画面に変わる。
# data-return-on-reload が無いと、送信後に iframe の先頭へ戻らず、画面が真っ白に見える
RSpec.describe 'Google Form on /ja/doorkeeper' do
  before(:all) do
    system('bundle exec jekyll build') unless File.exist?('_site/ja/doorkeeper.html')
  end

  let(:html) { File.read('_site/ja/doorkeeper.html') }

  it 'marks the form to return to its top after submit' do
    expect(html).to match(/<iframe id="google-form"[^>]* data-return-on-reload/)
  end

  # 1 回目の load を数えるため、リスナーは iframe より前に登録する
  it 'registers the load listener before the form' do
    expect(html.index('iframe[data-return-on-reload]')).to be < html.index('<iframe id="google-form"')
  end
end
