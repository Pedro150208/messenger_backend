class UsersController < ApplicationController
  def create
    user = User.find_by(email: params[:email])

    if params[:register]
      # Modo registro: só cria se não existe
      if user
        render json: { error: "Usuário já existe!" }, status: :conflict
      else
        user = User.create(email: params[:email], password: params[:password])
        if user.persisted?
          render json: user
        else
          render json: { error: user.errors.full_messages.join(', ') }, status: :unprocessable_entity
        end
      end
    else
      # Modo login: verifica se existe e senha
      if user && user.password == params[:password]
        render json: user
      elsif user
        render json: { error: "Senha incorreta!" }, status: :unauthorized
      else
        render json: { error: "Usuário não encontrado!" }, status: :not_found
      end
    end
  end

  def show
    user = User.find(params[:id])
    render json: user
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Usuário não encontrado" }, status: :not_found
  end
end