class UsersController < ApplicationController
  # Se o filtro :require_no_authentication não for mais necessário, remova o comentário.
  # before_action :authenticate_user!, only: [:edit, :update] # Adicionar se usar Devise/autenticação

  before_action :can_change, only: [:edit, :update] 

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to @user, notice: 'Usuário criado com sucesso.' 
    else
      render :new
    end
  end

  def edit
    # O @user é definido pelo :can_change
  end

  def update
    # O @user é definido pelo :can_change
    if @user.update(user_params)
      redirect_to @user, notice: 'Perfil atualizado com sucesso.'
    else
      render :edit
    end
  end

  private

  def user_params
    params.require(:user).permit(:full_name, :location, :email, :password, :password_confirmation, :bio)
  end

  def can_change
    @user = User.find(params[:id])
    
    unless current_user == @user
      # Presume que 't' e 'current_user' estão definidos
      redirect_to @user, alert: t('flash.alert.not_authorized') 
    end
  rescue ActiveRecord::RecordNotFound
    # Boas práticas: se o usuário não for encontrado, redirecionar ou mostrar erro 404
    redirect_to root_path, alert: 'Usuário não encontrado.'
  end
end