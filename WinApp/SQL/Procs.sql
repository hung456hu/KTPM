USE KTPM;
GO

/* =========================
   PROC: updateDonVi
   ========================= */
IF OBJECT_ID('updateDonVi', 'P') IS NOT NULL
    DROP PROC updateDonVi;
GO

CREATE PROC updateDonVi
( 
    @action INT,
    @Id INT OUTPUT,
    @Ten NVARCHAR(50) = NULL,
    @HanhChinhId INT = NULL,
    @TenHanhChinh NVARCHAR(50) = NULL,
    @TrucThuocId INT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    -- DELETE
    IF @action = -1
    BEGIN
        DELETE FROM DonVi WHERE Id = @Id;
        RETURN;
    END

    -- UPDATE
    IF @action = 0
    BEGIN
        UPDATE DonVi
        SET
            Ten = @Ten,
            HanhChinhId = @HanhChinhId,
            TenHanhChinh = @TenHanhChinh,
            TrucThuocId = @TrucThuocId
        WHERE Id = @Id;
        RETURN;
    END

    -- INSERT
    INSERT INTO DonVi (Ten, HanhChinhId, TenHanhChinh, TrucThuocId)
    VALUES (@Ten, @HanhChinhId, @TenHanhChinh, @TrucThuocId);

    SET @Id = SCOPE_IDENTITY();
END
GO


/* =========================
   PROC: updateHoSo
   ========================= */
IF OBJECT_ID('updateHoSo', 'P') IS NOT NULL
    DROP PROC updateHoSo;
GO

CREATE PROC updateHoSo
( 
    @action INT,
    @Id INT OUTPUT,
    @TenDangNhap VARCHAR(50),
    @Ten NVARCHAR(50) = NULL,
    @SDT VARCHAR(50) = NULL,
    @Email VARCHAR(50) = NULL,
    @Ext TEXT = NULL,
    @MatKhau VARCHAR(255) = NULL,
    @QuyenId INT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    -- DELETE
    IF @action = -1
    BEGIN
        DELETE FROM TaiKhoan WHERE Ten = @TenDangNhap;
        DELETE FROM HoSo WHERE Id = @Id;
        RETURN;
    END

    -- UPDATE
    IF @action = 0
    BEGIN
        UPDATE HoSo
        SET
            Ten = @Ten,
            SDT = @SDT,
            Email = @Email,
            Ext = @Ext
        WHERE Id = @Id;
        RETURN;
    END

    -- INSERT
    DECLARE @fk INT;
    SELECT @fk = HoSoId FROM TaiKhoan WHERE Ten = @TenDangNhap;

    IF @fk IS NULL
    BEGIN
        INSERT INTO HoSo (Ten, SDT, Email, Ext)
        VALUES (@Ten, @SDT, @Email, @Ext);

        SET @Id = SCOPE_IDENTITY();

        INSERT INTO TaiKhoan (Ten, MatKhau, QuyenId, HoSoId)
        VALUES (@TenDangNhap, @MatKhau, @QuyenId, @Id);
    END
END
GO


/* =========================
   PROC: changePass
   ========================= */
IF OBJECT_ID('changePass', 'P') IS NOT NULL
    DROP PROC changePass;
GO

CREATE PROC changePass
( 
    @Ten VARCHAR(50),
    @MatKhau VARCHAR(255)
)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE TaiKhoan
    SET MatKhau = @MatKhau
    WHERE Ten = @Ten;
END
GO
