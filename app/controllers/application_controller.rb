class ApplicationController < ActionController::Base
  private

  def ranking_order(name_column, *extra_columns)
    columns = %w[name score commit_count additions deletions] + extra_columns
    @sort_column = columns.include?(params[:order_by]) ? params[:order_by] : 'score'
    @sort_column == 'name' ? { name_column => :asc } : { @sort_column => :desc }
  end
end
