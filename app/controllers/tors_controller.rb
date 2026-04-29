class TorsController < ApplicationController
  before_action :set_tor, only: %i[ show edit update destroy ]

  # GET /tors or /tors.json
  def index
    @tors = Tor.all
  end

  # GET /tors/1 or /tors/1.json
  def show
  end

  # GET /tors/new
  def new
    @tor = Tor.new
  end

  # GET /tors/1/edit
  def edit
  end

  # POST /tors or /tors.json
  def create
    @tor = Tor.new(tor_params)

    respond_to do |format|
      if @tor.save
        format.html { redirect_to @tor, notice: "Tor was successfully created." }
        format.json { render :show, status: :created, location: @tor }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @tor.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /tors/1 or /tors/1.json
  def update
    respond_to do |format|
      if @tor.update(tor_params)
        format.html { redirect_to @tor, notice: "Tor was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @tor }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @tor.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tors/1 or /tors/1.json
  def destroy
    @tor.destroy!

    respond_to do |format|
      format.html { redirect_to tors_path, notice: "Tor was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_tor
      @tor = Tor.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def tor_params
      params.expect(tor: [ :title ])
    end
end
