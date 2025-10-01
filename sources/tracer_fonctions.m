1;

min = 0;
max = 0;

listColor = 0;
listSign = 0;

rCheck = 0;

function func_drawFunction(f)
  global rCheck;
  annexes;
  librairie;
  lib_signals;
  
  pan = panelOfOperation(f);
  
  t = title(f,"Tracer Fonctions");
  
  def = definition(f,"La courbe représentative d'une fonction f est l'ensemble des points de coordonnées (x ; f(x))\n où x est un élément de l'ensemble de définition de la fonction f . ");
  
  panFunc = xPanel(f,'Les Fonctions',pfX,pfY,pfW,pfH);
  
  panCourbe = xPanel(f,'Courbes des fonctions',pcX,pcY,pcW,pcH);
  
  
    axe = axes(panCourbe);
    set(axe,'mousewheelzoom',.1);
  % operation
  
  labelX = xLabel(panFunc,'Considérons notre variable x',10,fHeight*pfH-60,fWidth*pfW-20,20);
  labelF = xLabel(panFunc,'Entrer votre fonction : ',10,fHeight*pfH-80,fWidth*pfW-20,20);
  
  label_SCBB(labelX,10,xBlack,xPanel_color,1);
  label_SCBB(labelF,10,xBlack,xPanel_color,1);
  
  inputFunction = xInput(panFunc,'f(x)',10,fHeight*pfH-120,fWidth*pfW-20,30);
  btnFunction = xButton(panFunc,'Tracer',10,fHeight*pfH-155,fWidth*pfW-20,30);
    
  
  rCheck = xRadio(panFunc,'Tracer sur une nouvelle figure',5,fHeight*pfH-400,fWidth*pfW-10,20);
  label_SCBB(rCheck,8,xDark,xPanel_color,1);
  
  
  labelMin = xLabel(panFunc,'min.',10,fHeight*pfH-210,30,20);
  iMin = xInput(panFunc,'-10.00',50,fHeight*pfH-210,50,25);
  
  labelMax = xLabel(panFunc,'et   MAX.',110,fHeight*pfH-210,70,20);
  iMax = xInput(panFunc,'10.00',180,fHeight*pfH-210,50,25);
  
  global listColor;
  global listSign;
  
  labelColor = xLabel(panFunc,'Couleur de la courbe',10,fHeight*pfH-250,200,20);
  listColor = uicontrol(panFunc,'style','popupmenu','string',{'Bleu (Par defaut)','Jaune','Rouge','Vert'},'position',[10 fHeight*pfH-280 200 25]);
  
  labelSign = xLabel(panFunc,'Signe de representation',10,fHeight*pfH-310,200,20);
  listSign = uicontrol(panFunc,'style','popupmenu','string',{'tirer (-) (Par defaut)','etoile (*)','point (.)','lettre (x)'},'position',[10 fHeight*pfH-340 200 25]);
  
  
  label_SCBB(btnFunction,12,xWhite,xInfo,1);
  label_SCBB(labelMin,10,xDark,xPanel_color,1);
  label_SCBB(labelMax,10,xDark,xPanel_color,1);
  
  label_SCBB(labelColor,10,xDark,xPanel_color,1);
  label_SCBB(labelSign,10,xDark,xPanel_color,1);
  
  
  set(btnFunction,'callback',{@op_draw,inputFunction,panCourbe,axe,iMin,iMax});
  
endfunction
function op_draw(object_event,event,inputF,pC,ax,m,M)
  
  y = get(inputF,'string');

  y = ffunction(y);
 
  min = get(m,'string');
  Max = get(M,'string');
  
  
  min = str2num(min);
  Max = str2num(Max);
  
  if (min >= Max)
    msgbox('Les borne min. et max. ne se correspond pas! Mettez des valeurs cohérents.','Borne min. & Max.','error');
  else

  x = linspace(min,Max,200);
##  x = [min:.1:Max];
  
  try
    
   global listColor;
   global listSign;
   global rCheck;
   
   val_check = get(rCheck,'value');
   
   if (val_check == 0)
     set(ax,'nextplot','add');
   elseif (val_check == 1)
     set(ax,'nextplot','replace');
   endif
   
   valColor= 0;
   valSign = 0;
   
   _listColor = get(listColor,'value');
   _listSign = get(listSign,'value');
   
   if (_listColor == 1)
     valColor = 'b';
   elseif (_listColor == 2)
     valColor = 'y';
    elseif (_listColor == 3)
     valColor = 'r';
    elseif (_listColor == 4)
     valColor = 'g';
   endif
   
   
   if (_listSign == 1)
     valSign = '-';
   elseif (_listSign == 2)
     valSign = '*';
    elseif (_listSign == 3)
     valSign = '.';
    elseif (_listSign == 4)
     valSign = 'x';
   endif
   
   
   parameter = [num2str(valSign) num2str(valColor)];
      
    f = eval(y); 
    
    plot(f,parameter);
        
    xlabel("abscisses [x]");
    ylabel("ordonées [y = f(x)]");
    
    
  catch (exception)
    msgbox("Le courbe ne peut etre tracer car la fonction entrer n'est pas valide",'Erreur de valeur','warn');
  end_try_catch
  
  endif
  
  
endfunction
