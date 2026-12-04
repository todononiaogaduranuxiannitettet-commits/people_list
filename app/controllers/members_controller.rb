class MembersController < ApplicationController
  before_action :set_member, only: %i[ show edit update destroy ]

  def index
    @members = Member.all
  end

  def show
  end

  def new
    @member = Member.new
  end

  def edit
  end

  def create
    @member = Member.new(member_params)

    Rails.logger.debug "入力内容: #{@member.attributes}"

    if @member.save
      redirect_to members_path, notice: "Member was successfully created."
    else
      Rails.logger.debug "エラー内容: #{@member.errors.full_messages}"
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @member.update(member_params)
      redirect_to members_path, notice: "Member was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @member.destroy
    redirect_to members_path, notice: "Member was successfully destroyed."
  end

  private

  def set_member
    @member = Member.find(params[:id])
  end

  def member_params
    params.expect(member: [ :name, :height, :weight ])
  end
end