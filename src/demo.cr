# Command-line demo for ARA 5339 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5339"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5339.summary(lang)
puts Ara5339.privacy_note(lang)
puts
puts "== Ideas =="
Ara5339::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5339.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5339.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5339.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5339::Task.new("venue", true), Ara5339::Task.new("cake")]
guests = [Ara5339::Guest.new("Ana", 1, true), Ara5339::Guest.new("Bob", 1)]
moments = [Ara5339::Moment.new("19:00", "arrival"), Ara5339::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5339.tasks_done(tasks)}/#{tasks.size} (#{Ara5339.progress(Ara5339.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5339.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5339.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5339.budget_share(195.5, guests.size)}"
puts Ara5339.retrospective(moments, lang)
puts Ara5339.welcome("Allyson", lang)
