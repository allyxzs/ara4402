# Command-line demo for ARA 4402 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4402"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4402.summary(lang)
puts Ara4402.privacy_note(lang)
puts
puts "== Ideas =="
Ara4402::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4402.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4402.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4402.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4402::Task.new("venue", true), Ara4402::Task.new("cake")]
guests = [Ara4402::Guest.new("Ana", 1, true), Ara4402::Guest.new("Bob", 1)]
moments = [Ara4402::Moment.new("19:00", "arrival"), Ara4402::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4402.tasks_done(tasks)}/#{tasks.size} (#{Ara4402.progress(Ara4402.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4402.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4402.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4402.budget_share(195.5, guests.size)}"
puts Ara4402.retrospective(moments, lang)
puts Ara4402.welcome("Allyson", lang)
