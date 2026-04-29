class PasswordsController < ApplicationController
  allow_unauthenticated_access
  before_action :set_user_by_token, only: %i[ edit update ]

  def new
  end

  def create
    user = User.find_by(email_address: params[:email_address])
    
    # セキュリティ: ユーザーが存在する場合のみパスワードを更新
    # エラーメッセージは常に同じにして、メールアドレスの存在を推測できないようにする
    if user
      user.update(params.permit(:password, :password_confirmation))
    end
    
    # ユーザーの存在・パスワード更新の成否に関わらず、常に成功メッセージを表示
    redirect_to new_session_path, notice: "パスワードが変更されました。ログインしてください。"
  end

  def edit
  end

  def update
    if @user.update(params.permit(:password, :password_confirmation))
      redirect_to new_session_path, notice: "Password has been reset."
    else
      redirect_to edit_password_path(params[:token]), alert: "Passwords did not match."
    end
  end

  private
    def set_user_by_token
      @user = User.find_by_password_reset_token!(params[:token])
    rescue ActiveSupport::MessageVerifier::InvalidSignature
      redirect_to new_password_path, alert: "Password reset link is invalid or has expired."
    end
end
