DELIMITER //
CREATE PROCEDURE CalculateFinalPayment(
    IN p_total_cost DECIMAL(18, 2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(18, 2),
    OUT p_status_message VARCHAR(255)
)

BEGIN
    -- Buoc 1
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_status_message = 'Lỗi';
    ELSE
        -- Buoc 2 3
        CASE p_patient_type
            WHEN 'BHYT' THEN
                -- Hỗ trợ 80%, đóng 20%
                SET p_final_amount = p_total_cost * 0.2;
                SET p_status_message = 'Xong';
            WHEN 'VIP' THEN
                -- Giảm 10%, đóng 90%
                SET p_final_amount = p_total_cost * 0.9;
                SET p_status_message = 'Xong';
            WHEN 'THUONG' THEN
                -- Đóng 100%
                SET p_final_amount = p_total_cost;
                SET p_status_message = 'Xong';
        END CASE;
    END IF;
END //

DELIMITER ;

-- 1
CALL CalculateFinalPayment(1000000, 'BHYT', @amount1, @msg1);
SELECT bhyt AS Final_Amount, bhyt_msg AS Status;

-- 2
CALL CalculateFinalPayment(1000000, 'VIP', @amount2, @msg2);
SELECT bhyt AS Final_Amount, bhyt_msg AS Status;

-- 3
CALL CalculateFinalPayment(1000000, 'THUONG', @amount3, @msg3);
SELECT bhyt AS Final_Amount, bhyt_msg AS Status; 

-- 4
CALL CalculateFinalPayment(-500000, 'BHYT', @amount4, @msg4);
SELECT bhyt AS Final_Amount, bhyt_msg AS Status; 