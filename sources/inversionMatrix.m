1;

gdimension=0;

A=0;
invA =0;

function func_inversionMatrix(f)
  annexes;
  librairie;
  
  
  pan = panelOfOperation(f);
  
  t = title(f,"Inversion d'une matrice");
  
  def = definition(f,"L'inversion d'une matrice A est la matrice formé A^-1 de la meme dimension que et qui verifie\
  l'égalité A*A^-1 = I\navec I la matricé Identité de meme dimension que A. Cette operation se fait ssi Determinant de A!=0.");
  
  % entrer des dimensions
  
  iDimension = xInput(f,"dimension",fWidth*.45,fHeight-300,input_w*2,input_h);
  global A;
  global B;
  global C;
  
  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 15 fWidth*.1 input_h],"callback",{@op_inversionMatrix,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.65 fHeight-300 input_w input_h],"callback",{@onValide_inversion,iDimension,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);
  
     panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
endfunction


function onValide_inversion(object_event,event,idimension,f,btn)
  
   panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);

  
  librairie;
  annexes;
  
  getdimension = get(idimension,'string');
  
  global gdimension;
  gdimension = getdimension;
  
  labelA = ["A (" getdimension "*" getdimension ")"];
  
  getdimension = str2num(getdimension);

  if (getdimension>0 && getdimension<7)

  set(btn,'visible','on');
  
  global A;
  global invA;
  
  mx = ones(getdimension,getdimension);
  mx = mx.-1;
  A = xMatrix_input(f,fWidth*.3,130,40,30,mx);
      
  labelA = xLabel(f,labelA,fWidth*.33,80,fWidth*.08,15);
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);

  else error_size(); endif
  
 endfunction
 
 function op_inversionMatrix(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global invA;
   global gdimension;
   
   a_value = matrix_str2num(A);

   ok = verifyMatrix(a_value);

   if (ok)
   
   DELTA = det(a_value);
   
   labelDelta = 0;
   lDelta = num2str(DELTA);
   
   if (DELTA == 0)
    
    labelDelta = ["Determinant de A vaut nulle, donc la matrice A n'est pas inversible"];
    
    labelNotExist = xLabel(f,"",fWidth*.6,80,fWidth*.4,250);
    label_SCBB(labelNotExist,20,xDanger,xPanel_color,1);
     labelNotExist = xLabel(f,"A^-1 n'existe pas!",fWidth*.7,80,fWidth*.3,60);
    label_SCBB(labelNotExist,20,xDanger,xPanel_color,1);
   
   
   else
     % OPERATION
     
     
      labelDelta = ["Determinant de A vaut " lDelta ", donc la matrice A est inversible"];
      
      mInv = inv(a_value);

      
      lDimension = num2str(gdimension);
      
      
      
      labelNotExist = xLabel(f,"",fWidth*.7,80,fWidth*.3,60);
      label_SCBB(labelNotExist,20,xDanger,xPanel_color,1);

      invA = xMatrix_label(f,fWidth*.7,130,40,30,mInv);
      labelInvA = ["A^-1 (" lDimension "*" lDimension ")"];
      labelInvA = xLabel(f,labelInvA,fWidth*.73,80,fWidth*.08,15);
      label_SCBB(labelInvA,10,xBlack,xPanel_color,1);
      
   endif
    
      labelDelta = xLabel(f,labelDelta,fWidth*.2,fHeight-370,fWidth*.8,50);
      label_SCBB(labelDelta,15,xInfo,xPanel_color,1);   
      set(labelDelta,"horizontalalignment","center");
      set(labelDelta,"verticalalignment","middle");
    

    else erreur(); endif
  endfunction
