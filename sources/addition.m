1;

gline = 0;
gcol = 0;

A=0;
B = 0;
C=0;

op_choix = 0;
function func_addition(f)
  annexes;
  librairie;
  

  
  pan = panelOfOperation(f);
  
  t = title(f,"Addition/Soustraciton de 02 matrices");
  
  def = definition(f,"La somme (resp.soustraction) de deux matrices A,B est une nouvelle matrice C dont chaque \nélément est égal à la somme (resp.différence) des deux éléments correspondants dans ces deux matrices A,B.");
  
  % entrer des dimensions
  
  iLine = xInput(f,"ligne",fWidth*.4,fHeight-280,input_w,input_h);
  iCol = xInput(f,"colonne",fWidth*0.5,fHeight-280,input_w,input_h);
  global A;
  global B;
  global C;
  
  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 20 fWidth*.1 input_h],"callback",{@op_addition,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.6 fHeight-280 input_w input_h],"callback",{@onValide,iLine,iCol,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

 panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  
endfunction


function onValide(object_event,event,lin,col,f,btn)
  
  librairie;
  annexes;


  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  set(btn,'visible','on');
  global op_choix;
  op_choix = uicontrol(f,"style","popupmenu","string",{'A + B','A - B','B - A','- A - B'},'position',[fWidth*.78 20 fWidth*.06 input_h]);
  
  labelchoix = xLabel(f,'Choisissez votre opération : ',fWidth*.56,20,fWidth*.2,input_h);
  label_SCBB(labelchoix,13,xDark,xPanel_color,1);
  
  getline = get(lin,'string');
  getcol = get(col,'string');
  
  global gline;
  global gcol;
  gline = getline;
  gcol = getcol;
  
  labelA = ["A (" getline "*" getcol ")"];
  labelB = ["B (" getline "*" getcol ")"];
  
  
  getline = str2num(getline);
  getcol = str2num(getcol);
  
  global A;
  global B;
  global C;

msg = "Assuer que la dimension de votre matrice est compris entre 0 < dim < 7!";;

  if ( getline != 0 && getcol !=0 && getline<7 && getcol<7)
  
  mx = ones(getline,getcol);
  mx = mx.-1;
  A = xMatrix_input(f,fWidth*.23,150,25,20,mx);
  B = xMatrix_input(f,fWidth*.47,150,25,20,mx);
      
  labelA = xLabel(f,labelA,fWidth*.25,100,fWidth*.08,20);
  labelB = xLabel(f,labelB,fWidth*.49,100,fWidth*.08,20);
  
  
  label_SCBB(labelA,10,xBlack,xPanel_color,1);
  label_SCBB(labelB,10,xBlack,xPanel_color,1);
else
   msgbox(msg,'Dimension Non Valide','error');
end  
 endfunction
 
 function op_addition(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global B;
   global C;
   global gline;
   global gcol;
   global op_choix;
   
   a_value = matrix_str2num(A)
   b_value = matrix_str2num(B);

   okA = verifyMatrix(a_value);
   okB = verifyMatrix(b_value);

   if (okA && okB)

   % OPERATION
   
   mx = 0;
   
   op = get(op_choix,'value');
   
   if (op == 1) ## addition de A+B
     mx = a_value + b_value;
     labelAB = ["A + B (" gline "*" gcol ")"];
   elseif (op == 2) ## soustraction de A-B
     mx = a_value - b_value;
     labelAB = ["A - B (" gline "*" gcol ")"];
   elseif (op == 3) ## soustraction de B-A
     mx = b_value - a_value;
     labelAB = ["B - A (" gline "*" gcol ")"];
     else ## soustraction de - A - B
     mx = - a_value - b_value;
     labelAB = ["- A -B (" gline "*" gcol ")"];
   endif
  
   C = xMatrix_label(f,fWidth*.75,150,40,25,mx);
   
    
    ##  labelAB = ["A + B (" gline "*" gcol ")"];  
    labelAB = xLabel(f,labelAB,fWidth*.79,100,fWidth*.08,30);   
    label_SCBB(labelAB,10,xBlack,xPanel_color,1);

  else
    msgbox('Verifier les valeurs que vous avez entrées dans la matrice','Valeur Non Valide','error');
  endif
   
  endfunction
