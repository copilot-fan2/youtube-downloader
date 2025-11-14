require 'youtube_downloader'

RSpec.describe YouTubeDownloader do
  describe '.search' do
    it 'returns search results for a given keyword' do
      search = YouTubeSearch.new
      results = search.perform('example keyword')
      expect(results).to be_an(Array)
      expect(results).not_to be_empty
    end
  end

  describe '.download' do
    it 'downloads a video given a valid URL' do
      downloader = VideoDownloader.new
      result = downloader.download('https://www.youtube.com/watch?v=example')
      expect(result).to be_truthy
    end

    it 'raises an error for an invalid URL' do
      downloader = VideoDownloader.new
      expect { downloader.download('invalid_url') }.to raise_error(ArgumentError)
    end
  end
end