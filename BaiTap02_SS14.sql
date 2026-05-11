USE session14_bt;

/*
Phần A: Phân tích
Vi phạm tính chất nào trong ACID?
Trường hợp bệnh nhân bị “lơ lửng” liên quan đến tính nhất quán 
Giải thích ngắn:
mỗi bệnh nhân nội trú phải gắn với đúng 1 giường.
Nếu chỉ giải phóng giường cũ mà chưa gán giường mới, dữ liệu rơi vào trạng thái không hợp lệ → mất nhất quán.
*/
-- Phần B:
-- Xóa code cũ
DROP PROCEDURE IF EXISTS TransferBed;
-- demo code mới
DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Chuyen giuong that bai, da rollback!';
    END;

    START TRANSACTION;

    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;
    
    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    COMMIT;

END //

DELIMITER ;
CALL TransferBed(1,6);
SELECT *
FROM Beds;