1;

min = 0;
max = 0;


function func_TF(f)
   annexes;
  librairie;
  lib_signals;
  
  pan = panelOfOperation(f);
  
  t = title(f,"Transformer de Fourrier");
  
  def = definition(f,"En analyse, la transformation de Fourier est une extension, pour les fonctions non périodiques,\n du développement en série de Fourier des fonctions périodiques.");
  
  panFunc = xPanel(f,'La fonction',pfX,pfY,pfW,pfH);
  
  panFourrier = xPanel(f,'Transformer Correspondant de Fourrier',pcX,pcY,pcW,pcH);
  

  axeF = axes(panFourrier);
  set(axeF,'position',[.1 .55 .89 .4]);


  axeFFT = axes(panFourrier);
  set(axeFFT,'position',[.1 .05 .89 .4]);
  
  % operation
  
  labelX = xLabel(panFunc,'Considérons notre variable x',10,fHeight*pfH-60,fWidth*pfW-20,20);
  labelF = xLabel(panFunc,'Entrer votre fonction : ',10,fHeight*pfH-80,fWidth*pfW-20,20);
  
  label_SCBB(labelX,10,xBlack,xPanel_color,1);
  label_SCBB(labelF,10,xBlack,xPanel_color,1);
  
  inputFunction = xInput(panFunc,'f(x)',10,fHeight*pfH-120,fWidth*pfW-20,30);
  btnFunction = xButton(panFunc,'Transformer',10,fHeight*pfH-155,fWidth*pfW-20,30);
  
  
  
  labelMin = xLabel(panFunc,'min.',10,fHeight*pfH-210,30,20);
  iMin = xInput(panFunc,'-10.00',50,fHeight*pfH-210,50,25);
  
  labelMax = xLabel(panFunc,'et   MAX.',110,fHeight*pfH-210,70,20);
  iMax = xInput(panFunc,'10.00',180,fHeight*pfH-210,50,25);
  
  global listColor;
  global listSign; 
  
  label_SCBB(btnFunction,12,xWhite,xWarning,1);
  label_SCBB(labelMin,10,xDark,xPanel_color,1);
  label_SCBB(labelMax,10,xDark,xPanel_color,1);
  
  
  set(btnFunction,'callback',{@op_TF,inputFunction,panFourrier,axeF,axeFFT,iMin,iMax});
  
endfunction
function op_TF(object_event,event,inputF,pC,ax,axfft,m,M)
  
  y = get(inputF,'string');
  y = ffunction(y);

  labelF = y;
  labelFFT = ['fft(' labelF ')'];

  
  set(ax,'nextplot','replace');
  set(axfft,'nextplot','replace');

  _min = get(m,'string');
  _Max = get(M,'string');
  
  
  _min = str2num(_min);
  _Max = str2num(_Max);
  
  if (_min >= _Max)
    msgbox('Les borne min. et max. ne se correspond pas! Mettez des valeurs cohérents.','Borne min. & Max.','error');
  else

  x = linspace(_min,_Max,200);
  
  try
    
    f = eval(y);
    _fft = eval('fft(f)');


    plot(f,'b-','parent',ax);
    legend(labelF);
    plot(_fft,'r-','parent',axfft);
    legend(labelFFT);

    
    
    
  catch (exception)
    msgbox("Le courbe ne peut etre tracer car la fonction entrer n'est pas valide",'Erreur de valeur','warn');
  end_try_catch
  
  endif
  
  
endfunction
