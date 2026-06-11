function decrypted_img=decrypt_entir_rows_columns(img1,p_key_r, p_key_c, p_key_each_r, p_key_each_c,sub_row,no_sub_rows,sub_column,no_sub_column)
%img1=encrpted_img2;
%p_key_r(i,:)=perm_sub_rows;
for i=1:size(img1,2)
    column=img1(:,i);
    decrypted_col=column;
%     perm_sub_rows_i=p_key_r(i,:);
    for j=1:no_sub_column
        idx1=(j-1)*sub_column+1;
        idx2=j*sub_column;
    % p_key_r should be the index of this permutation
    f=p_key_c(i,j);
    idx11=(f-1)*sub_column+1;
    idx22=f*sub_column;
    decrypted_sub_column=column(idx11:idx22);
    for t=1:sub_column
        f1=find(p_key_each_c{i}{j}==t);
        decrypted_perm_sub_column(t)=f1;
    end
    decrypted_column(idx1:idx2)=decrypted_sub_column(decrypted_perm_sub_column);
    end
    decrypted_img2(:,i)=decrypted_column;
end
% imshow(decrypted_img2)
%%
img1=decrypted_img2;
%p_key_r(i,:)=perm_sub_rows;
for i=1:size(img1,1)
    row=img1(i,:);
    decrypted_row=row;
%     perm_sub_rows_i=p_key_r(i,:);
    for j=1:no_sub_rows
        idx1=(j-1)*sub_row+1;
        idx2=j*sub_row;
    % p_key_r should be the index of this permutation
    f=p_key_r(i,j);
    idx11=(f-1)*sub_row+1;
    idx22=f*sub_row;
    decrypted_sub_row=row(idx11:idx22);
    for t=1:sub_row
        f1=find(p_key_each_r{i}{j}==t);
        decrypted_perm_sub_row(t)=f1;
    end
    decrypted_row(idx1:idx2)=decrypted_sub_row(decrypted_perm_sub_row);
    end
    decrypted_img(i,:)=decrypted_row;
end
% imshow(decrypted_img)
disp('/\/\/\/\/\/\/\ Decrypted rows and columns is done /\/\/\/\/\/\/\/\')
end