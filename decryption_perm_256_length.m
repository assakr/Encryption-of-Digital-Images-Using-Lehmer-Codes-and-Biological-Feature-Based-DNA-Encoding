function img_data_f=decryption_perm_256_length(img_data3,f_perm_r,f_perm_c)
% clear
% img_data=imread(['256 X 256\man.jpg']);
% img_data2=img_data;
[r,c]=size(img_data3);
% perm=[];
% f_perm_r=[];
% img_data3=imread('permuted_img.jpg');
% imshow(img_data3)
for i=1:c
    f=find(f_perm_c==i);
    img_data0(:,i)=uint8(img_data3(:,f));
end
for i=1:r
    f=find(f_perm_r==i);
    img_data_f(i,:)=uint8(img_data0(f,:));
end

%imshow(img_data_f)
imwrite(uint8(img_data_f),'origin_img.jpg','JPG');
end


