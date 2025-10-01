f = figure();

input = uicontrol(f,'style','edit','position',[0 50 100, 30]);

btn = uicontrol(f,'style','pushbutton','string','Getter','position',[0 0 100 30],'callback',{@click,input});

function click(object_event,event,input)
  str = get(input,'string');
  
  nbre = str2double(str);
  
  nbre = nbre * 9.47;

  str = num2str(nbre);
  
  set(input,'string',str);
endfunction
