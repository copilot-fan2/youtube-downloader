require 'rake'
require 'rake/testtask'

# Define the default task
task :default => :test

# Define a task for running tests
Rake::TestTask.new(:test) do |t|
  t.libs << 'test'
  t.pattern = 'spec/**/*_spec.rb'
end

# Define a task for cleaning up temporary files
task :clean do
  rm_rf 'tmp'
end

# Define a task for running the application
task :run do
  sh 'bin/youtube-downloader'
end

# Define a task for installing dependencies
task :install do
  sh 'bundle install'
end