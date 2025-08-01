class SessionsController < ApplicationController
  def new
    # Shows login form
  end

  def create
    # Basic login logic (customize as needed)
    username = params[:username]
    password = params[:password]

    if username == "admin" && password == "password"
      flash[:notice] = "Logged in successfully"
      redirect_to root_path
    else
      flash.now[:alert] = "Invalid username or password"
      render :new
    end
  end

  def destroy
    # Basic logout logic
    flash[:notice] = "Logged out"
    redirect_to login_path
  end
end
