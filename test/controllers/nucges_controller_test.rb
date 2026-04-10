require "test_helper"

class NucgesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @nucge = nucges(:one)
  end

  test "should get index" do
    get nucges_url
    assert_response :success
  end

  test "should get new" do
    get new_nucge_url
    assert_response :success
  end

  test "should create nucge" do
    assert_difference("Nucge.count") do
      post nucges_url, params: { nucge: { atividade: @nucge.atividade, colaboradores: @nucge.colaboradores, data_inicio: @nucge.data_inicio, data_prazo: @nucge.data_prazo, objetivo: @nucge.objetivo, observacao: @nucge.observacao, projeto: @nucge.projeto, quantidade_colaboradores: @nucge.quantidade_colaboradores, setor: @nucge.setor, status: @nucge.status } }
    end

    assert_redirected_to nucge_url(Nucge.last)
  end

  test "should show nucge" do
    get nucge_url(@nucge)
    assert_response :success
  end

  test "should get edit" do
    get edit_nucge_url(@nucge)
    assert_response :success
  end

  test "should update nucge" do
    patch nucge_url(@nucge), params: { nucge: { atividade: @nucge.atividade, colaboradores: @nucge.colaboradores, data_inicio: @nucge.data_inicio, data_prazo: @nucge.data_prazo, objetivo: @nucge.objetivo, observacao: @nucge.observacao, projeto: @nucge.projeto, quantidade_colaboradores: @nucge.quantidade_colaboradores, setor: @nucge.setor, status: @nucge.status } }
    assert_redirected_to nucge_url(@nucge)
  end

  test "should destroy nucge" do
    assert_difference("Nucge.count", -1) do
      delete nucge_url(@nucge)
    end

    assert_redirected_to nucges_url
  end
end
