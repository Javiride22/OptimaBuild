class Default < Thor
    desc "check", "Comprueba la sintaxis de los archivos fuente"
    def check
        Dir.glob('lib/optima_build/*.rb').each do |file|
            system("ruby -c #{file}") || exit(1)
        end
    end
end