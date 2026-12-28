# Command-line demo for ARA 5568 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5568"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5568.summary(lang)
puts Ara5568.privacy_note(lang)
puts
puts "== Ideas =="
Ara5568::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5568.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5568.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5568.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5568::Task.new("venue", true), Ara5568::Task.new("cake")]
guests = [Ara5568::Guest.new("Ana", 1, true), Ara5568::Guest.new("Bob", 1)]
moments = [Ara5568::Moment.new("19:00", "arrival"), Ara5568::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5568.tasks_done(tasks)}/#{tasks.size} (#{Ara5568.progress(Ara5568.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5568.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5568.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5568.budget_share(195.5, guests.size)}"
puts Ara5568.retrospective(moments, lang)
puts Ara5568.welcome("Allyson", lang)
