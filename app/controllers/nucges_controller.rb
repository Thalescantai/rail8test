class NucgesController < ApplicationController
  before_action :set_nucge, only: %i[ show edit update destroy ]

  # GET /nucges or /nucges.json
  def index
    @nucges = Nucge.all
  end

  # GET /nucges/1 or /nucges/1.json
  def show
  end

  # GET /nucges/new
  def new
    @nucge = Nucge.new
  end

  # GET /nucges/1/edit
  def edit
  end

  # POST /nucges or /nucges.json
  def create
    @nucge = Nucge.new(nucge_params)

    respond_to do |format|
      if @nucge.save
        format.html { redirect_to @nucge, notice: "Nucge was successfully created." }
        format.json { render :show, status: :created, location: @nucge }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @nucge.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /nucges/1 or /nucges/1.json
  def update
    respond_to do |format|
      if @nucge.update(nucge_params)
        format.html { redirect_to @nucge, notice: "Nucge was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @nucge }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @nucge.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /nucges/1 or /nucges/1.json
  def destroy
    @nucge.destroy!

    respond_to do |format|
      format.html { redirect_to nucges_path, notice: "Nucge was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_nucge
      @nucge = Nucge.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def nucge_params
      params.expect(nucge: [ :projeto, :setor, :atividade, :status, :data_inicio, :data_prazo, :objetivo, :observacao, :colaboradores, :quantidade_colaboradores ])
    end
end
