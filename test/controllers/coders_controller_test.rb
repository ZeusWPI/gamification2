require 'test_helper'

class CodersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @coder = coders(:one)
  end

  test 'should get index' do
    get coders_url

    assert_response :success
  end

  test 'sorts by name in ascending order' do
    commits(:one).update!(score: 1)
    commits(:two).update!(score: 2)
    get coders_url(order_by: 'name')

    assert_response :success
    assert_select 'th a[href*="order_by=name"]', text: 'Contributor'
    assert_equal(%w[chvp torvalds], css_select('tbody tr td:nth-child(2) a').map { |link| link.text.strip })
  end

  test 'should show coder' do
    get coder_url(@coder, order_by: 'name')

    assert_response :success
    assert_select 'th a[href*="order_by=name"] img[src*="bars-arrow-up"]'
  end
end
