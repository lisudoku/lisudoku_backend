class TrainerPuzzleGeneratorJob < ApplicationJob
  def perform
    puts 'Processing user_solutions for trainer'

    user_solution_ids = UserSolution.where(processed_by_trainer: false)
      .joins(:puzzle)
      .where(
        'puzzles.variant = ? AND puzzles.difficulty IN (?)',
        Puzzle.variants[:classic],
        [Puzzle.difficulties[:easy9x9], Puzzle.difficulties[:medium9x9], Puzzle.difficulties[:hard9x9]]
      )
      .ids

    puts "Found #{user_solution_ids.size} unprocessed user_solutions"

    user_solution_ids.each do |user_solution_id|
      TrainerUserSolutionJob.perform_later(user_solution_id)
    end
  end
end
