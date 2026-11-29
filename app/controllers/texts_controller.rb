class TextsController < ApplicationController
  def create 
    @text = Text.new(text_params)

    if @text.save
      redirect_to root_path
    else 
      render "home/new", status: :unprocessable_entity
    end 
  end

  private 

  def text_params
    params.require(:text).permit(:text)
  end
end