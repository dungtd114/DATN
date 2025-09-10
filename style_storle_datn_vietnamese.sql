CREATE DATABASE style_store_datn
GO
USE style_store_datn;
GO


CREATE TABLE mau_sac
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL, -- Mã màu (ví dụ: #FF0000)
    ten NVARCHAR(50) NOT NULL, -- Tên màu (ví dụ: Đỏ)
    ngay_tao DATETIME DEFAULT SYSDATETIME(), -- DATETIME DEFAULT SYSDATETIME() là mặc định nếu không thêm hay sửa thì giá trị ngày sẽ là ngày hiện tại
    ngay_sua DATETIME  ,
    ngay_xoa DATETIME ,
    mo_ta NVARCHAR(MAX), 
    trang_thai INT  -- Trạng thái (ví dụ: 1 = hoạt động, 0 = không hoạt động)
)
CREATE TABLE hinh_anh_mau_sac
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_mau_sac BIGINT ,
    hinh_anh NVARCHAR(255) NOT NULL, -- Đường dẫn hoặc URL tới hình ảnh (ví dụ: /images/colors/red_1.jpg)
    mo_ta NVARCHAR(MAX), -- Mô tả hình ảnh (nếu cần)
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME  ,
    trang_thai INT , -- Trạng thái (ví dụ: 1 = hoạt động, 0 = không hoạt động)
    FOREIGN KEY (id_mau_sac) REFERENCES mau_sac(id)
)


CREATE TABLE san_pham
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL,
    ten NVARCHAR(50) NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT 
)

CREATE TABLE thuong_hieu
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL,
    ten NVARCHAR(50) NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    mo_ta NVARCHAR(MAX),
    trang_thai INT
)

CREATE TABLE kich_thuoc
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL,
    ten NVARCHAR(50) NOT NULL,-- Kích thước kiểu như là (DàixRộngxCao): 51 x 32 x 25 cm)
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    mo_ta NVARCHAR(MAX),
    trang_thai INT 
)
CREATE TABLE xuat_xu
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL,
    ten NVARCHAR(50) NOT NULL, -- kiểu như là (made in china nhưng mình cứ lấy tắt là china)
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    mo_ta NVARCHAR(MAX),
    trang_thai INT 
)

CREATE TABLE chat_lieu
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(20) NOT NULL,
    ten NVARCHAR(50) NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    mo_ta NVARCHAR(MAX),
    trang_thai INT 
)
CREATE TABLE chuc_vu
(	
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ten NVARCHAR(225)  ,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT 
)


CREATE TABLE nguoi_dung
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_chuc_vu BIGINT NOT NULL,
    ma NVARCHAR(20) NOT NULL,
    ho_ten NVARCHAR(50) NOT NULL,    
    so_dien_thoai NVARCHAR(15) NOT NULL,
    email NVARCHAR(100) ,
    cccd NVARCHAR(20),
    dia_chi NVARCHAR(MAX),
    gioi_tinh INT NOT NULL, -- 1: Nam, 0: Nữ
    nam_sinh DATETIME NOT NULL,
    ten_dang_nhap NVARCHAR(50) NOT NULL,
    mat_khau NVARCHAR(100) NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT ,
	refresh_token NVARCHAR(MAX),
	tinh NVARCHAR(225),
	huyen NVARCHAR(225),
	xa NVARCHAR(225),
	avatar NVARCHAR(225),
    FOREIGN KEY (id_chuc_vu) REFERENCES chuc_vu(id)
)

CREATE TABLE dia_chi_nhan
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_khach_hang BIGINT,
    ma NVARCHAR(20) ,
	tinh NVARCHAR(255),
	huyen NVARCHAR(255) ,
	xa NVARCHAR(255) ,
	so_nha NVARCHAR(255) ,
    dia_chi NVARCHAR(255) ,
    ten_nguoi_nhan NVARCHAR(50) ,
    so_dien_thoai NVARCHAR(15) ,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT,
	FOREIGN KEY (id_khach_hang) REFERENCES nguoi_dung(id)

)



CREATE TABLE quyen
(	
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
	ten VARCHAR (225) NOT NULL ,
	mo_ta NVARCHAR (MAX) ,
	
)

CREATE TABLE phan_quyen_chuc_vu
(
	id_chuc_vu BIGINT NOT NULL,  
	id_quyen BIGINT NOT NULL,  
	PRIMARY KEY (id_chuc_vu, id_quyen),
    FOREIGN KEY (id_chuc_vu) REFERENCES chuc_vu(id),
    FOREIGN KEY (id_quyen) REFERENCES quyen(id)
)




