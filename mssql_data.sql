USE sparkhub;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
SET IDENTITY_INSERT [role] ON;
INSERT INTO [role] (id, name) VALUES
(1, N'ROLE_USER'),
(2, N'ROLE_CREATOR'),
(3, N'ROLE_ADMIN');
SET IDENTITY_INSERT [role] OFF;
SET IDENTITY_INSERT [category] ON;
INSERT INTO [category] (id, name) VALUES
(1, N'Công nghệ'),
(2, N'Thiết kế'),
(3, N'Trò chơi'),
(4, N'Phim ảnh'),
(5, N'Âm nhạc');
SET IDENTITY_INSERT [category] OFF;
SET IDENTITY_INSERT [user] ON;
INSERT INTO [user] (id, username, password, email, avatar, create_time) VALUES
(101, N'admin', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'admin@sparkhub.com', N'/uploads/avatar6.jpg', SYSDATETIME()),
(102, N'alice', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'alice@example.com', N'/uploads/avatar1.jpg', SYSDATETIME()),
(103, N'bob', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'bob@example.com', N'/uploads/avatar2.jpg', SYSDATETIME()),
(104, N'charlie', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'charlie@example.com', N'/uploads/avatar3.jpg', SYSDATETIME()),
(105, N'dave', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'dave@example.com', N'/uploads/avatar4.jpg', SYSDATETIME()),
(106, N'eve', N'$2a$10$vBiupb2crCt4vibEpaAm9OQ8NuE9INaof9S/tUkL7zTlVCfKzJghe', N'eve@example.com', N'/uploads/avatar5.jpg', SYSDATETIME());
SET IDENTITY_INSERT [user] OFF;
INSERT INTO [user_role] (user_id, role_id) VALUES
(101, 1), (101, 2), (101, 3),
(102, 1), (102, 2),
(103, 1), (103, 2),
(104, 1),
(105, 1),
(106, 1), (106, 2);
SET IDENTITY_INSERT [project] ON;
INSERT INTO [project] (id, creator_id, category_id, title, description, cover_image, goal_amount, current_amount, end_time, status, create_time) VALUES
(10, 102, 1, N'Lịch thông minh màn hình E-Ink', N'Lịch để bàn tối giản, tự đồng bộ lịch trình, dùng màn hình E-Ink, pin chờ rất lâu.', N'/uploads/project_10_cover.jpg', 50000000.00, 398000.00, DATEADD(DAY, 30, SYSDATETIME()), 1, SYSDATETIME()),
(11, 103, 3, N'Miền Đất Pixel - RPG Roguelike phong cách cổ điển', N'Tìm lại tuổi thơ! Trò chơi độc lập kết hợp RPG kinh điển và yếu tố ngẫu nhiên Roguelike.', N'/uploads/project_11_cover.jpg', 100000000.00, 102650000.00, DATEADD(DAY, -10, SYSDATETIME()), 2, DATEADD(DAY, -40, SYSDATETIME())),
(12, 102, 2, N'Hệ thống sắp xếp bàn làm việc nam châm dạng mô-đun', N'Tự do lắp ghép, mở rộng không giới hạn. Mọi phụ kiện đều gắn bằng nam châm, giúp bàn luôn gọn.', N'/uploads/project_12_cover.jpg', 80000000.00, 600000.00, DATEADD(DAY, -5, SYSDATETIME()), 3, DATEADD(DAY, -35, SYSDATETIME())),
(13, 106, 5, N'Bên Rìa Thành Phố - Album dân ca độc lập đầu tay', N'10 ca khúc tự sáng tác kể chuyện những ngày đi trong phố, gọi vốn để thu âm và sản xuất.', N'/uploads/project_13_cover.jpg', 30000000.00, 0.00, DATEADD(DAY, 45, SYSDATETIME()), 0, SYSDATETIME()),
(14, 103, 4, N'Tiếng Vọng Không Gian - Phim ngắn khoa học viễn tưởng', N'Phi hành gia cô đơn phát hiện dấu hiệu sự sống trên Europa. Cần vốn để làm kỹ xảo hậu kỳ.', N'/uploads/project_14_cover.jpg', 200000000.00, 161920000.00, DATEADD(DAY, 15, SYSDATETIME()), 1, DATEADD(DAY, -15, SYSDATETIME()));
SET IDENTITY_INSERT [project] OFF;
SET IDENTITY_INSERT [project_reward] ON;
INSERT INTO [project_reward] (id, project_id, title, description, amount, stock, image_url) VALUES

