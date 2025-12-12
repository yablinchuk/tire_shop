class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?, :admin?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def admin?
    logged_in? && current_user.admin?
  end

  def require_login
    redirect_to login_path, alert: "Будь ласка, увійдіть." unless logged_in?
  end

  def require_admin
    redirect_to root_path, alert: "Немає доступу." unless admin?
  end
end