CREATE TABLE giam_gia
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_nguoi_dung BIGINT ,
    ma NVARCHAR(20) ,
	ten_dot_giam NVARCHAR(50), --Tên như là  Chào mừng giáng sinh
    giam_gia DECIMAL(3,2) NOT NULL, -- Phần trăm giảm giá (ví dụ: 0.1 = 10% , 0.5 = 50% , 1.0 = 100% , 0.01 = 1 % ,nhỏ nhất là 0.01 tương đương 1 %)
    giam_toi_da DECIMAL(10, 2), -- Số tiền giảm tối đa (DECIMAL(10, 2) : 10 là sốc chữ số tối đa được viết và 2 là số chữ số thập phân sau dấu phẩy tối đa bao nhiêu chữ số)
    dieu_kien_giam DECIMAL(10, 2) NOT NULL, -- Điều kiện áp dụng (ví dụ: sản phẩm  từ bao nhiêu tiền ,mới sản xuất hay thuộc loại nào)
    so_luong INT , -- Số lượng mã giảm giá
    nguoi_tao NVARCHAR(50) NOT NULL, -- Người tạo mã giảm giá
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    ngay_bat_dau DATETIME NOT NULL, -- Ngày bắt đầu áp dụng
    ngay_ket_thuc DATETIME NOT NULL, -- Ngày kết thúc
	mo_ta NVARCHAR(MAX) ,
    trang_thai INT ,-- (hoạt động =1 , đã huỷ = 0 , chưa đến ngày là = 2 ,hết hạn là = 3)
    FOREIGN KEY (id_nguoi_dung) REFERENCES nguoi_dung(id)
)
CREATE TABLE san_pham_ct
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_hinh_anh_mau_sac BIGINT,
    id_san_pham BIGINT NOT NULL,
    id_mau_sac BIGINT NOT NULL,
    id_thuong_hieu BIGINT NOT NULL,
    id_size BIGINT NOT NULL,
    id_xuat_xu BIGINT NOT NULL,
    id_chat_lieu BIGINT NOT NULL,
    ma NVARCHAR(20) NOT NULL,
	gia_nhap DECIMAL(10, 2) ,-- Giá nhập
    gia_ban DECIMAL(10, 2) NOT NULL, -- Giá bán
    so_luong INT NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT ,
	mo_ta NVARCHAR (MAX),
	gia_ban_goc DECIMAL(10, 2),
    FOREIGN KEY (id_san_pham) REFERENCES san_pham(id),
    FOREIGN KEY (id_mau_sac) REFERENCES mau_sac(id),
    FOREIGN KEY (id_thuong_hieu) REFERENCES thuong_hieu(id),
    FOREIGN KEY (id_size) REFERENCES kich_thuoc(id),
    FOREIGN KEY (id_xuat_xu) REFERENCES xuat_xu(id),
    FOREIGN KEY (id_chat_lieu) REFERENCES chat_lieu(id),
	FOREIGN KEY (id_hinh_anh_mau_sac) REFERENCES hinh_anh_mau_sac(id)
)

CREATE TABLE giam_gia_san_pham_ct
(
    id_giam_gia BIGINT NOT NULL,
    id_san_pham_ct BIGINT NOT NULL,
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME,
    PRIMARY KEY (id_giam_gia, id_san_pham_ct),
    FOREIGN KEY (id_giam_gia) REFERENCES giam_gia(id),
    FOREIGN KEY (id_san_pham_ct) REFERENCES san_pham_ct(id)
)


CREATE TABLE pt_thanh_toan
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ten NVARCHAR(50) NOT NULL, -- Tên phương thức thanh toán (ví dụ: Thanh toán khi nhận hàng, Chuyển khoản)
    ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT  -- Trạng thái (ví dụ: 1 = hoạt động, 0 = không hoạt động)
)

