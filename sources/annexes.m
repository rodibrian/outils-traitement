1;


function a_propos()
  str = " Application - Outils de traitement octave\n________________________________\n\n\
  Une application dévéloppé sous octave, \n a l'issue de l'evaluation de la matiere\n\n\
   > Dévéloppeur : Monôme 4\n   > Version : 1.0";
  msgbox(str,"A propos de l'applicatioin",'help');
endfunction


function sortir()
##  librairie;
##  matrices;
##  set(f,'visible','off');
  quit();
endfunction

## COLOR

xWhite = [255 255 255];
xBlack = [0 0 0];
xGray = [128 128 128];
xInfo = [92 192 22];
xPrimary = [2 117 216];

xDanger = [255 83 84];

xWarning = [255 166 0];
xDark = [41 43 44];

xPanel_color = [240 240 240];