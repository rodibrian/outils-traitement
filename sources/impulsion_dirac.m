1;

extremite_A =0;
extremite_t0 =0;

min = 0;
max = 0;

listColor = 0;
listSign = 0;

rCheck = 0;

f_impulsion =0;
iImpulsion = 0;
n_fImpulsion = 0;

function func_ID(f)
  global extremite_A;
  global extremite_t0;

  global n_fImpulsion;
  n_fImpulsion = 10;

  [extremite_A,extremite_t0] = initExtremite(extremite_A,extremite_t0);

  global rCheck;
  annexes;
  librairie;
  lib_signals;
  
  pan = panelOfOperation(f);
  
  t = title(f,"Distribution de Dirac");
  
  def = definition(f,"La distribution de dirac est considérée comme une fonction qui prend une « valeur » infinie en 0,\n et la valeur zéro partout ailleurs, et dont l'intégrale sur ]-00;+00[ est égale à 1");
  
  panFunc = xPanel(f,'Les Fonctions',pfX,pfY,pfW,pfH);
  
  panCourbe = xPanel(f,'Distribution de Dirac Correspondant',pcX,pcY,pcW,pcH);
  
  
    axe = axes(panCourbe);
   
  % operation
  
  labelX = xLabel(panFunc,'Soit la fonction : A*dirac(t-to)',10,fHeight*pfH-60,fWidth*pfW-20,20);
  labelF = xLabel(panFunc,'Entrer votre fonction : ',10,fHeight*pfH-80,fWidth*pfW-20,20);
  
  label_SCBB(labelX,10,xBlack,xPanel_color,1);
  label_SCBB(labelF,10,xBlack,xPanel_color,1);
  
  inputFunction = xInput(panFunc,'dirac(t)',10,fHeight*pfH-120,fWidth*pfW-20,30);
  btnFunction = xButton(panFunc,"Tracer l'impulsion",10,fHeight*pfH-155,fWidth*pfW-20,30);  
  
  rCheck = xRadio(panFunc,'Tracer sur une nouvelle figure',10,fHeight*pfH-180,fWidth*pfW-10,20);
  label_SCBB(rCheck,8,xDark,xPanel_color,1);
  
  labelfI = xLabel(panFunc,"LISTES DES FONCTIONS : ",1,fHeight*pfH-225,fWidth*pfW-2,20);
  label_SCBB(labelfI,10,xPanel_color,xDanger,1);

  
  label_SCBB(btnFunction,12,xWhite,xInfo,1);
  
  set(btnFunction,'callback',{@op_ID,inputFunction,panCourbe,panFunc,axe});

  ## gestion des fonctions d'impulsion

  global iImpulsion;
  global f_impulsion;

  iImpulsion = 0;

  f_impulsion = init_fImpulsion(f_impulsion,panFunc);
  
 # show_f(f_impulsion);
  
endfunction
function op_ID(object_event,event,inputF,pC,pFunc,ax)
  
  y = get(inputF,'string');

  
global iImpulsion;
  global f_impulsion;


  try
    
   global rCheck;
   
   val_check = get(rCheck,'value');
   
   if (val_check == 0)
     set(ax,'nextplot','add');
   elseif (val_check == 1)
     global extremite_A;
     global extremite_t0;

     [extremite_A,extremite_t0] = initExtremite(extremite_A,extremite_t0);

     set(ax,'nextplot','replace');
   endif


  iImpulsion = iImpulsion +1;
  if (iImpulsion == 11)
    iImpulsion = 1;
  endif

  set_fImp(iImpulsion,y);
 
   
   
   [f,t,ax] = impulsion(y,999); 
    
     stem(t,f); 
     axis(ax);
          
    xlabel("abscisses [t]");
    ylabel("ordonées [y = f(t)]");
   

   
    
  catch (exception)
   msgbox("Le courbe ne peut etre tracer car la fonction entrer n'est pas valide",'Erreur de valeur','warn');
  end_try_catch
  
endfunction



function [f,plage,axe] = impulsion(fonction,borne)
  global A_max;
  global t0_max;

  test = strfind(fonction,'*');
  amplitude = 0;
  func_dirac = 0;
  del_dirac = 0;

  if (test)

  amplitude = cell2mat(strsplit(fonction, "*")(1,1));
  amplitude = strrep(amplitude,'(','');
  amplitude = strrep(amplitude,')','');
 
  amplitude = str2num(amplitude); # amplitude A;

  func_dirac = cell2mat(strsplit(fonction, "*")(1,2)(1));

  else

  amplitude = 1;
  func_dirac = fonction; 

  endif

  #test t0

  t0 = 0;

  if (strcmp(func_dirac,'dirac(t)'))
    t0=0;
  else
    del_dirac = 0;
    del_dirac = strrep(func_dirac,'dirac(t','');
    t0 = strrep(del_dirac,')','');
     t0 = str2num(t0);
  endif
 
  t0 = -t0;

  abs_t0 = abs(t0);

  tmp_min = 0;
  tmp_max = 0;
  if (amplitude<0)
   tmp_min = amplitude -1;
   tmp_max = +1;
  else 
   tmp_max = amplitude+1;
   tmp_min = -1;
  endif


  global extremite_A;
  global extremite_t0;


  extremiteX = [0 0];
  extremiteY = [0 0];

  if (extremite_t0(1) > -1-abs_t0)
    extremite_t0(1) = -1-abs_t0;
  endif
  extremiteX(1) = extremite_t0(1);

  if (extremite_t0(2) < abs_t0+1)
    extremite_t0(2) = abs_t0+1;
  endif
  extremiteX(2) = extremite_t0(2);

  if (extremite_A(1) > tmp_min)
    extremite_A(1) = tmp_min;
  endif
  extremiteY(1) = extremite_A(1);

  if (extremite_A(2) < tmp_max)
    extremite_A(2) = tmp_max;
  endif
  extremiteY(2) = extremite_A(2);

  axe = [extremiteX(1) extremiteX(2) extremiteY(1) extremiteY(2)];


  plage = -borne:borne;

  f = [zeros(1,(borne+t0)),amplitude,zeros(1,(borne-t0))];

endfunction


%% initExtremite: function description
function [eA,eT0] = initExtremite(eA,eT0)
  eA(1)  =0;
  eA(2) =0;

  eT0(1) =0;
  eT0(2) =0;

endfunction

function fImp = init_fImpulsion(fImp,panel)
    librairie;
    annexes;
    lib_signals;


    global n_fImpulsion;

    for i=1:n_fImpulsion
      fImp(n_fImpulsion - i +1) = xLabel(panel,"A * dirac( t - to)",2, 10+(i-1)*20, fWidth * pfW-4, 15);
      label_SCBB(fImp(n_fImpulsion - i +1),11,xDanger,xPanel_color.-10,1);
    endfor

    hide_f(fImp);

endfunction

function hide_f(fImp)
  for i=1:size(fImp)(2)
      set(fImp(i),'visible','off');
  endfor
endfunction

function show_f(fImp)
  for i=1:size(fImp)(2)
      set(fImp(i),'visible','on');
  endfor
endfunction

function set_fImp(iF,func)
  global f_impulsion;
  set(f_impulsion(iF),'string',func);
  set(f_impulsion(iF),'visible','on');
endfunction;