CREATE TABLE hoa_don --bảng này sẽ gộp 2 phần là hoá đơn và đơn hàng
(
	id BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_nguoi_tao BIGINT ,--Chính là người tạo đơn hàng , có thể là khách hàng tạo đơn hàng online  hoặc nhân viên cùng admin tạo hoá đơn tại quầy.
	id_nguoi_xuat BIGINT , -- Chính là người xuất hoá đơn (gọi là chốt hoá đơn ấy)
	id_thanh_toan BIGINT ,
	id_khach_hang BIGINT ,
	ma NVARCHAR(225),
	nguoi_dat_hang NVARCHAR(225),
	nguoi_nhan_hang NVARCHAR(225),
	dia_chi_nhan_hang NVARCHAR(MAX),
	tong_so_luong_sp int NOT NULL,
	tong_tien DECIMAL(12, 2) NOT NULL,
	tien_thue DECIMAL(10, 2) ,
	ngay_dat DATETIME DEFAULT SYSDATETIME(),
    ngay_nhan DATETIME ,
	ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT ,
	mo_ta NVARCHAR (MAX),
	so_dt_nguoi_nhan NVARCHAR(15),
	ten_nguoi_giao_hang NVARCHAR(225),
	so_dt_nguoi_giao_hang NVARCHAR(15),

	FOREIGN KEY (id_nguoi_tao) REFERENCES nguoi_dung(id),
    FOREIGN KEY (id_nguoi_xuat) REFERENCES nguoi_dung(id),
	FOREIGN KEY (id_thanh_toan) REFERENCES pt_thanh_toan(id),
	FOREIGN KEY (id_khach_hang) REFERENCES nguoi_dung(id)
)
ALTER TABLE hoa_don
ADD trang_thai_thanh_toan INT DEFAULT 1;
ALTER TABLE hoa_don
ADD tien_khach_tra DECIMAL(15,2)
ALTER TABLE hoa_don
ADD tien_thua DECIMAL(15,2)

CREATE TABLE hoa_don_ct
(
	id BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_hoa_don BIGINT NOT NULL,
	id_san_pham_ct BIGINT NOT NULL,
	ten_san_pham NVARCHAR(225),
	gia_tien DECIMAL(10, 2),
	so_luong INT NOT NULL,
	thanh_tien DECIMAL(12, 2) ,
	ngay_tao DATETIME DEFAULT SYSDATETIME(),
    ngay_sua DATETIME ,
    ngay_xoa DATETIME ,
    trang_thai INT ,
	FOREIGN KEY (id_hoa_don) REFERENCES hoa_don(id),
	FOREIGN KEY (id_san_pham_ct) REFERENCES san_pham_ct(id) 
)

CREATE TABLE invalidated_token
(
	id UNIQUEIDENTIFIER PRIMARY KEY,
	expiryTime DATE 
)

CREATE TABLE lich_su_thao_tac_don_hang
(
	id BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_hoa_don BIGINT ,
	tieu_de NVARCHAR(225),
	nguoi_thuc_hien NVARCHAR (225),
	noi_dung NVARCHAR (MAX),
	ngay_cap_nhat DATE
		FOREIGN KEY (id_hoa_don) REFERENCES hoa_don(id)

)




	
INSERT INTO mau_sac (ma, ten, mo_ta, trang_thai)
VALUES 
    ('#000000', N'Đen', N'Màu đen tuyền', 1),
    ('#FFFF00', N'Vàng', N'Màu vàng sáng', 1),
    ('#FFA500', N'Cam', N'Màu cam tươi', 1),
    ('#FF0000', N'Đỏ', N'Màu đỏ rực', 1),
    ('#808080', N'Xám', N'Màu xám trung tính', 1),
    ('#A52A2A', N'Nâu', N'Màu nâu đậm', 1);

-- Thêm hình ảnh cho màu Đen (id_mau_sac = 1)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (1, 'balo1.jpg', 1),
    (1, 'balo2.jpg', 1),
    (1, 'balo3.jpg', 1),
    (1, 'balo4.jpg', 1),
    (1, 'balo5.jpg', 1),
    (1, 'balo6.jpg', 1),
    (1, 'balo7.jpg', 1),
    (1, 'balo8.jpg', 1),
    (1, 'balo9.jpg', 1),
    (1, 'balo10.jpg', 1),
    (1, 'balo11.jpg', 1),
    (1, 'balo12.jpg', 1),
    (1, 'balo13.jpg', 1),
    (1, 'balo14.jpg', 1);

