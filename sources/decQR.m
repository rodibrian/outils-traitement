1;

gDimension = 0;

A=0;

op_choix = 0;
function func_decQR(f)
  annexes;
  librairie;
  
  
  pan = panelOfOperation(f);
  
  t = title(f,"Décompositon de QR");
  
  def = definition(f,"Le decomposition QR est un décomposition en produit de 02 matrices de la matrice  A = Q*R, \noù Q est une matrice orthogonale, et R une matrice triangulaire supérieure.");
  
  % entrer des dimensions
  
  idim = xInput(f,"dimension",fWidth*.4,fHeight-300,input_w,input_h);
  global A;

  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 20 fWidth*.1 input_h],"callback",{@op_decQR,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.6 fHeight-300 input_w input_h],"callback",{@onValide_decQR,idim,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);


  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.45);
  
  
  
endfunction


function onValide_decQR(object_event,event,dim,f,btn)
  
  librairie;
  annexes;


  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.45); 
  
  getdim = get(dim,'string');
  
  global gDimension;
  gDimension = getdim;
  
  labelA = ["A (" getdim "*" getdim ")"];
  
 
  getdim = str2num(getdim);


  if ( getdim > 0 && getdim <7)
  
    set(btn,'visible','on');

  global A;
  
  mx = ones(getdim,getdim);
  mx = mx.-1;
 A = xMatrix_input(f,fWidth*.23,150,25,20,mx);

  labelA = xLabel(f,labelA,fWidth*.25,100,fWidth*.08,20);  
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);

else
   error_size();
end  
  
 endfunction
 
 function op_decQR(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global gDimension;
   
   a_value = matrix_str2num(A);

   ok = verifyMatrix(a_value);
   
   % OPERATION
   
   try


    if (ok)
   
   Q = 0;
   R = 0;
   
   [Q,R] = qr(a_value);
   
   
   ## matrix Q
   
  labelQ = xMatrix_label(f,fWidth*.51,150,25,20,Q);
   
   labelQ_dim = ["Q (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelQ_dim = xLabel(f,labelQ_dim,fWidth*.53,100,fWidth*.08,20);    
   label_SCBB(labelQ_dim,10,xBlack,xPanel_color,1);
   
   # matrix R
   
     labelR = xMatrix_label(f,fWidth*.75,150,40,25,R);

   labelR_dim = ["R (" num2str(gDimension) "*" num2str(gDimension) ")"];
   labelR_dim = xLabel(f,labelR_dim,fWidth*.77,100,fWidth*.08,20);    
   label_SCBB(labelR_dim,10,xBlack,xPanel_color,1);

     else erreur();
    
  endif
   
   catch (exception)
   
   msgbox("La décomposition de QR ne peut pas se faire car les conditions de la réalisations\n des opération de ne sont pas tous vérifiés");
  
   end_try_catch
   
   
   
  endfunction
