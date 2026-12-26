# Command-line demo for ARA 4357 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4357"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4357.summary(lang)
puts Ara4357.privacy_note(lang)
puts
puts "== Ideas =="
Ara4357::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4357.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4357.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4357.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4357::Task.new("venue", true), Ara4357::Task.new("cake")]
guests = [Ara4357::Guest.new("Ana", 1, true), Ara4357::Guest.new("Bob", 1)]
moments = [Ara4357::Moment.new("19:00", "arrival"), Ara4357::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4357.tasks_done(tasks)}/#{tasks.size} (#{Ara4357.progress(Ara4357.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4357.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4357.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4357.budget_share(195.5, guests.size)}"
puts Ara4357.retrospective(moments, lang)
puts Ara4357.welcome("Allyson", lang)