-- Thêm hình ảnh cho màu Vàng (id_mau_sac = 2)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (2, 'balo15.jpg', 1),
    (2, 'balo16.jpg', 1),
    (2, 'balo17.jpg', 1),
    (2, 'balo18.jpg', 1),
    (2, 'balo19.jpg', 1),
    (2, 'balo20.jpg', 1),
    (2, 'balo21.jpg', 1),
    (2, 'balo22.jpg', 1),
    (2, 'balo23.jpg', 1),
    (2, 'balo24.jpg', 1),
    (2, 'balo25.jpg', 1),
    (2, 'balo26.jpg', 1),
    (2, 'balo27.jpg', 1),
    (2, 'balo28.jpg', 1);

-- Thêm hình ảnh cho màu Cam (id_mau_sac = 3)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (3, 'balo29.jpg', 1),
    (3, 'balo30.jpg', 1),
    (3, 'balo31.jpg', 1),
    (3, 'balo32.jpg', 1),
    (3, 'balo33.jpg', 1),
    (3, 'balo34.jpg', 1),
    (3, 'balo35.jpg', 1),
    (3, 'balo36.jpg', 1),
    (3, 'balo37.jpg', 1),
    (3, 'balo38.jpg', 1),
    (3, 'balo39.jpg', 1),
    (3, 'balo40.jpg', 1),
    (3, 'balo41.jpg', 1);

-- Thêm hình ảnh cho màu Đỏ (id_mau_sac = 4)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (4, 'balo42.jpg', 1),
    (4, 'balo43.jpg', 1),
    (4, 'balo44.jpg', 1),
    (4, 'balo45.jpg', 1),
    (4, 'balo46.jpg', 1),
    (4, 'balo47.jpg', 1),
    (4, 'balo48.jpg', 1),
    (4, 'balo49.jpg', 1),
    (4, 'balo50.jpg', 1),
    (4, 'balo51.jpg', 1),
    (4, 'balo52.jpg', 1),
    (4, 'balo53.jpg', 1),
    (4, 'balo54.jpg', 1);

-- Thêm hình ảnh cho màu Xám (id_mau_sac = 5)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (5, 'balo55.jpg', 1),
    (5, 'balo56.jpg', 1),
    (5, 'balo57.jpg', 1),
    (5, 'balo58.jpg', 1),
    (5, 'balo59.jpg', 1),
    (5, 'balo60.jpg', 1),
    (5, 'balo61.jpg', 1),
    (5, 'balo62.jpg', 1),
    (5, 'balo63.jpg', 1),
    (5, 'balo64.jpg', 1),
    (5, 'balo65.jpg', 1),
    (5, 'balo66.jpg', 1),
    (5, 'balo67.jpg', 1);

-- Thêm hình ảnh cho màu Nâu (id_mau_sac = 6)
INSERT INTO hinh_anh_mau_sac (id_mau_sac, hinh_anh, trang_thai)
VALUES 
    (6, 'balo68.jpg', 1),
    (6, 'balo69.jpg', 1),
    (6, 'balo70.jpg', 1),
    (6, 'balo71.jpg', 1),
    (6, 'balo72.jpg', 1),
    (6, 'balo73.jpg', 1),
    (6, 'balo74.jpg', 1),
    (6, 'balo75.jpg', 1),
    (6, 'balo76.jpg', 1),
    (6, 'balo77.jpg', 1),
    (6, 'balo78.jpg', 1),
    (6, 'balo79.jpg', 1),
    (6, 'balo80.jpg', 1);

INSERT INTO san_pham (ma, ten, trang_thai)
VALUES 
    ('SP001', 'Premium Travel Backpack', 1),
    ('SP002', 'Simple Fashion Backpack', 1),
    ('SP003', 'Shockproof Laptop Backpack', 1),
    ('SP004', 'Sporty Backpack', 1),
    ('SP005', 'Premium Leather Backpack', 1),
    ('SP006', 'Convenient School Backpack', 1),
    ('SP007', 'Waterproof Hiking Backpack', 1),
    ('SP008', 'Womens Fashion Backpack', 1),
    ('SP009', 'Professional Office Backpack', 1),
    ('SP010', 'Cute Mini Backpack', 1);


-- Bang thuong_hieu
INSERT INTO thuong_hieu (ma, ten, mo_ta, trang_thai)
VALUES 
    ('TH001', 'Nike', 'Thuong hieu the thao noi tieng toan cau', 1),
    ('TH002', 'Adidas', 'Thuong hieu the thao va thoi trang cao cap', 1),
    ('TH003', 'Samsonite', 'Thuong hieu vali va balo ben bi', 1),
    ('TH004', 'Herschel', 'Thuong hieu balo thoi trang hien dai', 1),
    ('TH005', 'Anello', 'Thuong hieu balo phong cach Nhat Ban', 1);

