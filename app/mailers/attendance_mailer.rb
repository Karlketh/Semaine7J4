class AttendanceMailer < ApplicationMailer
  def new_attendance_email(attendance)
    @attendance = attendance
    @event      = attendance.event
    @admin      = @event.admin
    @participant = attendance.user

    mail(to: @admin.email,
         subject: "Nouvelle inscription à votre événement « #{@event.title} »")
  end
end