(1001, 10, N'Đặt sớm: 1 lịch điện tử', N'Rẻ hơn giá bán lẻ 30%!', 99000.00, 200, N'/uploads/reward_10_1.jpg'),
(1002, 10, N'Tiêu chuẩn: 1 lịch điện tử', N'Gói bán lẻ tiêu chuẩn.', 129000.00, NULL, N'/uploads/reward_10_1.jpg'),
(1003, 10, N'Cao cấp: 1 lịch điện tử kèm bao da', N'Gồm một chiếc lịch và bao da thật làm riêng.', 299000.00, 100, N'/uploads/reward_10_2.jpg'),

(1101, 11, N'Bản số: mã kích hoạt trò chơi', N'Nhận một mã kích hoạt trò chơi trên Steam.', 50000.00, NULL, N'/uploads/reward_11_1.jpg'),
(1102, 11, N'Bản artbook số: mã kích hoạt và artbook', N'Gồm mã kích hoạt và bộ tư liệu thiết kế số độ phân giải cao.', 80000.00, NULL, N'/uploads/reward_11_2.jpg'),
(1103, 11, N'Bản sưu tầm vật lý', N'Gồm đĩa game, sách thiết kế, CD nhạc phim và áo thun chủ đề.', 500000.00, 500, N'/uploads/reward_11_3.jpg'),
(1104, 11, N'Ghi tên tri ân', N'Tên bạn xuất hiện trong danh sách cảm ơn đặc biệt ở cuối game!', 2000000.00, 100, NULL),
(1105, 11, N'Giám đốc sản xuất', N'Gồm bản sưu tầm, tên bạn được ghi ở cuối game với vai trò giám đốc sản xuất!', 50000000.00, 5, NULL),

(1201, 12, N'Bộ cơ bản', N'Gồm một đế và ba mô-đun tiêu chuẩn.', 100000.00, 300, N'/uploads/reward_12_1.jpg'),
(1202, 12, N'Bộ đầy đủ', N'Gồm hai đế và đủ 8 loại mô-đun chức năng.', 500000.00, 100, N'/uploads/reward_12_2.jpg'),

(1301, 13, N'Album số', N'Nhận bản số chất lượng cao ngay khi album phát hành.', 80000.00, NULL, N'/uploads/reward_13_1.jpg'),
(1302, 13, N'CD có chữ ký', N'Gồm CD có chữ ký và thiệp cảm ơn.', 250000.00, 200, N'/uploads/reward_13_2.jpg'),

(1401, 14, N'Bản số độ nét cao', N'Gửi liên kết xem phim 4K khi phim hoàn thành.', 120000.00, NULL, NULL),
(1402, 14, N'Đĩa Blu-ray kèm áp phích', N'Gồm đĩa Blu-ray và áp phích có chữ ký đoàn phim.', 300000.00, 500, N'/uploads/reward_14_1.jpg'),
(1403, 14, N'Cảm ơn cuối phim', N'Tên bạn xuất hiện trong danh sách người ủng hộ ở cuối phim.', 1500000.00, 100, NULL),
(1404, 14, N'Phó nhà sản xuất', N'Ghi tên cuối phim với vai trò phó nhà sản xuất và được mời dự buổi công chiếu.', 10000000.00, 10, NULL),
(1405, 14, N'Đồng sản xuất', N'Ghi tên đầu và cuối phim với vai trò đồng sản xuất, tham gia sâu vào dự án.', 50000000.00, 3, NULL);
SET IDENTITY_INSERT [project_reward] OFF;
SET IDENTITY_INSERT [backing] ON;
INSERT INTO [backing] (id, backer_id, project_id, reward_id, backing_amount, status, create_time) VALUES

(3001, 104, 10, 1001, 99000.00, 1, DATEADD(DAY, -2, SYSDATETIME())),  
(3002, 105, 10, 1003, 299000.00, 1, DATEADD(DAY, -1, SYSDATETIME())),  
(3003, 106, 10, 1001, 99000.00, 0, SYSDATETIME()),                         
(3004, 104, 10, 1002, 129000.00, 2, DATEADD(DAY, -1, SYSDATETIME())), 


(3005, 104, 11, 1102, 80000.00, 1, DATEADD(DAY, -30, SYSDATETIME())),  
(3006, 105, 11, 1103, 500000.00, 1, DATEADD(DAY, -25, SYSDATETIME())),  
(3007, 106, 11, 1104, 2000000.00, 1, DATEADD(DAY, -20, SYSDATETIME())), 
(3008, 101, 11, 1105, 50000000.00, 1, DATEADD(DAY, -15, SYSDATETIME())), 
(3009, 102, 11, 1105, 50000000.00, 1, DATEADD(DAY, -12, SYSDATETIME())), 


