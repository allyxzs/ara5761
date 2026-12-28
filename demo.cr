# Command-line demo for ARA 5761 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5761"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5761.summary(lang)
puts Ara5761.privacy_note(lang)
puts
puts "== Ideas =="
Ara5761::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5761.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5761.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5761.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5761::Task.new("venue", true), Ara5761::Task.new("cake")]
guests = [Ara5761::Guest.new("Ana", 1, true), Ara5761::Guest.new("Bob", 1)]
moments = [Ara5761::Moment.new("19:00", "arrival"), Ara5761::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5761.tasks_done(tasks)}/#{tasks.size} (#{Ara5761.progress(Ara5761.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5761.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5761.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5761.budget_share(195.5, guests.size)}"
puts Ara5761.retrospective(moments, lang)
puts Ara5761.welcome("Allyson", lang)
