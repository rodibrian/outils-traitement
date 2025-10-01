1;

gdimension=0;

A=0;
invA =0;

listChoice = 0;

function func_traceMatrix(f)
  annexes;
  librairie;
 
  
  pan = panelOfOperation(f);
  
  t = title(f,"Trace/Determinant/Rang d'une Matrice");
  
  def = definition(f,"-La trace d'une matrice n'est que la somme ses éléments diagonaux\n-Le determinant d'une matrice est\
  un outil nécéssaire pour vérifié son inversibilité,ses rangs et ...\n-Le rang d'une matrice est la plus grande dimension\
  tranche a la matrice ayant un déterminant!=0");
  % entrer des dimensions
  
  iDimension = xInput(f,"dimension",fWidth*.45,fHeight-280,input_w*2,input_h);
  global A;
  global B;
  global C;
  
  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 15 fWidth*.1 input_h],"callback",{@op_traceMatrix,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.65 fHeight-280 input_w input_h],"callback",{@onValide_traceMatrix,iDimension,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  
endfunction


function onValide_traceMatrix(object_event,event,idimension,f,btn)
  
  
  librairie;
  annexes;

   panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  getdimension = get(idimension,'string');
  
  global gdimension;
  gdimension = getdimension;
  
  labelA = ["A (" getdimension "*" getdimension ")"];
  
  getdimension = str2num(getdimension);

  if (getdimension>0 && getdimension<7)
  
  global A;
  global invA;
  

  set(btn,'visible','on');

  mx = ones(getdimension,getdimension);
  mx = mx.-1;
  A = xMatrix_input(f,fWidth*.29,120,40,30,mx);
      
  labelA = xLabel(f,labelA,fWidth*.33,80,fWidth*.08,15);
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);
  
  
  
  % Choisir le traitement à faire
  
  
  labelChoice = xLabel(f,"Traitement à faire : ",fWidth*.6,fHeight*.42,fWidth*.4,fHeight*.05);
  label_SCBB(labelChoice,18,xBlack,xPanel_color,0);
  
  posX_list=fWidth*.66;
  w_list=fWidth*.3;
  h_list = 25;
  
  
  global listChoice;
  
  listChoice(1) = xRadio(f,'Calcul de la trace de la matrice',posX_list,fHeight*.35,w_list,h_list);
  listChoice(2) = xRadio(f,'Calcul du determinant de la matrice',posX_list,fHeight*.35-h_list-3,w_list,h_list);
  listChoice(3) = xRadio(f,'Savoir le Rang de la matrice',posX_list,fHeight*.35-h_list-h_list-6,w_list,h_list);

  set(listChoice(1),'value',1);
  set(listChoice(2),'value',1);
  set(listChoice(3),'value',1);
  
  choice_list(listChoice);

  else error_size(); endif
  
 endfunction
 
 function op_traceMatrix(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global gdimension;
   global listChoice;
   
   
  posX_ans=fWidth*.665;
  w_ans = fWidth*.33;
  h_ans = 25;
  
  mat = matrix_str2num(A);

  ok = verifyMatrix(mat);

  if (ok)
  
  traceA = sum(diag(mat));
  detA = det(mat);
  rangA = rank(mat);
  
  traceA = ['- La Trace de la matrice = ' num2str(traceA)];
  detA = ['- Le Determinant de la matrice = ' num2str(detA)];
  if (rangA == 0)
    rangA = ["-La Matrice nulle n'a pas de rang"];
    #msgbox("On peut pas traiter le rang d'une matrice definie NULLE.");
    else
    rangA = ['- Le Rang de la matrice = ' num2str(rangA)];
  endif
  
  answer = 0;
   
   if (get(listChoice(1),'value') == 1)
    answer(1) = xLabel(f,traceA,posX_ans,fHeight*.2,w_ans,h_ans);  
   endif
   if (get(listChoice(2),'value') == 1)  
    answer(2) = xLabel(f,detA,posX_ans,fHeight*.2-h_ans-3,w_ans,h_ans);  
   endif
   if (get(listChoice(3),'value') == 1)
    answer(3) = xLabel(f,rangA,posX_ans,fHeight*.2-h_ans-h_ans-6,w_ans,h_ans);
  endif
  
  answer_label(answer);

  else erreur(); endif
   
   endfunction

 function answer_label(answer)
      librairie;
      annexes;
      for i=1:size(answer)(2)
        label_SCBB(answer(i),15,xWarning,xPanel_color,0);
        set(answer(i),'horizontalalignment','left');
      endfor
 endfunction
 
 function choice_list(cList)
      librairie;
      annexes;
      for i=1:size(cList)(2)
        label_SCBB(cList(i),13,xInfo,xPanel_color,1);
      endfor
 endfunction