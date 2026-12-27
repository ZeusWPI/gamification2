class RepositoriesController < ApplicationController
  def index
    @repositories = Repository.extending(CommitStats).with_commit_stats.with_coder_count.order(ranking_order(:name, 'coder_count'))
  end

  def show
    @repository = Repository.find(params.expect(:id))

    @coders = Coder.in_organisation
                   .extending(CommitStats)
                   .with_commit_stats
                   .where(commits: { repository_id: @repository.id })
                   .order(ranking_order(:github_name))
  end
end
