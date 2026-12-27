# Command-line demo for ARA 5454 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5454"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5454.summary(lang)
puts Ara5454.privacy_note(lang)
puts
puts "== Ideas =="
Ara5454::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5454.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5454.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5454.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5454::Task.new("venue", true), Ara5454::Task.new("cake")]
guests = [Ara5454::Guest.new("Ana", 1, true), Ara5454::Guest.new("Bob", 1)]
moments = [Ara5454::Moment.new("19:00", "arrival"), Ara5454::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5454.tasks_done(tasks)}/#{tasks.size} (#{Ara5454.progress(Ara5454.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5454.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5454.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5454.budget_share(195.5, guests.size)}"
puts Ara5454.retrospective(moments, lang)
puts Ara5454.welcome("Allyson", lang)