(3010, 105, 12, 1201, 100000.00, 1, DATEADD(DAY, -20, SYSDATETIME())), 
(3011, 106, 12, 1202, 500000.00, 1, DATEADD(DAY, -10, SYSDATETIME())), 


(3012, 104, 14, 1402, 300000.00, 1, DATEADD(DAY, -14, SYSDATETIME())),  
(3013, 106, 14, 1403, 1500000.00, 1, DATEADD(DAY, -12, SYSDATETIME())),  
(3014, 102, 14, 1401, 120000.00, 1, DATEADD(DAY, -10, SYSDATETIME())),  
(3015, 101, 14, 1404, 10000000.00, 1, DATEADD(DAY, -8, SYSDATETIME())),   
(3016, 103, 14, 1405, 50000000.00, 1, DATEADD(DAY, -5, SYSDATETIME())),   
(3017, 105, 14, 1405, 50000000.00, 1, DATEADD(DAY, -3, SYSDATETIME())),   
(3018, 104, 14, 1405, 50000000.00, 1, DATEADD(DAY, -1, SYSDATETIME()));
SET IDENTITY_INSERT [backing] OFF;
INSERT INTO [user_favorite] (user_id, project_id, create_time) VALUES
(104, 10, SYSDATETIME()), 
(104, 14, SYSDATETIME()), 
(106, 11, SYSDATETIME()), 
(102, 14, SYSDATETIME()), 
(101, 10, SYSDATETIME());
SET IDENTITY_INSERT [project_comment] ON;
INSERT INTO [project_comment] (id, project_id, user_id, parent_id, content, like_count, create_time) VALUES

(2001, 10, 104, NULL, N'Lịch này hiển thị được tiếng Trung không? Trông hay quá!', 1, DATEADD(DAY, -5, SYSDATETIME())),
(2002, 10, 102, 2001, N'Được bạn nhé! Máy có sẵn nhiều gói ngôn ngữ. Cảm ơn bạn đã ủng hộ!', 2, DATEADD(DAY, -4, SYSDATETIME())),
(2003, 10, 105, NULL, N'Pin dùng được bao lâu? Trang chi tiết chưa thấy ghi.', 0, DATEADD(DAY, -3, SYSDATETIME())),
(2004, 10, 102, 2003, N'Dùng hằng ngày (làm mới 2-3 lần), một lần sạc được khoảng 3-4 tuần.', 1, DATEADD(DAY, -3, SYSDATETIME())),


(2005, 14, 106, NULL, N'Đỉnh quá! Kỹ xảo trong đoạn giới thiệu rất ấn tượng!', 3, DATEADD(DAY, -10, SYSDATETIME())),
(2006, 14, 104, NULL, N'Mình đã ủng hộ gói 1.500.000 ₫, mong sớm được xem phim.', 1, DATEADD(DAY, -9, SYSDATETIME())),
(2007, 14, 103, 2006, N'Cảm ơn bạn rất nhiều! Nhóm đang gấp rút làm hậu kỳ, sẽ không phụ lòng mọi người!', 1, DATEADD(DAY, -8, SYSDATETIME())),


(2008, 11, 105, NULL, N'Mình phá đảo game ba ngày trước, hay lắm! Rất đáng chơi! Mong có DLC!', 2, DATEADD(DAY, -3, SYSDATETIME())),
(2009, 11, 103, 2008, N'Haha, cảm ơn bạn! Không ngờ bạn phá đảo nhanh vậy! DLC đang được lên kế hoạch!', 2, DATEADD(DAY, -2, SYSDATETIME()));
SET IDENTITY_INSERT [project_comment] OFF;
INSERT INTO [project_comment_like] (user_id, comment_id, create_time) VALUES
(106, 2001, DATEADD(DAY, -4, SYSDATETIME())),
(104, 2002, DATEADD(DAY, -4, SYSDATETIME())),
(105, 2002, DATEADD(DAY, -3, SYSDATETIME())),
(105, 2004, DATEADD(DAY, -2, SYSDATETIME())),
(104, 2005, DATEADD(DAY, -10, SYSDATETIME())),
(105, 2005, DATEADD(DAY, -9, SYSDATETIME())),
(102, 2005, DATEADD(DAY, -9, SYSDATETIME())),
(106, 2006, DATEADD(DAY, -8, SYSDATETIME())),
(104, 2007, DATEADD(DAY, -8, SYSDATETIME())),
(106, 2008, DATEADD(DAY, -2, SYSDATETIME())),
(102, 2008, DATEADD(DAY, -2, SYSDATETIME())),
(105, 2009, DATEADD(DAY, -1, SYSDATETIME())),
(106, 2009, DATEADD(DAY, -1, SYSDATETIME()));
SET IDENTITY_INSERT [notification] ON;
INSERT INTO [notification] (id, recipient_id, type, content, link_url, is_read, create_time, sender_id) VALUES

