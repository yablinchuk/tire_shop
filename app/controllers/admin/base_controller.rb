module Admin
  class BaseController < ApplicationController
    before_action :require_admin

    private

    def require_admin
      # підлаштуй під свою авторизацію:
      # якщо у тебе є current_user і поле admin? / role / is_admin
      unless defined?(current_user) && current_user.present? && current_user.respond_to?(:admin?) && current_user.admin?
        redirect_to root_path, alert: "Доступ заборонено."
      end
    end
  end
end
