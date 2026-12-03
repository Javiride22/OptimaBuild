task :check do
    Dir.glob('lib/optima_build/*.rb').each do |file|
        sh "ruby -c #{file}"
    end
end