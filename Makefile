.PHONY: check

check:
	@ruby -e 'Dir.glob("lib/optima_build/*.rb").each { |f| RubyVM::InstructionSequence.compile_file(f); puts "#{f}: Syntax OK" }'