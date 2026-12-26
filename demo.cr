# Command-line demo for ARA 4307 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4307"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4307.summary(lang)
puts Ara4307.privacy_note(lang)
puts
puts "== Ideas =="
Ara4307::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4307.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4307.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4307.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4307::Task.new("venue", true), Ara4307::Task.new("cake")]
guests = [Ara4307::Guest.new("Ana", 1, true), Ara4307::Guest.new("Bob", 1)]
moments = [Ara4307::Moment.new("19:00", "arrival"), Ara4307::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4307.tasks_done(tasks)}/#{tasks.size} (#{Ara4307.progress(Ara4307.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4307.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4307.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4307.budget_share(195.5, guests.size)}"
puts Ara4307.retrospective(moments, lang)
puts Ara4307.welcome("Allyson", lang)
