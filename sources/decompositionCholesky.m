1;

gDimension = 0;

A=0;
L=0;

op_choix = 0;
function func_decompositionCholesky(f)
  annexes;
  librairie;
  
  
  pan = panelOfOperation(f);
  
  t = title(f,"Factorisation de Cholesky");
  
  def = definition(f,"La factorisation de Cholesky consiste à une matrices symétrique définie positive A, à determiner une\n\
  matrice triangulaire inférieure L tel que A = L*transposé(L)");
  
  % entrer des dimensions
  
  idim = xInput(f,"dimension",fWidth*.4,fHeight-300,input_w,input_h);
  global A;

  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 20 fWidth*.1 input_h],"callback",{@op_decompositionCholesky,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.6 fHeight-300 input_w input_h],"callback",{@onValide_decompositionCholesky,idim,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

    panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  
endfunction


function onValide_decompositionCholesky(object_event,event,dim,f,btn)
  
  librairie;
  annexes;

     panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  set(btn,'visible','on');
  
  
  getdim = get(dim,'string');
  
  global gDimension;
  gDimension = getdim;
  
  labelA = ["A (" getdim "*" getdim ")"];
  
  
  getdim = str2num(getdim);
  
  global A;
  
  mx = ones(getdim,getdim);
  mx = mx.-1;
  A = xMatrix_input(f,fWidth*.23,150,25,20,mx);

  labelA = xLabel(f,labelA,fWidth*.25,100,fWidth*.08,20);  
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);
  
 endfunction
 
 function op_decompositionCholesky(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global L;
   global gDimension;
   
   a_value = matrix_str2num(A);

   ok = verifyMatrix(a_value)

   
   
   % OPERATION
   
   try
   
   if (ok)
   
   sym = 1;
   
   L = chol(a_value);
   
   labelL = xMatrix_label(f,fWidth*.51,150,25,20,transpose(L));
   
   labelL_dim = ["L (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelL_dim = xLabel(f,labelL_dim,fWidth*.53,100,fWidth*.08,20);    
   label_SCBB(labelL_dim,10,xBlack,xPanel_color,1);
   
   ## TRANSPOSER DE  L
   ## TRANSPOSER DE  L
   
   
   labelL = xMatrix_label(f,fWidth*.75,150,25,20,L);
   labelL_dim = ["tL (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelL_dim = xLabel(f,labelL_dim,fWidth*.77,100,fWidth*.08,20);  
   label_SCBB(labelL_dim,10,xBlack,xPanel_color,1);

    else erreur() endif     
   
  
   catch (exception)
   
      msgbox("Le factorisation de Cholesky n'est pas autorisee, car la matrice n'est pas symetrique \n\
      ou la matrice n'est pas définitmatrice positives","Erreur de factorisation","warn");
        
   end_try_catch
  
  
  endfunction