-- Bang kich_thuoc
INSERT INTO kich_thuoc (ma, ten, mo_ta, trang_thai)
VALUES 
    ('KT001', '50 x 30 x 20 cm', 'Kich thuoc phu hop cho balo du lich', 1),
    ('KT002', '45 x 28 x 18 cm', 'Kich thuoc chuan cho balo laptop', 1),
    ('KT003', '40 x 25 x 15 cm', 'Kich thuoc nho gon cho balo thoi trang', 1),
    ('KT004', '55 x 35 x 25 cm', 'Kich thuoc lon cho balo phuot', 1),
    ('KT005', '30 x 20 x 10 cm', 'Kich thuoc mini cho balo tre em', 1);


-- Bang xuat_xu
INSERT INTO xuat_xu (ma, ten, mo_ta, trang_thai)
VALUES 
    ('XX001', 'Vietnam', N'Sản xuất tại Việt Nam', 1),
    ('XX002', 'China', N'Sản xuất tại Trung Quốc', 1),
    ('XX003', 'Japan', N'Sản xuất tại Nhật Bản', 1),
    ('XX004', 'Korea', N'Sản xuất tại Hàn Quốc', 1),
    ('XX005', 'Thailand', N'Sản xuất tại Thái Lan', 1);

-- Bang chat_lieu
INSERT INTO chat_lieu (ma, ten, mo_ta, trang_thai)
VALUES 
    ('CL001', 'Vai Polyester', N'Chất liệu bền, nhẹ, chống thấm tốt', 1),
    ('CL002', 'Da That', N'Chất liệu da cao cấp, sang trọng', 1),
    ('CL003', 'Vai Canvas', N'Chất liệu vải dày, thân thiện môi trường', 1),
    ('CL004', 'Nylon', N'Chất liệu nhẹ, chống mài mòn', 1),
    ('CL005', 'Vai Du', N'Chất liệu chống thấm, phù hợp balo du lịch', 1);

-- Bang chuc_vu
INSERT INTO chuc_vu (ten, trang_thai)
VALUES 
    ( 'ADMIN', 1),
    ( 'STAFF', 1),
    ( 'USER', 1);

INSERT INTO quyen (ten)
VALUES
    ('CREATE_PRODUCT'),        -- Tạo sản phẩm (bong bóng, phụ kiện)
    ('UPDATE_PRODUCT'),        -- Sửa thông tin sản phẩm
    ('DELETE_PRODUCT'),        -- Xóa sản phẩm
    ('VIEW_PRODUCT'),          -- Xem thông tin sản phẩm cụ thể
    ('VIEW_ALL_PRODUCTS'),     -- Xem tất cả sản phẩm
    ('CREATE_ORDER'),          -- Tạo đơn hàng
    ('UPDATE_ORDER'),          -- Sửa đơn hàng
    ('DELETE_ORDER'),          -- Hủy đơn hàng
    ('VIEW_ORDER'),            -- Xem đơn hàng cụ thể
    ('VIEW_ALL_ORDERS'),       -- Xem tất cả đơn hàng
    ('CREATE_CUSTOMER'),       -- Tạo thông tin khách hàng
    ('UPDATE_CUSTOMER'),       -- Sửa thông tin khách hàng
    ('DELETE_CUSTOMER'),       -- Xóa hoặc khóa tài khoản khách hàng
    ('VIEW_CUSTOMER'),         -- Xem thông tin khách hàng cụ thể
    ('VIEW_ALL_CUSTOMERS'),    -- Xem tất cả khách hàng
    ('MANAGE_INVENTORY'),      -- Quản lý tồn kho (cập nhật số lượng bong bóng, bình helium)
    ('PROCESS_PAYMENTS'),      -- Xử lý thanh toán (xác nhận thanh toán, hoàn tiền)
    ('MANAGE_DISCOUNTS'),      -- Quản lý giảm giá (tạo, áp dụng khuyến mãi, mã giảm giá)
    ('VIEW_REPORTS'),          -- Xem báo cáo (báo cáo doanh thu, tồn kho, phân tích)
    ('MANAGE_SHIPPING'),       -- Quản lý vận chuyển (cập nhật tùy chọn giao hàng, trạng thái)
    ('MANAGE_REVIEWS'),        -- Quản lý đánh giá (kiểm duyệt đánh giá, bình luận)
    ('MANAGE_CATEGORIES'),     -- Quản lý danh mục (tạo, sửa, xóa danh mục sản phẩm)
    ('SEND_NOTIFICATIONS'),    -- Gửi thông báo (email, thông báo đến khách hàng)
    ('MANAGE_SETTINGS'),       -- Quản lý cài đặt (cấu hình website, thuế, phí vận chuyển)
    ('APPROVE_ACTIONS'),       -- Phê duyệt hành động (duyệt hoàn tiền, đơn hàng giá trị cao)
    ('VIEW_LOGS'),             -- Xem nhật ký hệ thống (lịch sử hoạt động, lỗi hệ thống)
    ('MANAGE_USERS');          -- Quản ly người dùng (tạo, sửa, xóa tài khoản nhân viên/quản trị)

