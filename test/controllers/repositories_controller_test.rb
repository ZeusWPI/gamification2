require 'test_helper'

class RepositoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @repository = repositories(:one)
  end

  test 'should get index' do
    get repositories_url

    assert_response :success
  end

  test 'sorts by name in ascending order' do
    commits(:one).update!(score: 1)
    commits(:two).update!(score: 2)
    get repositories_url(order_by: 'name')

    assert_response :success
    assert_select 'th a[href*="order_by=name"]', text: 'Repo'
    assert_equal(['ZeusWPI / gamification', 'ZeusWPI / gamification2'], css_select('tbody tr td:nth-child(2) a').map { |link| link.text.strip })
  end

  test 'should show repository' do
    get repository_url(@repository, order_by: 'name')

    assert_response :success
    assert_select 'th a[href*="order_by=name"] img[src*="bars-arrow-up"]'
  end
end
