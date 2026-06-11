clc
  amino_img_f22=imread('img1111.jpg');
%  amino_img_f222 = imnoise(amino_img_f2 ,'salt & pepper'); 
% for i=1:size(amino_img_f222,1)
%     for j=1:size(amino_img_f222,2)
%         if amino_img_f222(i,j)>64 && amino_img_f222(i,j)<91
%             amino_img_f333(i,j)=char(amino_img_f222(i,j));
%         else
%             amino_img_f333(i,j)=char(45);
%         end
%     end
% end

     amino_img_f000 = imnoise(uint8(amino_img_f2) ,'salt & pepper');
%amino_img_f000 = imnoise(uint8(amino_img_f2), 'gaussian');% ,'speckle');
 amino_img_f222 = char(amino_img_f000);
%
decrypted_amino_img_f=decrypt_entir_rows_columns(amino_img_f222,p_key_r3, p_key_c3, p_key_each_r3, p_key_each_c3,sub_row3,no_sub_rows3,sub_column3,no_sub_column3);
decrypted_dna_permuted_img=from_amino_to_dna2(decrypted_amino_img_f, key_amino);
decrypted_dna_img=decrypt_entir_rows_columns(decrypted_dna_permuted_img,p_key_r2, p_key_c2, p_key_each_r2, p_key_each_c2,sub_row2,no_sub_rows2,sub_column2,no_sub_column2);
decrypted_img_out_dna_permuted=from_dna_to_img(char(decrypted_dna_img));
decrypted_img_out_dna=decrypt_entir_rows_columns(decrypted_img_out_dna_permuted,p_key_r1, p_key_c1, p_key_each_r1, p_key_each_c1,sub_row1,no_sub_rows1,sub_column1,no_sub_column1);
decrypted_original_img=decryption_perm_256_length(decrypted_img_out_dna,f_perm_r,f_perm_c);
imshow(decrypted_original_img)
figure
imshow(amino_img_f000)