INSERT INTO phan_quyen_chuc_vu (id_chuc_vu, id_quyen)
VALUES
    (1, 1),  -- CREATE_PRODUCT
    (1, 2),  -- UPDATE_PRODUCT
    (1, 3),  -- DELETE_PRODUCT
    (1, 4),  -- VIEW_PRODUCT
    (1, 5),  -- VIEW_ALL_PRODUCTS
    (1, 6),  -- CREATE_ORDER
    (1, 7),  -- UPDATE_ORDER
    (1, 8),  -- DELETE_ORDER
    (1, 9),  -- VIEW_ORDER
    (1, 10), -- VIEW_ALL_ORDERS
    (1, 11), -- CREATE_CUSTOMER
    (1, 12), -- UPDATE_CUSTOMER
    (1, 13), -- DELETE_CUSTOMER
    (1, 14), -- VIEW_CUSTOMER
    (1, 15), -- VIEW_ALL_CUSTOMERS
    (1, 16), -- MANAGE_INVENTORY
    (1, 17), -- PROCESS_PAYMENTS
    (1, 18), -- MANAGE_DISCOUNTS
    (1, 19), -- VIEW_REPORTS
    (1, 20), -- MANAGE_SHIPPING
    (1, 21), -- MANAGE_REVIEWS
    (1, 22), -- MANAGE_CATEGORIES
    (1, 23), -- SEND_NOTIFICATIONS
    (1, 24), -- MANAGE_SETTINGS
    (1, 25), -- APPROVE_ACTIONS
    (1, 26), -- VIEW_LOGS
    (1, 27); -- MANAGE_USERS

INSERT INTO phan_quyen_chuc_vu (id_chuc_vu, id_quyen)
VALUES
    (2, 1),  -- CREATE_PRODUCT
    (2, 2),  -- UPDATE_PRODUCT
    (2, 4),  -- VIEW_PRODUCT
    (2, 5),  -- VIEW_ALL_PRODUCTS
    (2, 6),  -- CREATE_ORDER
    (2, 7),  -- UPDATE_ORDER
    (2, 9),  -- VIEW_ORDER
    (2, 10), -- VIEW_ALL_ORDERS
    (2, 14), -- VIEW_CUSTOMER
    (2, 15), -- VIEW_ALL_CUSTOMERS
    (2, 16), -- MANAGE_INVENTORY
    (2, 17), -- PROCESS_PAYMENTS
    (2, 18), -- MANAGE_DISCOUNTS
    (2, 19), -- VIEW_REPORTS
    (2, 20), -- MANAGE_SHIPPING
    (2, 21), -- MANAGE_REVIEWS
    (2, 22), -- MANAGE_CATEGORIES
    (2, 23); -- SEND_NOTIFICATIONS

INSERT INTO phan_quyen_chuc_vu (id_chuc_vu, id_quyen)
VALUES
    (3, 4),  -- VIEW_PRODUCT
    (3, 5),  -- VIEW_ALL_PRODUCTS
    (3, 6),  -- CREATE_ORDER
    (3, 9),  -- VIEW_ORDER
    (3, 12); -- UPDATE_CUSTOMER

