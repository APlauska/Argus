function col = colorGradients(name, toShow, useFineGradient)
% col = colorGradients(name, toShow, useFineGradient) - returns a gradient 
% of colors for the chosen gradient name
%   currently available names:
%       'stone', 'grey', 'red', 'blue', 'yellow', 'olive', 'green'
%       'teal', 'purple', 'orange', 'skin'
if nargin < 3
    useFineGradient = 0;
end

if nargin < 2
    toShow = 0;
end
if nargin == 0
    name = 'stone';
end

col = [];

grad = defineGradients;

chosenGrad = grad(strcmp({grad.name}, name));
if useFineGradient
    col = chosenGrad.fine;
else
    col = chosenGrad.default;
end

if toShow
    plotSingleGradient(col);
end

%template
% color = {'#','#','#','#','#','#'};


function grad = defineGradients

%ALL GRADIENTS

stone = {'#f6f3ec','#e0dbc7','#bfba9c','#9e997b','#7d785b','#575441'};
grey = {'#e2e2ea','#c1c7d5','#8e99ab','#647086','#404c62','#212c3e'};
red = {'#f9c9c7','#ea9a9d','#d95d5b','#c23637','#912322','#691815'};
blue = {'#c1e4fa','#92c4e9','#4d8fcb','#0067a9','#004586','#002752'};
yellow = {'#ffefbb','#f5d77f','#e8c047','#c59527','#926c17','#604b14'};
olive = {'#f2efaa','#dbd75c','#c2bf02','#909a15','#5b6c1c','#2f3d19'};
green = {'#d4e4bf','#96c36e','#57aa3e','#3d892e','#1f662a','#16341a'};
teal = {'#c5e3eb','#8cccce','#42b4b5','#018f99','#005d6e','#003245'};
purple = {'#e8d0e6','#cda0cb','#b271ab','#9d4488','#6e2769','#3f1847'};
orange = {'#fddbb5','#fbb874','#f48f3d','#e96302','#ae450b','#792c02'};
skin = {'#f7e2d1','#d8b599','#b78e72','#885f4d','#6a4638','#3c281d'};

chalk = {'#9e675f','#bf9169','#d6b665','#e0d167','#9ad6ae','#9cb6d6',...
    '#d490a8',"#A895C4",'#b0717c',"#558087"};


stone_fine = {'#f6f3ec', '#edeae3', '#e5e2da', '#dcd9d1', '#d4d1c8',...
    '#ccc9bf', '#c3c0b6', '#bbb8ad', '#b3b0a4', '#aaa79b', '#a29f92',...
    '#999689', '#918e80', '#898677', '#807d6e', '#787565', '#706d5c',...
    '#676453', '#5f5c4a', '#575441'};

grey_fine = {'#e2e2ea', '#d7d8e0', '#cdced7', '#c3c5ce', '#b9bbc5',...
    '#afb2bc', '#a5a8b3', '#9a9eaa', '#9095a1', '#868b98', '#7c828f',...
    '#727886', '#686f7d', '#5d6574', '#535b6b', '#495262', '#3f4859',...
    '#353f50', '#2b3547', '#212c3e'};

red_fine ={'#f9c9c7', '#f1bfbd', '#e9b6b4', '#e2adaa', '#daa3a1',...
    '#d39a98', '#cb918e', '#c38785', '#bc7e7c', '#b47572', '#ad6b69',...
    '#a5625f', '#9e5956', '#964f4d', '#8e4643', '#873d3a', '#7f3331',...
    '#782a27', '#70211e', '#691815'};

blue_fine = {'#c1e4fa', '#b6daf1', '#acd0e8', '#a2c6df', '#98bcd6',...
    '#8eb2cd', '#84a8c4', '#799ebc', '#6f94b3', '#658aaa', '#5b80a1',...
    '#517698', '#476c8f', '#3c6287', '#32587e', '#284e75', '#1e446c',...
    '#143a63', '#0a305a', '#002752'};

yellow_fine= {'#ffefbb', '#f6e6b2', '#eedda9', '#e5d5a0', '#ddcc97',...
    '#d5c38f', '#ccbb86', '#c4b27d', '#bca974', '#b3a16b', '#ab9863',...
    '#a2905a', '#9a8751', '#927e48', '#89763f', '#816d37', '#79642e',...
    '#705c25', '#68531c', '#604b14'};

