if defined?(PryByebug)
  Pry.commands.alias_command 'C', 'continue'
  Pry.commands.alias_command 'c', 'continue'
  Pry.commands.alias_command 'S', 'step'
  Pry.commands.alias_command 's', 'step'
  Pry.commands.alias_command 'N', 'next'
  Pry.commands.alias_command 'n', 'next'
  Pry.commands.alias_command 'F', 'frame'
  Pry.commands.alias_command 'f', 'frame'
  Pry.commands.alias_command 'U', 'up'
  Pry.commands.alias_command 'u', 'up'
  Pry.commands.alias_command 'f', 'finish'
  Pry.commands.alias_command 'B', 'break'
  Pry.commands.alias_command 'b', 'break'
  Pry.commands.alias_command 'X', '!!!'
  Pry.commands.alias_command 'x', 'exit'
end

def shard2(&block); Sharding::DatabaseManager.with_master("shard2", &block); end 
def shard3(&block); Sharding::DatabaseManager.with_master("shard3", &block); end 

def run_daily(*login_ids)
  login_ids = login_ids.flatten
  start_times = []
  Sharding::DatabaseManager.with_master("shard2") do
    login_ids.each do |login_id|
      login = Login.find(login_id)
      login.last_attempt.update(updated_at: 6.hours.ago)
      login.automatic_refresh_connection.update(last_automatic_refresh_at: 6.hours.ago)
      start_times << login.provider.refresh_start_time
    rescue => e
      puts "Error: #{e.message}"
    end
  end
  start_times.uniq.each do |time|
    Updaters::Scheduler.perform_async(hour: time)
  end
end

def track(&block); start = Process.clock_gettime(Process::CLOCK_MONOTONIC); yield; Process.clock_gettime(Process::CLOCK_MONOTONIC) - start; end

#def routes; Rails.application.routes.url_helpers; end
