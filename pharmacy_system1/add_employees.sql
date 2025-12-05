-- 添加16位不同职位的员工数据
-- 如果员工已存在，请先删除或使用 INSERT IGNORE

USE pharma_db;

-- 删除现有员工数据（可选，如果需要重新插入）
-- DELETE FROM employee;

-- 插入16位不同职位的员工信息
INSERT INTO employee (employee_code, name, gender, phone, email, position, status)
VALUES
('E001', '刘强', 'M', '13400000006', 'liuqiang@pharma.com', '销售经理', 'active'),
('E002', '孙丽', 'F', '13300000007', 'sunli@pharma.com', '采购专员', 'active'),
('E003', '周杰', 'M', '13200000008', 'zhoujie@pharma.com', '仓库管理员', 'active'),
('E004', '王芳', 'F', '13100000009', 'wangfang@pharma.com', '财务经理', 'active'),
('E005', '李明', 'M', '13000000010', 'liming@pharma.com', '销售代表', 'active'),
('E006', '张伟', 'M', '13900000011', 'zhangwei@pharma.com', '采购经理', 'active'),
('E007', '陈静', 'F', '13800000012', 'chenjing@pharma.com', '质量管理员', 'active'),
('E008', '赵敏', 'F', '13700000013', 'zhaomin@pharma.com', '行政主管', 'active'),
('E009', '钱军', 'M', '13600000014', 'qianjun@pharma.com', '人事专员', 'active'),
('E010', '孙磊', 'M', '13500000015', 'sunlei@pharma.com', '市场专员', 'active'),
('E011', '李娜', 'F', '13400000016', 'lina@pharma.com', '客服专员', 'active'),
('E012', '王涛', 'M', '13300000017', 'wangtao@pharma.com', '数据分析师', 'active'),
('E013', '张琳', 'F', '13200000018', 'zhanglin@pharma.com', '系统管理员', 'active'),
('E014', '陈强', 'M', '13100000019', 'chenqiang@pharma.com', '业务拓展经理', 'active'),
('E015', '赵丽', 'F', '13000000020', 'zhaoli@pharma.com', '产品经理', 'active'),
('E016', '钱明', 'M', '13900000021', 'qianming@pharma.com', '运营专员', 'active')
ON DUPLICATE KEY UPDATE 
    name = VALUES(name),
    gender = VALUES(gender),
    phone = VALUES(phone),
    email = VALUES(email),
    position = VALUES(position),
    status = VALUES(status);

-- 查看插入结果
SELECT position, COUNT(*) as count FROM employee GROUP BY position ORDER BY count DESC;