olive_fine = {'#f2efaa', '#e7e5a2', '#dddc9a', '#d3d293', '#c8c98b',...
    '#bec083', '#b4b67c', '#aaad74', '#9fa46c', '#959a65', '#8b915d',...
    '#818756', '#767e4e', '#6c7546', '#626b3f', '#586237', '#4d592f',...
    '#434f28', '#394620', '#2f3d19'};

green_fine = {'#d4e4bf', '#cadab6', '#c0d1ad', '#b6c8a4', '#acbe9c',...
    '#a2b593', '#98ac8a', '#8ea382', '#849979', '#7a9070', '#708768',...
    '#667e5f', '#5c7456', '#526b4e', '#486245', '#3e593c', '#344f34',...
    '#2a462b', '#203d22', '#16341a'};

teal_fine = {'#c5e3eb', '#bad9e2', '#b0d0d9', '#a5c7d0', '#9bbdc8',...
    '#91b4bf', '#86abb6', '#7ca1ad', '#7298a5', '#678f9c', '#5d8593',...
    '#527c8a', '#487382', '#3e6979', '#336070', '#295767', '#1f4d5f',...
    '#144456', '#0a3b4d', '#003245'};

purple_fine = {'#e8d0e6', '#dfc6dd', '#d6bcd5', '#cdb2cc', '#c4a9c4',...
    '#bb9fbc', '#b295b3', '#a98cab', '#a082a3', '#97789a', '#8f6f92',...
    '#866589', '#7d5b81', '#745279', '#6b4870', '#623e68', '#593560',...
    '#502b57', '#47214f', '#3f1847'};

orange_fine = {'#fddbb5', '#f6d1ab', '#efc8a2', '#e8bf98', '#e1b68f',...
    '#daac85', '#d3a37c', '#cc9a73', '#c59169', '#be8860', '#b77e56',...
    '#b0754d', '#a96c43', '#a2633a', '#9b5a31', '#945027', '#8d471e',...
    '#863e14', '#7f350b', '#792c02'};

skin_fine = {'#f7e2d1', '#edd8c7', '#e3cebe', '#d9c4b4', '#cfbaab',...
    '#c5b1a1', '#bba798', '#b29d8e', '#a89385', '#9e897b', '#948072',...
    '#8a7668', '#806c5f', '#776255', '#6d584c', '#634f42', '#594539',...
    '#4f3b2f', '#453126', '#3c281d'};

grad(1).name = 'stone';
grad(1).default = stone;
grad(1).fine = stone_fine;

grad(2).name = 'grey';
grad(2).default = grey;
grad(2).fine = grey_fine;

grad(3).name = 'red';
grad(3).default = red;
grad(3).fine = red_fine;

grad(4).name = 'blue';
grad(4).default = blue;
grad(4).fine = blue_fine;

grad(5).name = 'yellow';
grad(5).default = yellow;
grad(5).fine = yellow_fine;

grad(6).name = 'olive';
grad(6).default = olive;
grad(6).fine = olive_fine;

grad(7).name = 'green';
grad(7).default = green;
grad(7).fine = green_fine;

grad(8).name = 'teal';
grad(8).default = teal;
grad(8).fine = teal_fine;

grad(9).name = 'purple';
grad(9).default = purple;
grad(9).fine = purple_fine;

grad(10).name = 'orange';
grad(10).default = orange;
grad(10).fine = orange_fine;

grad(11).name = 'skin';
grad(11).default = skin;
grad(11).fine = skin_fine;

grad(12).name = 'chalk';
grad(12).default = chalk;
grad(12).fine = [];

function plotSingleGradient(col)
figure;
set(gcf,'units', 'normalized', 'position', [0.207 0.642 0.567 0.15], 'Color', 'White');
N = numel(col);
for k = 1:N
    x0 = k;
    y0 = 0;
    x1 = x0+1;
    y1 = 1;
    rectangle('Position',[x0 y0 x1 y1],'FaceColor',hex2rgb(col{k}),'EdgeColor','none');
    hold on;
end
xlim([1 x1]);
h = gca;
h.XAxis.Visible = 'off';
h.YAxis.Visible = 'off';