% Copyright (c) OpenSourceSDRLab - https://www.opensourcesdrlab.com
% Generates unsigned_sin10x512.coe: one period of a 10-bit sine, 512 samples
bit_width=10;
X=linspace(0,2*pi,512);% 512 points evenly spaced over 0..2*pi
Y=((2^bit_width-1)/2)*(sin(X)+1);% sine wave between 0 and 2^bit_width-1
Y=uint16(Y);        % convert to unsigned 16-bit
subplot(1,2,1);
plot(X,Y,'r');         % plot the original waveform
title('Before truncation');
xlabel('x');
ylabel('y');

B=linspace(0,2*pi,512);% 512 points evenly spaced over 0..2*pi
for i = 1:length(Y)
   B(i)=bitand(Y(i),(2^bit_width)-1);% clear the bits above bit_width with bitand
end

subplot(1,2,2);
plot(X,B,'g' );         % plot the truncated waveform
title('After truncation');
xlabel('x');
ylabel('y')


fid0 = fopen('unsigned_sin10x512.coe', 'wt');% open the output file
fprintf(fid0,'MEMORY_INITIALIZATION_RADIX=16;\nMEMORY_INITIALIZATION_VECTOR=\n');% write the COE file header
% write each sample (bit_width bits) in hexadecimal
for i = 1:length(B)
    fprintf(fid0, '%03x\n',B(i)); % low bit_width bits, hexadecimal
end
fid0 = fclose(fid0);% close the file

