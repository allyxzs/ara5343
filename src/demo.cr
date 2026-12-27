# Command-line demo for ARA 5343 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5343"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5343.summary(lang)
puts Ara5343.privacy_note(lang)
puts
puts "== Ideas =="
Ara5343::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5343.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5343.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5343.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5343::Task.new("venue", true), Ara5343::Task.new("cake")]
guests = [Ara5343::Guest.new("Ana", 1, true), Ara5343::Guest.new("Bob", 1)]
moments = [Ara5343::Moment.new("19:00", "arrival"), Ara5343::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5343.tasks_done(tasks)}/#{tasks.size} (#{Ara5343.progress(Ara5343.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5343.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5343.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5343.budget_share(195.5, guests.size)}"
puts Ara5343.retrospective(moments, lang)
puts Ara5343.welcome("Allyson", lang)
