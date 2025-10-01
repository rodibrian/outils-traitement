1;

gdimension=0;

A=0;

secondTerme= 0;
solution = 0;

function func_systemeLineaire(f)
  annexes;
  librairie;
 
  
  pan = panelOfOperation(f);
  
  t = title(f,"Résolution d'un système linéaire (matriciellement)");
  
  def = definition(f,"La résolution d'un système réel matriciellement permet de trouver rapidement la solution d'une\n équation N variables à N inconnus en passant par calcul de determinant.");
  % entrer des dimensions
  
  iDimension = xInput(f,"nombre inconnus",fWidth*.45,fHeight-300,input_w*2,input_h);
  global A;
  global B;
  global C;
  
  btnTraiter = uicontrol(f,"style","pushbutton","string",'Proceder',"position",[fWidth*.87 15 fWidth*.1 input_h],"callback",{@op_systemeLineaire,f});
  btnDone = uicontrol(f,"style","pushbutton","string","Valider","position",[fWidth*0.65 fHeight-300 input_w input_h],"callback",{@onValide_systemeLineaire,iDimension,f,btnTraiter});
  
  set(btnTraiter,'visible','off'); 
  label_SCBB(btnTraiter,12,xWhite,xInfo,1);
 # btnDone = xButton(f,'Valider',620,fHeight-275,input_w,input_h);

 panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
 
  
endfunction


function onValide_systemeLineaire(object_event,event,idimension,f,btn)
  
  
  librairie;
  annexes;

  panTMP = xPanel(f,'Opération Matriciels',.21,.1,.78,.48);
  
  getdimension = get(idimension,'string');
  
  global gdimension;
  gdimension = getdimension;
  
  labelA = ["A (" getdimension "*" getdimension ")"];
  labelS = ["Solution (" getdimension "*1)"]; 
  
  getdimension = str2num(getdimension);

  if (getdimension>0 && getdimension<7)

  set(btn,'visible','on');
  
  global A;
  global secondTerme;
  
  mx = ones(getdimension,getdimension);
  mx = mx.-1;
  
  [A,secondTerme] = xMatrix_input_sys(f,320,120,25,20,mx);

  else error_size(); endif
        
 endfunction
 
 function op_systemeLineaire(object_event,event,f)
   librairie;
   annexes;
   
   global A;
   global secondTerme;
   
   a_value = matrix_str2num(A);
     
   
   sol_value = matrix_str2num(secondTerme);

   okA = verifyMatrix(a_value);
   okSol = verifyMatrix(sol_value);

   if (okA && okSol)
   
    
   ##secondTerme_value = matrix_str2num(secondTerme);
   
   determiant = det(a_value);
   
   if (determiant == 0)
    msgbox('Y a pas de soution, determinant = 0.00!','Pas de solution','warn');
   else
     solution_value = inv(a_value)*transpose(sol_value);
     
    label_sol = xLabel(f,"Les solutions de l'equations sont : ",fWidth * .265,100,fWidth*.5,fHeight*.05);
    set(label_sol,"horizontalalignment","left");
    
    str = "";
    for i=1:size(sol_value)(2)
      str = [str 'X' num2str(i) ' = ' num2str(solution_value(i)) ', '];
    endfor
    
    label_solAll = xLabel(f,str,fWidth * .265,75,fWidth*.6,fHeight*.05);
    set(label_solAll,"horizontalalignment","left");
    
    label_SCBB(label_sol,15,xDark,xPanel_color,0);
    label_SCBB(label_solAll,13,xDark,xPanel_color,1);
  
   endif

  else erreur(); endif;   
   
   endfunction