class EstudiantesController < ApplicationController
  before_action :set_estudiante, only: [ :show, :edit, :update, :destroy ]

  # GET /estudiantes
  def index
    @estudiantes = Estudiante.all
  end

  # GET /estudiantes/new
  def new
    @estudiante = Estudiante.new
  end

  # POST /estudiantes
  def create
    @estudiante = Estudiante.new(estudiante_params)
    if @estudiante.save
      redirect_to estudiantes_path, notice: "Estudiante creado correctamente."
    else
      render :new
    end
  end

  # GET /estudiantes/:id/edit
  def edit
  end

  # PATCH/PUT /estudiantes/:id
  def update
    if @estudiante.update(estudiante_params)
      redirect_to estudiantes_path, notice: "Estudiante actualizado correctamente."
    else
      render :edit
    end
  end

  # DELETE /estudiantes/:id
  def destroy
    @estudiante.destroy
    redirect_to estudiantes_path, notice: "Estudiante eliminado correctamente."
  end

  # GET /estudiantes/:id
  def show
  end

  private

  def set_estudiante
    @estudiante = Estudiante.find(params[:id])
  end

  def estudiante_params
    params.require(:estudiante).permit(:nombres, :apellidos, :carrera, :carnet, :fecha_nacimiento, :edad, :celular)
  end
end
