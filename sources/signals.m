1;

function traitement_signals()
  
  librairie;
  annexes;

  % my Window
  f = xWindow("Traitement Signals", posX+50,posY-50,fWidth,fHeight);
  
  
  % menu bar
  gBtn = xGroupButton(f,0,0,.2,1);
  
  % title
  
  title_menu = xLabel(f,"Menu Signals",1,fHeight-75,fWidth*.19,50);
  title_window = xLabel(f,"Traitement signals",fWidth*.20,fHeight-75,fWidth*.8,75);
  

  label_SCBB(title_menu,12,[0 0 0],[240 240 240],1);
  label_SCBB(title_window,25,[217 83 79],xPanel_color,1);
  
% Backkground of panel

  bgSignal = imread('bg-signal.jpeg');
  tmp = axes();
  set(tmp,'position',posBg);
  imshow(bgSignal);
  
  % btn

  
  btn_w = fWidth*0.19;
  btn_h = 30;
  
  posY = fHeight + 10;
    
  btnFunc = xButton_custom(gBtn,"Tracer fonctions",3,posY-160,btn_w,btn_h);
  btnTF = xButton_custom(gBtn,"Transformer de Fourrier",3,posY-195,btn_w,btn_h);
  btnITF = xButton_custom(gBtn,"Inverse Transformer de Fourrier",3,posY-230,btn_w,btn_h);
  btnID = xButton_custom(gBtn,"Distribution de Dirac",3,posY-265,btn_w,btn_h);
  btnEchelon = xButton_custom(gBtn,"Echelon d'une fonction",3,posY-300,btn_w,btn_h);
  btnSignes = xButton_custom(gBtn,"Fonction Signes (sgn)",3,posY-335,btn_w,btn_h);
  
  btnQuit = xButton_custom(gBtn,"Sortir",5+btn_w/2,15,btn_w/2 -1,btn_h);
  
  
  btnAbout = xButton_custom(gBtn,"A propos",3,15,btn_w/2 -1,btn_h);
  
  linkTo(btnAbout,"a_propos");
  
  set(btnQuit,'callback',{@signals_custom_quit,f});
  set(f,'closerequestfcn',{@signals_custom_quit,f});

  #callback
  
  set(btnFunc,'callback',{@call_drawFunction,btnFunc,f}); 
  set(btnTF,'callback',{@call_TF,btnTF,f});
  set(btnITF,'callback',{@call_ITF,btnITF,f});
  set(btnID,'callback',{@call_ID,btnID,f});
  set(btnEchelon,'callback',{@call_echelon,btnEchelon,f});
  set(btnSignes,'callback',{@call_signes,btnSignes,f});
  
endfunction

function btn = xButton_custom(window,name,posX,posY,w,h)
 annexes;
 btn = uicontrol(window,'Style','pushbutton','string',name,'position',[posX posY w h]);
 btn = label_SCBB(btn,8,xWhite,[217 83 79],1);
endfunction

### CALLBACK CALL FUNCTION

function call_drawFunction(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 tracer_fonctions;
 func_drawFunction(f);
endfunction

function call_TF(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 transformer_fourrier;
 func_TF(f);
endfunction

function call_ITF(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 inverse_transformer_fourrier;
 func_ITF(f);
endfunction

function call_ID(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 impulsion_dirac;
 func_ID(f);
endfunction

function call_echelon(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 echelon;
 func_echelon(f);
endfunction

function call_signes(object_handle,event,b,f)
 annexes;
 label_SCBB(b,8,xDanger,xWhite,1);
 signes;
 func_signes(f);
endfunction

function signals_custom_quit(h,e,window)
  set(window,'visible','off');
  delete(allchild(window));
  delete(window);
endfunction
