-- 建立資料庫 (MySQL 支援直接使用 IF NOT EXISTS)
CREATE DATABASE IF NOT EXISTS `Myoffice_ACPD`;
USE `Myoffice_ACPD`;

-- 建立資料表 (移除 MS SQL 專用的 GO, SET ANSI_NULLS, 中括號 [dbo] 等)
CREATE TABLE `MyOffice_ACPD` (
  `ACPD_SID` char(20) NOT NULL,
  `ACPD_Cname` varchar(60) NULL,
  `ACPD_Ename` varchar(40) NULL,
  `ACPD_Sname` varchar(40) NULL,
  `ACPD_Email` varchar(60) NULL,
  `ACPD_Status` tinyint NULL DEFAULT 0,
  `ACPD_Stop` tinyint(1) NULL DEFAULT 0,
  `ACPD_StopMemo` varchar(60) NULL,
  `ACPD_LoginID` varchar(30) NULL,
  `ACPD_LoginPWD` varchar(60) NULL,
  `ACPD_Memo` varchar(600) NULL,
  `ACPD_NowDateTime` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `ACPD_NowID` varchar(20) NULL,
  `ACPD_UPDDateTime` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `ACPD_UPDID` varchar(20) NULL,
  PRIMARY KEY (`ACPD_SID`)
);

-- =============================================
-- 插入測試資料
-- ============================================= 

-- 測試資料1: 正常狀態用戶
INSERT INTO `MyOffice_ACPD` (
    `ACPD_SID`, `ACPD_Cname`, `ACPD_Ename`, `ACPD_Sname`, `ACPD_Email`, 
    `ACPD_Status`, `ACPD_Stop`, `ACPD_LoginID`, `ACPD_LoginPWD`, 
    `ACPD_Memo`, `ACPD_NowID`, `ACPD_UPDID`
) VALUES (
    'A0001001000000000001', '王小明', 'Wang Ming', '小明', 'wangming@example.com', 
    0, 0, 'wangming', 'Password123!', 
    '正常狀態的一般用戶', 'SYSTEM', 'SYSTEM'
);

-- 測試資料2: VIP用戶 (Status=1)
INSERT INTO `MyOffice_ACPD` (
    `ACPD_SID`, `ACPD_Cname`, `ACPD_Ename`, `ACPD_Sname`, `ACPD_Email`, 
    `ACPD_Status`, `ACPD_Stop`, `ACPD_LoginID`, `ACPD_LoginPWD`, 
    `ACPD_Memo`, `ACPD_NowID`, `ACPD_UPDID`
) VALUES (
    'A0001001000000000002', '李美麗', 'Lee Beauty', '美麗', 'leebeauty@example.com', 
    1, 0, 'leebeauty', 'VipPass456!', 
    'VIP會員，享有進階功能', 'SYSTEM', 'SYSTEM'
);

-- 測試資料3: 管理員用戶 (Status=2)
INSERT INTO `MyOffice_ACPD` (
    `ACPD_SID`, `ACPD_Cname`, `ACPD_Ename`, `ACPD_Sname`, `ACPD_Email`, 
    `ACPD_Status`, `ACPD_Stop`, `ACPD_LoginID`, `ACPD_LoginPWD`, 
    `ACPD_Memo`, `ACPD_NowID`, `ACPD_UPDID`
) VALUES (
    'A0001001000000000003', '陳管理', 'Chen Admin', '管理', 'admin@example.com', 
    2, 0, 'admin', 'Admin789!', 
    '系統管理員帳號', 'SYSTEM', 'SYSTEM'
);

-- 測試資料4: 已停用用戶 - 主動停用
INSERT INTO `MyOffice_ACPD` (
    `ACPD_SID`, `ACPD_Cname`, `ACPD_Ename`, `ACPD_Sname`, `ACPD_Email`, 
    `ACPD_Status`, `ACPD_Stop`, `ACPD_StopMemo`, `ACPD_LoginID`, `ACPD_LoginPWD`, 
    `ACPD_Memo`, `ACPD_NowID`, `ACPD_UPDID`
) VALUES (
    'A0001001000000000004', '張三', 'Zhang San', '三哥', 'zhangsan@example.com', 
    0, 1, '用戶主動申請停用', 'zhangsan', 'Pass123!', 
    '已停用的帳號 - 主動停用', 'SYSTEM', 'ADMIN001'
);

-- 測試資料5: 已停用用戶 - 違規停用
INSERT INTO `MyOffice_ACPD` (
    `ACPD_SID`, `ACPD_Cname`, `ACPD_Ename`, `ACPD_Sname`, `ACPD_Email`, 
    `ACPD_Status`, `ACPD_Stop`, `ACPD_StopMemo`, `ACPD_LoginID`, `ACPD_LoginPWD`, 
    `ACPD_Memo`, `ACPD_NowID`, `ACPD_UPDID`
) VALUES (
    'A0001001000000000005', '趙四', 'Zhao Si', '四爺', 'zhaosi@example.com', 
    0, 1, '違反使用條款，強制停用', 'zhaosi', 'Pass456!', 
    '因違規行為被停用', 'SYSTEM', 'ADMIN001'
);

show tables;
select * from MyOffice_ACPD;