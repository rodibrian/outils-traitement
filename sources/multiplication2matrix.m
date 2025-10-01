1;

glineA = 0;
gcolA_glineB = 0;
gcolB = 0;

A=0;
B = 0;
C=0;

function func_multiplication2matrix(f)
  annexes;
  librairie;
  
  pan = panelOfOperation(f);
   
  t = title(f,"Multiplication de deux matrices");
  
  def = definition(f,"Le produit de deux matrices A et B ne peut se définir que si le nombre de colonnes de la A est\n le même que le nombre de lignes de la B, c'est-à-dire lorsque A et B sont de type compatible.");
  
  % entrer des dimensions
  
  iLineA = xInput(f,"ligne A",fWidth*.4,fHeight-275,input_w,input_h);
  iColA_iLineB = xInput(f,"colonne A (resp. ligne B)",fWidth*0.4,fHeight-275 - input_h -10,input_w*2 + 5,input_h);
  iColB = xInput(f,"colonne B",fWidth*0.4 + input_w +5,fHeight-275,input_w,input_h);
  
  global A;
  global B;
  global C;
  
  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 20 fWidth*.1 input_h],"callback",{@op_multiplication2matrix,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.6 fHeight-300 input_w input_h],"callback",{@onValide_multiplication,iLineA,iColA_iLineB,iColB,f,btnTraiter,'A * B ('});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.45);
  
  
endfunction


function op_multiplication2matrix(object_event,event,f)
   librairie;
   
   global A;
   global B;
   global C;
   global glineA;
   global gcolA_glineB;
   global gcolB;
   
   a_value = matrix_str2num(A);
   b_value = matrix_str2num(B);

   okA = verifyMatrix(a_value);
   okB = verifyMatrix(b_value);

   if (okA && okB)
   
   
   % OPERATION
  
  
    mx = a_value * b_value;
    
    C = xMatrix_label(f,fWidth*.75,150,40,25,mx);

  else
    erreur();

  endif
  
   
  endfunction


  
function onValide_multiplication(object_event,event,linA,colA_lineB,colB,f,btn,exception)
  
  
  librairie;
  annexes;

   panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.45);
  
  getlineA = get(linA,'string');
  getcolA_lineB = get(colA_lineB,'string');
  getcolB = get(colB,'string');
  
  global glineA;
  global gcolA_glineB;
  global gcolB;
  
  glineA = getlineA;
  gcolA_glineB = getcolA_lineB;
  gcolB = getcolB;
  
  labelA = ["A (" getlineA "*" getcolA_lineB ")"];
  labelB = ["B (" getcolA_lineB "*" getcolB ")"];
  labelAB = [exception getlineA "*" getcolB ")"];
  
  
  getlineA = str2num(getlineA);
  getcolA_lineB = str2num(getcolA_lineB);
  getcolB = str2num(getcolB);
  

  if (getlineA>0 && getlineA<7 && getcolB >0 && getcolB<7 && getcolA_lineB>0 && getcolA_lineB<7)

  set(btn,'visible','on');

  global A;
  global B;
  global C;
  
  mxA = ones(getlineA,getcolA_lineB);
  mxA = mxA.-1;
  
  mxB = ones(getcolA_lineB,getcolB);
  mxB = mxB.-1;
  
   A = xMatrix_input(f,fWidth*.23,150,25,20,mxA);
  B = xMatrix_input(f,fWidth*.47,150,25,20,mxB);
      
   labelA = xLabel(f,labelA,fWidth*.25,100,fWidth*.08,20);
  labelB = xLabel(f,labelB,fWidth*.49,100,fWidth*.08,20);
  labelAB = xLabel(f,labelAB,fWidth*.79,100,fWidth*.08,30);   
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);
  label_SCBB(labelAB,10,xBlack,xPanel_color,1);
  label_SCBB(labelB,10,xBlack,xPanel_color,1);

  else error_size(); endif

 endfunction
