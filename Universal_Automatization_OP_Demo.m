clear workspace;
clc;

prompt1 = 'Протяжённость профиля ';
Lm = input(prompt1);

prompt2 = 'Шаг ПП ';
pp = input(prompt2);

prompt3 = 'Шаг ПВ ';
pv = input(prompt3);

prompt4 = 'Количество раскладок ';
r = input(prompt4);

prompt5 = 'Количество выносов ';
v = input(prompt5);

prompt6 = 'Шаг выноса ';
sv = input(prompt6);

l=Lm+(Lm/2+1)*(r-1);
k=round(Lm/pv);
k1=round(l/pv)+1;

%   О Б О Б Щ Ё Н Н А Я   П Л О С К О С Т Ь

figure
x=0:1:Lm;
y=-x;
plot(x,y,'b');

x=(-20-v*pv):pv:(20+Lm+Lm/2*(r-1)+v*pv);
subplot(5, 5, [1 15])
%ПВ
for m=(0):pv:(pv*(k1-1))
    y=x-m;
    hold on
    plot(x,y)
end

for r1=0:(r-1)
%ПВ: Выносы с заданным шагом слева
for ml=(-v*sv+(Lm/2+1)*r1):sv:((Lm/2+1)*r1)
    y=x-ml;
    hold on
    plot(x,y)
end

%ПВ: Выносы с заданным шагом справа
for mr=(Lm+pp+(Lm/2+1)*r1+sv):sv:(Lm+pp+(Lm/2+1)*r1+v*sv)
    y=x-mr;
    hold on
    plot(x,y)
end
end

for r1=0:(r-1)
%ПП    
for n=((Lm/2+1)*r1):pp:(Lm+(Lm/2+1)*r1)
    x=((Lm/2+1)*r1):1:(Lm+(Lm/2+1)*r1);
    y=-x+n;
    hold on
    plot(x, y, 'b')
end
end

%for x=0:pv:(l+pv)
%    y=(-(k-1)*pv):pv:((k-1)*pv);
%    hold on
%    plot(x, y,'k--o')
%end
yline(0)
xline(0)
xline(l)
title('Обобщённая плоскость');
xlabel('x, м');
ylabel('l/2, м');
legend({'ПП','ПВ'},'Location','south','NumColumns',2)
xlim([-10 l+10]);
ylim([-10-Lm/2 Lm/2+10]);
grid on
box on

%   К Р А Т Н О С Т Ь

subplot(5, 5, [16 25])

k(1:(Lm+sv*v+(Lm/2+1)*(r-1)))=0;

Lmax=Lm+sv*v+(Lm/2+1)*(r-1);

for r1=0:(r-1)
sx=((Lm/2+1)*r1-1):pv:(Lm+(Lm/2+1)*(r1)+2);
rx=((Lm/2+1)*r1-1):pp:(Lm+(Lm/2+1)*(r1));
for i=1:length(sx)
    for j=1:length(rx)
        c(i,j)=(sx(i)+rx(j))/2;
    end
end

for L=0:(Lmax-1)
    for i=1:length(sx)
        for j=1:length(rx)
            if c(i,j) == L
                k(L+1)=k(L+1)+1;
            end
        end
    end
end

%Выносы с заданным шагом: Лево
sxl=((Lm/2+1)*r1-sv*v-1):sv:((Lm/2+1)*r1-sv-1);
rx=((Lm/2+1)*r1-1):pp:(Lm+(Lm/2+1)*(r1));
for i=1:length(sxl)
    for j=1:length(rx)
        c(i,j)=(sxl(i)+rx(j))/2;
    end
end

for L=0:(Lmax-1)
    for i=1:length(sxl)
        for j=1:length(rx)
            if c(i,j) == L
                k(L+1)=k(L+1)+1;
            end
        end
    end
end

%Выносы с заданным шагом: Право
sxr=(Lm+(Lm/2+1)*(r1)+pp-1+sv):sv:(Lm+(Lm/2+1)*(r1)+pp+sv*v);
rx=((Lm/2+1)*r1-1):pp:(Lm+(Lm/2+1)*(r1));
for i=1:length(sxr)
    for j=1:length(rx)
        c(i,j)=(sxr(i)+rx(j))/2;
    end
end

for L=0:(Lmax-1)
    for i=1:length(sxr)
        for j=1:length(rx)
            if c(i,j) == L
                k(L+1)=k(L+1)+1;
            end
        end
    end
end

end

area(k)
title('Кратность');
xline(0);
xline(l);
xlabel('x, м');
xlim([-10 l+10]);