class CodersController < ApplicationController
  def index
    @coders = Coder.in_organisation.extending(CommitStats).with_commit_stats.with_repository_count.order(ranking_order(:github_name, 'repository_count'))
  end

  def show
    @coder = Coder.in_organisation
                  .extending(CommitStats)
                  .with_commit_stats
                  .with_repository_count
                  .find(params.expect(:id))

    @repositories = Repository.extending(CommitStats)
                              .with_commit_stats
                              .where(commits: { coder_id: @coder.id })
                              .order(ranking_order(:name))
  end
end
