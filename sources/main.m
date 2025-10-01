
#include header file function

librairie;
annexes;
matrices;
signals;

% my Window
f = xWindow("Outils de traitement - Accueil", posX,posY - 50,fWidth,fHeight);


% title

title = xLabel(f,"OUTILS DE TRAITEMENT OCTAVE",0,fHeight-80,fWidth,80);
label_SCBB(title,30,xDark,[250 250 250],1);

monAxe = axes();
posAxe  = [0 0 1 1];
set(monAxe,'position',posAxe);

bg = imread('bg.jpeg');

imshow(bg);

% panel
 ## no panel
% all btn

btn_w = percent(40,f);
btn_h = 50;

btn_posLeft = 325;

btnMatrix = xButton(f,"TRAITEMENTS MATRICIELLES",btn_posLeft,380,btn_w,btn_h);
btnSignal = xButton(f,"TRAITEMENTS DES SIGNAUX",btn_posLeft,320,btn_w,btn_h);
btnMan = xButton(f,"MANUEL D'AIDES",btn_posLeft,260,btn_w,btn_h);

label_SCBB(btnMatrix,15,xDark,xPanel_color.-20,1);
label_SCBB(btnSignal,15,xDark,xPanel_color.-20,1);
label_SCBB(btnMan,15,xDark,xPanel_color.-20,1);


% panel tmp

panABoutQuit = xLabel(f,'',0,0,fWidth,80);
label_SCBB(panABoutQuit,10,xWhite,xWhite,0);


% about, quit

btn_w1 = 120;
btn_h1 = 30;

btn_posTop = 10;

btnAbout = xButton(f,"A PROPOS",10,btn_posTop,btn_w1,btn_h1);
btnQuit = xButton(f,"QUITTER",fWidth - btn_w1 -10,btn_posTop,btn_w1,btn_h1);

label_SCBB(btnAbout,10,xDark,xPanel_color.-20,1);
label_SCBB(btnQuit,10,xDark,xPanel_color.-20,1);

% event
% all btn

set(btnMatrix,'callback',{@cMatrix,f});
set(btnSignal,'callback',{@cSignals,f});
set(btnMan,'callback',{@cMan,f});

% about, quit

linkTo(btnAbout,'a_propos');

set(btnQuit,'callback',{@custom_quit,f});
set(f,'closerequestfcn',{@custom_quit,f});


function custom_quit(h,e,window)
  set(window,'visible','off');
  delete(allchild(window));
  delete(window);
endfunction

function cMatrix(h,e,f)
	delete(f);
	traitement_matricielles;
endfunction
function cSignals(h,e,f)
	delete(f);
	traitement_signals;
endfunction
function cMan(h,e,f)
	delete(f);
	manuel_d_utilisation;
endfunction