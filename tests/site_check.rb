require 'nokogiri'
require 'pathname'

root = Pathname.new('_site').expand_path
baseurl = '/Practice_Webpage_career'
errors = []

pages = Dir.glob(root.join('**', '*.html'))
errors << 'No generated HTML pages found' if pages.empty?
pages.each do |file|
  page = Nokogiri::HTML(File.read(file))
  errors << "#{file}: expected one h1" unless page.css('h1').size == 1
  page.css('[href]').each do |node|
    errors << "#{file}: placeholder link" if node['href'] == '#'
    href = node['href'].split(/[?#]/, 2).first
    next if href.empty? || href.start_with?('#', 'http:', 'https:', 'mailto:', 'tel:')
    target = if href.start_with?('/')
               next unless href.start_with?(baseurl + '/')
               root.join(href.delete_prefix(baseurl + '/'))
             else
               Pathname.new(file).dirname.join(href)
             end
    target = target.join('index.html') if target.directory? || href.end_with?('/')
    errors << "#{file}: broken link #{href}" unless target.file?
  end
end

errors << 'Drafts were published' if root.join('drafts').exist?
abort errors.join("\n") unless errors.empty?
puts 'Generated pages, internal links, and draft exclusion passed.'
