# Command-line demo for ARA 5619 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5619"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5619.summary(lang)
puts Ara5619.privacy_note(lang)
puts
puts "== Ideas =="
Ara5619::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5619.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5619.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5619.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5619::Task.new("venue", true), Ara5619::Task.new("cake")]
guests = [Ara5619::Guest.new("Ana", 1, true), Ara5619::Guest.new("Bob", 1)]
moments = [Ara5619::Moment.new("19:00", "arrival"), Ara5619::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5619.tasks_done(tasks)}/#{tasks.size} (#{Ara5619.progress(Ara5619.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5619.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5619.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5619.budget_share(195.5, guests.size)}"
puts Ara5619.retrospective(moments, lang)
puts Ara5619.welcome("Allyson", lang)
