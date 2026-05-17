-- Bước 1: Xóa trigger lỗi cũ
DELIMITER //
DROP TRIGGER IF EXISTS PreventPastAppointments //
DELIMITER ;

-- Bước 2: Tạo lại trigger đúng logic — kiểm tra NEW thay vì OLD
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra giá trị MỚI mà người dùng muốn cập nhật vào
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;