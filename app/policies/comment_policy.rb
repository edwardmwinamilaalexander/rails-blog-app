class CommentPolicy < ApplicationPolicy

  # Anyone logged in can create a comment
  def create?
    user.present?
  end

  # Only the comment owner OR an admin can update
  def update?
    user.present? && (record.user == user || user.admin?)
  end

  # Only the comment owner OR an admin can delete
  def destroy?
    user.present? && (record.user == user || user.admin?)
  end

  # Scope: admins see all comments, users see only their own
  class Scope < Scope
    def resolve
      if user&.admin?
        scope.all
      else
        scope.where(user: user)
      end
    end
  end
end
