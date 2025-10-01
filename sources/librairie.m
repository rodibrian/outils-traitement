1;
#valeur constante


posBg = [0 0 1 1];

# size & pos of window

fWidth = 1200;
fHeight = 700;
posX = 100;
posY = 80;

# size & pos of title window

w_title = 300;
h_title = 30;
posX_title = 440;
posY_title = fHeight - 100;

# size & pos of definition panel

w_def = .78;
h_def = .15;
posX_def = .21;
posY_def = .70;

input_w = fWidth*0.09;
input_h = 40;

## CREATE WIDGET

function win = xWindow(title,posX ,posY, w, h)
  tmp = get(0, 'screensize');

  pX = tmp(3) - w;
  posLeft = pX/2;

  pY = tmp(4) - h;
  posBottom = pY/2;

  win= figure('name',title,'position',[posLeft posBottom w h]);
  set(win,"MenuBar",'none');
  set(win,"ToolBar",'none');
  set(win,'Resize','off');
  
  
  menu = uimenu(win,"label","Menu principal","accelerator","m");
  acceuil = m = uimenu(menu,"label","Acceuil du projet","accelerator","h","callback",{@cMain,win});
  t_matrice = uimenu(menu,"label","Traitements matricielles","accelerator","m","callback",{@cMatrix,win});
  graph_signal = uimenu(menu,"label","Traitements des signaux","accelerator","g","callback",{@cSignals,win});
  plus = uimenu(win,"label","Plus d'options","accelerator","p");
  manuel = m = uimenu(plus,"label","manuel d'aide","accelerator","u","callback",{@cMan,win});
  a_propos = uimenu(plus,"label","A propos de l'application","accelerator","a","callback","a_propos");
  quitter = uimenu(plus,"label","Sortir de l'application","accelerator","s","callback",{@custom_quit,win});
  
  #set(win,'closeFn','test');
  
endfunction

function custom_quit(h,e,window)
  set(window,'visible','off');
  delete(allchild(window));
  delete(window);
endfunction

function test()
endfunction

function call_mat(object_event,event,win)
  matrices;

endfunction

function call_manuel(object_event,event)
  manuel_d_utilisation;
endfunction


function call_signal(object_event,event,fenetre)
  set(fenetre,'visible','off');
  signals;
endfunction


function sl = xSlider(window,plage,value,posX,posY,w,h)
  sl = uicontrol(window,'style','slider','value',value,'min',plage(1),'max',plage(2),'position',[posX posY w h]);
endfunction

function btn = xButton(window,name,posX,posY,w,h)
 btn = uicontrol(window,'Style','pushbutton','string',name,'position',[posX posY w h]);
endfunction

function btn = xButton_with_callback(window,name,posX,posY,w,h,call,obj1,obj2)
 btn = uicontrol(window,'Style','pushbutton','string',name,'callback',{@call,obj1,obj2},'position',[posX posY w h]);
endfunction
function input = xInput(window,value,posX,posY,w,h)
  input = uicontrol(window,'Style','edit','string',value,'position',[posX posY w h]);
endfunction
function label = xLabel(window,value,posX,posY,w,h)
  label = uicontrol(window,'Style','text','string',value,'backgroundColor',[1 1 1],'position',[posX posY w h]);
endfunction
function radio = xRadio(window,value,posX,posY,w,h)
  radio = uicontrol(window,'Style','radiobutton','string',value,'backgroundColor',[1 1 1],'position',[posX posY w h]);
endfunction

function pan = xPanel(window,title,posX,posY,w,h)
  pan = uipanel(window,'Title',title,'position',[posX posY w h]);
endfunction

function gbtn = xGroupButton(window,posX,posY,w,h)
  gbtn = uibuttongroup(window,"position",[posX posY w h]);
endfunction

function m = xMatrix_input(window,posX,posY,w,h,value)
  annexes;
  h_trait = (size(value)(1))*(25) + (size(value)(1)-1)*(5) + 20;
  
  trait_left = xLabel(window,"|",posX-10,posY-10,2,h_trait);
  trait_right = xLabel(window,"|",posX+(40+5)*size(value)(2),posY-10,2,h_trait);  
  
  label_SCBB(trait_left,5,xBlack,xBlack,1);
  label_SCBB(trait_right,8,xBlack,xBlack,1);
  
  ## les 04 tetes
  
  width_head = 15;
  
  left_bottom = xLabel(window,"_",posX-10,posY-10,width_head,2);
  label_SCBB(left_bottom,5,xBlack,xBlack,1);
  
  left_top = xLabel(window,"_",posX-10,posY+h_trait-10,width_head,2);
  label_SCBB(left_top,5,xBlack,xBlack,1);
  
  right_bottom = xLabel(window,"_",posX+(40+5)*size(value)(2)-width_head,posY-10,width_head,2);
  label_SCBB(right_bottom,5,xBlack,xBlack,1);
  
  right_top = xLabel(window,"_",posX+(40+5)*size(value)(2)-width_head+2,posY+h_trait-10,width_head,2);
  label_SCBB(right_top,5,xBlack,xBlack,1);
  
  for i=1:size(value)(1)
    for j=1:size(value)(2)
      m(size(value)(1) - i +1,j) = xInput(window,int2str(value(i,j)),posX+(40+5)*(j-1),posY+(25+5)*(i-1),40,25);
    endfor
  endfor
endfunction