--INSERT INTO giam_gia ( id_nguoi_dung,ma, ten_dot_giam, giam_gia, giam_toi_da, dieu_kien_giam, so_luong, nguoi_tao, ngay_bat_dau, ngay_ket_thuc, mo_ta, trang_thai)
--VALUES 
--    ( 1,'GG001', 'Tet Ruc Ro 2025', 0.30, 100000.00, 700000.00, 100, 'Tran Van Hoa', '2025-06-24 00:00:00', '2025-08-27 23:59:59', 'Giam gia balo du lich cho Tet 2025', 2);

  
INSERT INTO san_pham_ct (id_san_pham, id_mau_sac, id_thuong_hieu, id_size, id_xuat_xu, id_chat_lieu, ma, gia_nhap, gia_ban, so_luong, trang_thai, mo_ta, id_hinh_anh_mau_sac)
VALUES 
(1, 4, 2, 4, 2, 5, 'SPCT011', 850000.00, 1300000.00, 90, 1, 'Balo du lich cao cap Adidas, mau do, chat lieu vai du chong tham, kich thuoc lon 55x35x25 cm, san xuat tai Trung Quoc',1),
(1, 5, 1, 1, 3, 1, 'SPCT012', 750000.00, 1150000.00, 100, 1, 'Balo du lich cao cap Nike, mau xam, chat lieu polyester, kich thuoc 50x30x20 cm, san xuat tai Nhat Ban',2),
(1, 6, 4, 4, 4, 4, 'SPCT013', 700000.00, 1100000.00, 80, 1, 'Balo du lich cao cap Herschel, mau nau, chat lieu nylon, kich thuoc lon 55x35x25 cm, san xuat tai Han Quoc',3),
(2, 1, 5, 3, 5, 3, 'SPCT014', 250000.00, 400000.00, 150, 1, 'Balo thoi trang Anello, mau den, chat lieu canvas, kich thuoc nho gon 40x25x15 cm, san xuat tai Thai Lan',4),
(2, 3, 2, 3, 1, 1, 'SPCT015', 300000.00, 500000.00, 140, 1, 'Balo thoi trang Adidas, mau cam, chat lieu polyester, kich thuoc 40x25x15 cm, san xuat tai Viet Nam',5),
(2, 5, 4, 3, 2, 4, 'SPCT016', 280000.00, 450000.00, 160, 1, 'Balo thoi trang Herschel, mau xam, chat lieu nylon, kich thuoc 40x25x15 cm, san xuat tai Trung Quoc',6),
(3, 2, 3, 2, 4, 2, 'SPCT017', 1000000.00, 1500000.00, 70, 1, 'Balo laptop Samsonite, mau vang, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Han Quoc',7),
(3, 4, 1, 2, 1, 4, 'SPCT018', 650000.00, 950000.00, 80, 1, 'Balo laptop Nike, mau do, chat lieu nylon chong soc, kich thuoc 45x28x18 cm, san xuat tai Viet Nam',8),
(3, 6, 2, 2, 5, 5, 'SPCT019', 600000.00, 900000.00, 90, 1, 'Balo laptop Adidas, mau nau, chat lieu vai du, kich thuoc 45x28x18 cm, san xuat tai Thai Lan',9),
(4, 5, 2, 1, 3, 1, 'SPCT020', 450000.00, 700000.00, 110, 1, 'Balo the thao Adidas, mau xam, chat lieu polyester, kich thuoc 50x30x20 cm, san xuat tai Nhat Ban',10),
(4, 1, 1, 1, 2, 5, 'SPCT021', 400000.00, 650000.00, 120, 1, 'Balo the thao Nike, mau den, chat lieu vai du, kich thuoc 50x30x20 cm, san xuat tai Trung Quoc',11),
(4, 2, 4, 1, 4, 4, 'SPCT022', 350000.00, 550000.00, 130, 1, 'Balo the thao Herschel, mau vang, chat lieu nylon, kich thuoc 50x30x20 cm, san xuat tai Han Quoc',12),
(5, 1, 3, 2, 2, 2, 'SPCT023', 1600000.00, 2200000.00, 50, 1, 'Balo da cao cap Samsonite, mau den, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Trung Quoc',13),
(5, 4, 1, 2, 1, 2, 'SPCT024', 1400000.00, 1900000.00, 60, 1, 'Balo da cao cap Nike, mau do, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Viet Nam',14),
(5, 5, 4, 2, 3, 2, 'SPCT025', 1500000.00, 2000000.00, 55, 1, 'Balo da cao cap Herschel, mau xam, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Nhat Ban',15),
(6, 3, 5, 3, 1, 3, 'SPCT026', 200000.00, 350000.00, 200, 1, 'Balo hoc sinh Anello, mau cam, chat lieu canvas, kich thuoc 40x25x15 cm, san xuat tai Viet Nam',16),
(6, 1, 2, 3, 5, 1, 'SPCT027', 220000.00, 380000.00, 190, 1, 'Balo hoc sinh Adidas, mau den, chat lieu polyester, kich thuoc 40x25x15 cm, san xuat tai Thai Lan',17),
(6, 5, 4, 3, 2, 4, 'SPCT028', 230000.00, 390000.00, 180, 1, 'Balo hoc sinh Herschel, mau xam, chat lieu nylon, kich thuoc 40x25x15 cm, san xuat tai Trung Quoc',18),
(7, 2, 3, 4, 4, 5, 'SPCT029', 750000.00, 1150000.00, 80, 1, 'Balo phuot Samsonite, mau vang, chat lieu vai du chong tham, kich thuoc lon 55x35x25 cm, san xuat tai Han Quoc',19),
(7, 4, 1, 4, 1, 1, 'SPCT030', 700000.00, 1100000.00, 90, 1, 'Balo phuot Nike, mau do, chat lieu polyester, kich thuoc lon 55x35x25 cm, san xuat tai Viet Nam',20),
(7, 6, 2, 4, 5, 5, 'SPCT031', 720000.00, 1120000.00, 85, 1, 'Balo phuot Adidas, mau nau, chat lieu vai du, kich thuoc lon 55x35x25 cm, san xuat tai Thai Lan',21),
(8, 4, 5, 3, 2, 3, 'SPCT032', 320000.00, 520000.00, 140, 1, 'Balo thoi trang nu Anello, mau do, chat lieu canvas, kich thuoc 40x25x15 cm, san xuat tai Trung Quoc',22),
(8, 1, 4, 3, 3, 4, 'SPCT033', 300000.00, 500000.00, 150, 1, 'Balo thoi trang nu Herschel, mau den, chat lieu nylon, kich thuoc 40x25x15 cm, san xuat tai Nhat Ban',23),
(8, 6, 2, 3, 4, 1, 'SPCT034', 310000.00, 510000.00, 145, 1, 'Balo thoi trang nu Adidas, mau nau, chat lieu polyester, kich thuoc 40x25x15 cm, san xuat tai Han Quoc',24),
(9, 2, 3, 2, 5, 2, 'SPCT035', 950000.00, 1400000.00, 65, 1, 'Balo cong so Samsonite, mau vang, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Thai Lan',25),
(9, 4, 2, 2, 2, 2, 'SPCT036', 900000.00, 1300000.00, 70, 1, 'Balo cong so Adidas, mau do, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Trung Quoc',26),
(9, 1, 1, 2, 1, 2, 'SPCT037', 920000.00, 1350000.00, 75, 1, 'Balo cong so Nike, mau den, chat lieu da that, kich thuoc 45x28x18 cm, san xuat tai Viet Nam',27),
(10, 5, 5, 5, 3, 4, 'SPCT038', 180000.00, 320000.00, 200, 1, 'Balo mini Anello, mau xam, chat lieu nylon, kich thuoc nho 30x20x10 cm, san xuat tai Nhat Ban',28),
(10, 3, 4, 5, 4, 3, 'SPCT039', 170000.00, 310000.00, 210, 1, 'Balo mini Herschel, mau cam, chat lieu canvas, kich thuoc nho 30x20x10 cm, san xuat tai Han Quoc',29),
(10, 2, 2, 5, 1, 1, 'SPCT040', 160000.00, 300000.00, 220, 1, 'Balo mini Adidas, mau vang, chat lieu polyester, kich thuoc nho 30x20x10 cm, san xuat tai Viet Nam',30);

INSERT INTO pt_thanh_toan (ten, trang_thai)
VALUES 
(N'Thanh toán khi nhận hàng', 1),
(N'Thanh toán tại quầy', 1),
(N'Thanh toán qua ví VNP', 1);

UPDATE san_pham_ct
SET gia_ban_goc = gia_ban
WHERE gia_ban_goc IS NULL;

INSERT INTO nguoi_dung (
    id_chuc_vu,
    ma,
    ho_ten,
    so_dien_thoai,
    dia_chi,
    gioi_tinh,
    nam_sinh,
    ngay_tao
)
VALUES (
    3, -- id_chuc_vu
    N'KH001', -- mã
    N'Khách lẻ', -- họ tên
    N'Không xác định', -- số điện thoại
    N'Không xác định', -- địa chỉ
    3, -- giới tính (bạn để là 3)
    '2000-01-01', -- năm sinh
    SYSDATETIME() -- ngày tạo
);




