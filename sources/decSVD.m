1;

gDimension = 0;

A=0;

op_choix = 0;
function func_decompositionSVD(f)
  annexes;
  librairie;
  
  
  pan = panelOfOperation(f);
  
  t = title(f,"Décompositon SVD");
  
  def = definition(f,"Le decomposition en valeur singulier est un décomposition en produit de 03 matrices de la matrice  \nA = S*V*D. C'est un outil important de factorisation des matrices rectangulaires réelles ou complexes");
  
  % entrer des dimensions
  
  idim = xInput(f,"dimension",fWidth*.4,fHeight-300,input_w,input_h);
  global A;

  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 20 fWidth*.1 input_h],"callback",{@op_decSVD,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.6 fHeight-300 input_w input_h],"callback",{@onValide_decSVD,idim,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

    panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  
endfunction


function onValide_decSVD(object_event,event,dim,f,btn)
  
  librairie;
  annexes;

     panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
 
  
  getdim = get(dim,'string');
  
  global gDimension;
  gDimension = getdim;
  
  labelA = ["A (" getdim "*" getdim ")"];
  
  
  getdim = str2num(getdim);

  if (getdim>0 && getdim<5)

     set(btn,'visible','on');
  
  global A;
  
  mx = ones(getdim,getdim);
  mx = mx.-1;
  A = xMatrix_input(f,fWidth*.23,150,25,20,mx);

  labelA = xLabel(f,labelA,fWidth*.25,100,fWidth*.08,20);  
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);

  else
    msgbox("La taille de la matrice doit être compris entre 1 jusqu'a 4!","Taille Non Valide","warn");
  endif
  
 endfunction
 
 function op_decSVD(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global gDimension;
   
   a_value = matrix_str2num(A);

   ok = verifyMatrix(a_value);

   if (ok)
   
   % OPERATION
   
   S = 0;
    V = 0;
     D = 0;
   
   [S,V,D] = svd(a_value);
   
   ## matrix S
   
   labelS = xMatrix_label(f,fWidth*.45,150,20,18,S);
   
   labelS_dim = ["S (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelS_dim = xLabel(f,labelS_dim,fWidth*.47,100,fWidth*.08,20);    
   label_SCBB(labelS_dim,10,xBlack,xPanel_color,1);
   
   # matrix V
   
   labelV = xMatrix_label(f,fWidth*.63,150,20,18,V);
   
   labelV_dim = ["V (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelV_dim = xLabel(f,labelV_dim,fWidth*.65,100,fWidth*.08,20);    
   label_SCBB(labelV_dim,10,xBlack,xPanel_color,1);
   
   # matrix D
   
   labelD = xMatrix_label(f,fWidth*.81,150,20,18,D);
   
   labelD_dim = ["D (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelD_dim = xLabel(f,labelD_dim,fWidth*.83,100,fWidth*.08,20);    
   label_SCBB(labelD_dim,10,xBlack,xPanel_color,1);
   
   else erreur(); endif;
   
  endfunction