(4001, 103, N'PROJECT_SUCCESS', N'Chúc mừng! Dự án “Miền Đất Pixel” của bạn đã đạt mục tiêu gọi vốn!', N'/project/11', 1, DATEADD(DAY, -10, SYSDATETIME()), NULL),
(4002, 102, N'PROJECT_FAILED', N'Rất tiếc, dự án “Hệ thống sắp xếp bàn làm việc” của bạn gọi vốn không thành công.', N'/project/12', 1, DATEADD(DAY, -5, SYSDATETIME()), NULL),
(4003, 102, N'PROJECT_APPROVED', N'Dự án “Lịch thông minh E-Ink” của bạn đã được duyệt và bắt đầu gọi vốn!', N'/project/10', 1, DATEADD(DAY, -3, SYSDATETIME()), NULL),
(4004, 106, N'PROJECT_PENDING', N'Dự án “Bên Rìa Thành Phố” của bạn đã gửi, đang chờ quản trị viên duyệt.', N'/project/13', 0, SYSDATETIME(), NULL),


(4005, 102, N'NEW_PROJECT_COMMENT', N'charlie đã bình luận dự án “Lịch thông minh E-Ink” của bạn.', N'/project/10#comment-2001', 1, DATEADD(DAY, -5, SYSDATETIME()), 104),
(4006, 103, N'NEW_PROJECT_COMMENT', N'charlie đã bình luận dự án “Tiếng Vọng Không Gian” của bạn.', N'/project/14#comment-2006', 1, DATEADD(DAY, -9, SYSDATETIME()), 104),
(4007, 105, N'NEW_PROJECT_COMMENT', N'dave đã bình luận dự án “Lịch thông minh E-Ink” của bạn.', N'/project/10#comment-2003', 1, DATEADD(DAY, -3, SYSDATETIME()), 105),



(4008, 104, N'NEW_COMMENT_REPLY', N'alice đã trả lời bình luận của bạn: “Được bạn nhé! Máy có sẵn...”', N'/project/10#comment-2002', 1, DATEADD(DAY, -4, SYSDATETIME()), 102),
(4009, 104, N'NEW_COMMENT_REPLY', N'bob đã trả lời bình luận của bạn: “Cảm ơn bạn rất nhiều!...”', N'/project/14#comment-2007', 1, DATEADD(DAY, -8, SYSDATETIME()), 103),
(4010, 105, N'NEW_COMMENT_REPLY', N'bob đã trả lời bình luận của bạn: “Haha, cảm ơn bạn!...”', N'/project/11#comment-2009', 0, DATEADD(DAY, -2, SYSDATETIME()), 103),


(4011, 104, N'COMMENT_LIKED', N'eve đã thích bình luận của bạn.', N'/project/10#comment-2001', 1, DATEADD(DAY, -4, SYSDATETIME()), 106),
(4012, 102, N'COMMENT_LIKED', N'dave đã thích bình luận của bạn.', N'/project/10#comment-2002', 1, DATEADD(DAY, -3, SYSDATETIME()), 105),
(4013, 103, N'COMMENT_LIKED', N'eve đã thích bình luận của bạn.', N'/project/11#comment-2009', 0, DATEADD(DAY, -1, SYSDATETIME()), 106),
(4014, 106, N'COMMENT_LIKED', N'admin đã thích bình luận của bạn.', N'/project/14#comment-2005', 0, SYSDATETIME(), 101), 


(4015, 102, N'NEW_BACKING', N'charlie đã ủng hộ dự án “Lịch thông minh E-Ink” 99.000 ₫.', N'/project/10/backers', 1, DATEADD(DAY, -2, SYSDATETIME()), 104),
(4016, 102, N'NEW_BACKING', N'dave đã ủng hộ dự án “Lịch thông minh E-Ink” 299.000 ₫.', N'/project/10/backers', 0, DATEADD(DAY, -1, SYSDATETIME()), 105),
(4017, 103, N'NEW_BACKING', N'admin đã ủng hộ dự án “Tiếng Vọng Không Gian” 10.000.000 ₫.', N'/project/14/backers', 1, DATEADD(DAY, -8, SYSDATETIME()), 101);
SET IDENTITY_INSERT [notification] OFF;
UPDATE project SET end_time = DATEADD(DAY, 30, SYSDATETIME()) WHERE status = 1;
COMMIT;