function [m,sol] = xMatrix_input_sys(window,posX,posY,w,h,value)
  librairie;
  annexes;
  str = " ";
  posX = 320;
  posY = 160;
  width_variable = 50;
  taille = size(value)(2);
  for i=1:size(value)(1)
    for j=1:size(value)(2)
     if (j == taille) str = ["X" num2str(j) "     ="];
      else str = ["X" num2str(j) " + "];
     endif
      m(size(value)(1) - i +1,j) = xInput(window,int2str(value(i,j)),posX+(40+5+width_variable)*(j-1),posY+(25+5)*(i-1),40,25);
      str = xLabel(window,str,posX+width_variable-10 +(40+5+width_variable)*(j-1),posY+(25+5)*(i-1),width_variable,25);
      label_SCBB(str,10,xBlack,xPanel_color,1);
    endfor
      sol(size(value)(1) - i+1) = xInput(window,"0",posX+(40+5+width_variable)*taille+20,posY+(25+5)*(i-1),40,25);
  endfor
endfunction



function m = xMatrix_label(window,posX,posY,w,h,value)
  annexes;
  h_trait = (size(value)(1))*(25) + (size(value)(1)-1)*(5) + 20;
  
  trait_left = xLabel(window,"|",posX-10,posY-10,2,h_trait);
  trait_right = xLabel(window,"|",posX+(40+5)*size(value)(2),posY-10,2,h_trait);  
  
  label_SCBB(trait_left,5,xBlack,xBlack,1);
  label_SCBB(trait_right,8,xBlack,xBlack,1);
  
  ## les 04 tetes
  
  width_head = 15;
  
  left_bottom = xLabel(window,"_",posX-10,posY-10,width_head,2);
  label_SCBB(left_bottom,5,xBlack,xBlack,1);
  
  left_top = xLabel(window,"_",posX-10,posY+h_trait-10,width_head,2);
  label_SCBB(left_top,5,xBlack,xBlack,1);
  
  right_bottom = xLabel(window,"_",posX+(40+5)*size(value)(2)-width_head,posY-10,width_head,2);
  label_SCBB(right_bottom,5,xBlack,xBlack,1);
  
  right_top = xLabel(window,"_",posX+(40+5)*size(value)(2)-width_head+2,posY+h_trait-10,width_head,2);
  label_SCBB(right_top,5,xBlack,xBlack,1);
  
  value = flip(value,1);
  for i=1:size(value)(1)
    for j=1:size(value)(2)
      m(size(value)(1) - i + 1,j) = xLabel(window,num2str(value(i,j),3),posX+(40+2)*(j-1),posY+(25+5)*(i-1),40,25);
      label_SCBB(m(size(value)(1) - i + 1,j),8,xBlack,xPanel_color.-6,1);
    endfor
  endfor
endfunction

# STYLE

function l = label_SCBB(l,size,color,bg,weight)
    set(l,'fontsize',size);
    set(l,'foregroundcolor',rgb2Octave(color));
    set(l,'backgroundcolor',rgb2Octave(bg));
    if (weight == 1)
      set(l,'fontweight','bold');
      else set(l,'fontweight','normal');
    endif
endfunction

# other

function obj = setVisible(obj,bool)
  if (bool == 1)
    set(obj,'visible','on');
  elseif (bool == 0)
    set(obj,'visible','off');
    endif
endfunction

function oct = rgb2Octave(color)
  oct = color./ 255;
endfunction


function taux = percent(x,src)
  pos = get(src,'position');
  taux = x * pos(3) / 100; % [x y WIDTH height]
endfunction
function t = title(f,titre)
  librairie;
  annexes;
  t = xLabel(f,titre,fWidth*.2,posY_title,fWidth*.8,h_title);  
  t = label_SCBB(t,15,xInfo,xPanel_color,1);
endfunction


function d = definition(f,def)
  librairie;
  annexes;
  
  d = xPanel(f,"Définition & Information",posX_def,posY_def,w_def,h_def);
  
  d_def = xLabel(d,def,10,1,800,100);
  label_SCBB(d_def,12,xWarning,xPanel_color,1);
  
  set(d_def,"horizontalalignment","left");
  set(d_def,"backgroundcolor",[.95 .95 .95]);
endfunction


function res = matrix_str2num(matrix)
  
  for i=1:size(matrix)(1)
    for j=1:size(matrix)(2)
      tmp = get(matrix(i,j),'string');
      res(i,j) = str2double(tmp);
    endfor
  endfor
  
  
endfunction
function p = panelOfOperation(f)
  librairie;
   p = xPanel(f,'',.2,0,.8,.9); 
endfunction
# CALLBACk

function call(object_handle,event,obj1,obj2)
  for i=1:size(obj1)(1)
    for j=1:size(obj1)(2)
      str = get(obj1(i,j),"string");
      set(obj2(i,j),"string",str);
      
      x = str2double(str);
      
     
    endfor
  endfor
endfunction


function linkTo(obj,func)
  set(obj,"callback",func);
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
function cMain(h,e,f)
  delete(f);
  main;
endfunction


function ok = verifyMatrix(m)
  ok = 1;
  for i=1:size(m)(1)
    for j=1:size(m)(2)
        if(isnan(m(i,j)) == 1) ok = 0; endif
    endfor
  endfor
endfunction

function erreur()
msgbox('Verifier les valeurs que vous avez entrées dans la matrice','Valeur Non Valide','error');
endfunction

function error_size()
   msgbox("La taille de la matrice doit être compris entre 1 jusqu'a 6!","Taille Non Valide","warn");
endfunction


function str = ffunction(str)

  str = strrep(str,'.*','*');
  str = strrep(str,'./','/');
  str = strrep(str,'.^','^');

  str = strrep(str,'*','.*');
  str = strrep(str,'/','./');
  str = strrep(str,'^','.^');

endfunction