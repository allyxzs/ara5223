# Command-line demo for ARA 5223 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5223"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5223.summary(lang)
puts Ara5223.privacy_note(lang)
puts
puts "== Ideas =="
Ara5223::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5223.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5223.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5223.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5223::Task.new("venue", true), Ara5223::Task.new("cake")]
guests = [Ara5223::Guest.new("Ana", 1, true), Ara5223::Guest.new("Bob", 1)]
moments = [Ara5223::Moment.new("19:00", "arrival"), Ara5223::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5223.tasks_done(tasks)}/#{tasks.size} (#{Ara5223.progress(Ara5223.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5223.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5223.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5223.budget_share(195.5, guests.size)}"
puts Ara5223.retrospective(moments, lang)
puts Ara5223.welcome("Allyson", lang)
