% ============================================================
% CHỌN ẢNH BẤT KỲ VÀ DỰ ĐOÁN KẾT QUẢ PHÂN LOẠI
% ============================================================

% Tải mạng đã huấn luyện từ file .mat
loaded_Network = load('net_checkpoint__720__2025_12_31__12_19_27.mat');
net = loaded_Network.net;

% Mở hộp thoại để chọn một file ảnh bất kỳ từ máy tính
initialPath = 'C:\Users\FPT\Downloads\20251\DL\BTL';

[filename, pathname] = uigetfile( ...
    {'*.jpg;*.png;*.jpeg;*.bmp','Image Files (*.jpg, *.png, *.jpeg, *.bmp)'}, ...
    'Chọn một ảnh để kiểm tra', ...
    initialPath);
if isequal(filename,0)
    disp('Bạn chưa chọn ảnh nào.');
    return;
end

% Đọc ảnh đã chọn
img = imread(fullfile(pathname, filename));

% Lấy kích thước đầu vào của mạng (giống lúc training)
Input_Layer_size = net.Layers(1).InputSize(1:2);

% Thay đổi kích thước ảnh cho phù hợp với mạng
img_resized = imresize(img, Input_Layer_size);

% Phân loại ảnh đã chọn
[Label, Probability] = classify(net, img_resized);

% Hiển thị ảnh và kết quả dự đoán
figure('WindowState','maximized');
imshow(img);
title(sprintf('Predicted: %s\nProbability: %.2f%%', string(Label), max(Probability)*100));