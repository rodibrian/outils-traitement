1;

iPage = 0;
nPage = 0;

function func_manuel()
  
  global iPage;
  iPage = 1;
  
  global nPage;
  nPage = 9;
  
  librairie;
  annexes;

  % my Window
  f = xWindow("Manuel d'Utilisation", posX+50,posY-50,fWidth,fHeight);
  
  
  % menu bar
  gBtn = xGroupButton(f,0,0,.2,1);
  
  % title
  
  title_menu = xLabel(f,"Menu Manuel",1,fHeight-75,fWidth*.19,50);
  title_window = xLabel(f,"Manuel d'aide du programme",fWidth*.20,fHeight-75,fWidth*.8,75);
  

  label_SCBB(title_menu,12,[0 0 0],[240 240 240],1);
  label_SCBB(title_window,25,xWarning,xPanel_color,1);
  


  % btn
  
  btn_w = fWidth*0.19;
  btn_h = 30;
  
  posY = fHeight + 10;
  
  btnAcceuil = xButton_custom(gBtn,"Aide Principal",3,posY-160,btn_w,btn_h);
  btnAvant_propos = xButton_custom(gBtn,"Avant-propos & Introduction",3,posY-195,btn_w,btn_h);
  btnPresentation = xButton_custom(gBtn,"Presentation de l'application",3,posY-230,btn_w,btn_h);
  btnAideMatrix = xButton_custom(gBtn,"Aides traitement Matrices",3,posY-265,btn_w,btn_h);
  btnAideSignals = xButton_custom(gBtn,"Aides traitements Signaux",3,posY-300,btn_w,btn_h);
  btnBiblio = xButton_custom(gBtn,"Conclusion et Bibliographie",3,posY-335,btn_w,btn_h);
  
  btnQuit = xButton_custom(gBtn,"Sortir",5+btn_w/2,15,btn_w/2 -1,btn_h);  
  btnAbout = xButton_custom(gBtn,"A propos",3,15,btn_w/2 -1,btn_h);
  
  linkTo(btnAbout,"a_propos");

  set(btnQuit,'callback',{@custom_quit,f});
  set(f,'closerequestfcn',{@custom_quit,f});


  ## emplacement des pages

  myPages = 0;

  for i=1:nPage
    label = num2str(i);
    myPages(i) = xPanel(f,"",.2,.063,.8,.852);

    label = ["Chargement ..."];

  if (i==1)
  else
   labelNum = xLabel(myPages(i),label,250,200,600,200);
   label_SCBB(labelNum,50,xPanel_color.+5,xPanel_color,1);
 endif
  endfor

 for i=0:nPage editer(myPages,i) endfor


  panel_view(myPages,1); ## par defaut

   ## indication de page

  labelPage = xLabel(f,"01/09 pages",fWidth*.53,10,fWidth*.15,30);

  label_SCBB(labelPage,20,xDark,xWhite,0);
  
  ##  btn next & previous

  btnPrev = xButton(f,"Precedent",fWidth*.21,10,100,30);
  btnNext = xButton(f,"Suivant",fWidth*.91,10,100,30);
  
  set(btnPrev,'callback',{@prev_page,f,btnPrev,btnNext,myPages,labelPage});
  set(btnNext,'callback',{@next_page,f,btnPrev,btnNext,myPages,labelPage});
  
  set(btnPrev,'visible','off'); ## default
  
  label_SCBB(btnPrev,12,xWhite,xPrimary,1);
  label_SCBB(btnNext,12,xWhite,xPrimary,1);

 
  #callback

   set(btnAcceuil,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,1});
   set(btnAvant_propos,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,2});
   set(btnPresentation,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,3});
   set(btnAideMatrix,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,4});
   set(btnAideSignals,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,7});
   set(btnBiblio,'callback',{@setPage,myPages,labelPage,btnPrev,btnNext,9});
  
endfunction

function btn = xButton_custom(window,name,posX,posY,w,h)
 annexes;
 btn = uicontrol(window,'Style','pushbutton','string',name,'position',[posX posY w h]);
 btn = label_SCBB(btn,8,xWhite,xWarning,1);
endfunction

##  page

function prev_page(object_event,event,f,btnP,btnN,pan_,lP)
  global iPage
  global nPage;
  iPage = iPage-1;

  setLabelPage(lP,iPage,nPage);

  if (iPage == 1)
    set(btnP,'visible','off');
  else
    set(btnP,'visible','on');
  endif
  if (iPage<nPage)
    set(btnN,'visible','on');
  endif

  panel_view(pan_,iPage);

endfunction


function next_page(object_event,event,f,btnP,btnN,pan_,lP)
  global iPage;
  global nPage;
  iPage = iPage+1;

  setLabelPage(lP,iPage,nPage);

  if (iPage == nPage)
    set(btnN,'visible','off');
  else
    set(btnN,'visible','on');
  endif
  if (iPage>1)
    set(btnP,'visible','on');
  endif
  
  panel_view(pan_,iPage);

endfunction


### CALLBACK CALL FUNCTION


function pan = panel_view(pan,num)
  for i=1:size(pan)(2)
    set(pan(i),'visible','off')
  endfor
  set(pan(num),'visible','on');
endfunction



function editer(p,i)
  switch i
    case 1  page01(p(1));
    case 2  page02(p(2));
    case 3  page03(p(3));
    case 4  page04(p(4));
    case 5  page05(p(5));
    case 6  page06(p(6));
    case 7  page07(p(7));
    case 8  page08(p(8));
    case 9  page09(p(9));
      otherwise;
      
  endswitch
endfunction

# content page


function page01(p)
  librairie;
  annexes;

  % Backkground of panel

  bgManuel = imread('bg-manuel.jpeg');

  tmp = axes(p);
  set(tmp,'position',[0 0 1 1]);
  imshow(bgManuel);

endfunction

function page02(p)
  librairie;
  annexes;

  delete(allchild(p));

  lAvantPropos = xLabelManuel(p,"Avant-Propos de l'application",20,550,920,30,15,xWarning,xPanel_color,1);

  lAvantPropos_content = xLabelManuel(p,"\
Ce programme est le fruit de notre projet d'examen qui est de creer un outils de traitements en Octave.Il permettra de faire de \
\ntraitement des matrices qui est un tres utiles dans le domaine de l'informatiques et mathematiques, et aussi faire plusieurs\
\ntraitements des signaux.L'idee de ce projet est de nous evalue de notre connaissance durant les heures de cours, des travaux\
\ndiriges et de notre travaux pratiques.\
\n\
\nEn effet, la reralisation de ce projet nous apporte un outils puissance et assez complet en terme de fonctionnalites concernant la matrice et \
\naussi le signal, car Octave posssede des fonctionnalites complet sur ces dereniers.Alors, ce projet nous apporte beaucoup mais surtout les \
\netudiants en mathematiques et informatiques, en partticulier les etudiants ou les chercheurs en imageries.\
\n\
\nDurant la realisation de ce projet, on a subit quelque difficulte, non au fonctionnement du programme, mais en termes de gestion de l'interface.\
\nMais on a pu fait un bon interface assez convaincant pour un bon usage et attirance utilisateur.\
\n",20,290,920,250,12,xDark,xPanel_color,0);

  lIntro = xLabelManuel(p,"Introduction au programme",20,250,920,30,15,xWarning,xPanel_color,1);


  lIntro_content = xLabelManuel(p,"\
C'est grace a ce mini projet que nous avo,s eu l'opportunite de cumuler les connaissances theoriques avec celles de la pratique \
\nen langage Octave. Ceci permet egalement a la production d'un puissant outil de traitement en octave.\
\n\
\nCe projet consiste a decouvrir les divers fonctionnalites d'un matrice, la manipulation des signals a l'aide d'un logiciel specialise \
\ndans le traitements de ces derniers : l'Octave GUI.\
\n\
\nL'elaboration de ce projet a pour principale source de nous evaluer tous au long de notre etudes dans\
\nle parcours informatiques, et specifiquements en imagerie.\
\n   ",20,10,920,230,12,xDark,xPanel_color,0);


endfunction

##function page02(p) endfunction
function page03(p) 
  librairie;
  annexes;

  delete(allchild(p));

  lTitre = xLabelManuel(p,"Presentation de l'application",20,550,920,30,15,xWarning,xPanel_color,1);

  lTitre_1 = xLabelManuel(p,"Notre Application continent 03 grandes fonctionnalites et plusieurs sous-fonctionnalites\
 qu'on va shematises ci dessous: ",20,500,920,40,12,xDark,xPanel_color,0);

  lArbre_left = xLabelManuel(p,"Outils de traitement (Fonc.00)\
    \n  I-Barre de Menu\
    \n      I-1- Menu principal\
    \n         I-1-a- Accueil du projet (Voir Fonc.00)\
    \n         I-1-b- Traitement matriciel (Fonc.01)\
    \n              I-1-b-i- Addition/Soustraction de 02 matrices\
    \n              I-1-b-ii- Multiplication de 02 matrices\
    \n              I-1-b-iii- Trace/Determinant/Rang\
    \n              I-1-b-iv- Transpoose d'une matrice\
    \n              I-1-b-v- Resolution d'un systeme lineaire\
    \n              I-1-b-vi- Inversion d'une matrice\
    \n              I-1-b-vii- Valeur et vecteur propre\
    \n              I-1-b-viii- Diagonalisation d'une matrice\
    \n              I-1-b-ix- Decomposition de QR\
    \n              I-1-b-x- Factorisation de Cholesky\
    \n              I-1-b-xi- Decomposition SVD\
    \n         I-1-c- Traitement des signaux (Fonc.02)\
    \n              I-1-c-i- Tracer fonctions\
    \n              I-1-c-ii- Transformer de Fourrier\
    \n              I-1-c-iii- Inverse Transformer de Fourrier\
    \n              I-1-c-iv- Distribution de Dirac\
    \n              I-1-c-v- Echelon d'une fonction\
    \n              I-1-c-vi- Fonction signes (sgn)\
    \n\n",20,10,460,500,12,xDark,xPanel_color,1);

  lArbre_right = xLabelManuel(p,"\
    \n      I-2- Plus d'option\
    \n         I-2-a- Manuel d'aides du programme (Fonc.03)\
    \n              I-2-a-i- Avant-propos et introduction\
    \n              I-2-a-ii- Sommaire du programme\
    \n              I-2-a-iii- Aide- traitements matricielles\
    \n              I-2-a-iv- Aide- traitement matricielles (1)\
    \n              I-2-a-v- Aide- traitement signaux\
    \n              I-2-a-vi- Aide- traitement signaux (1)\
    \n              I-2-a-vii- Manuel d'aide instruction\
    \n              I-2-a-vii- Conclusion et bibliographie\
    \n         I-2-b- A propos du programme\
    \n         I-2-c- Sortir du programme\
    \n  II- Panneau principal\
    \n      II-1- Traitement matricielles (Voir Fonc.01)\
    \n      II-2- Traitement des signaux (Voir Fonc.02)\
    \n      II-3- Manuel d'aide du programme (Voir Fonc.03)\
    \n      II-4- A propos du programme\
    \n      II-5- Sortir du programme\
    \n\
    \n\
    \n\
    \n\n",460,10,460,500,12,xDark,xPanel_color,1);




endfunction
function page04(p)
  annexes;
  librairie;

  delete(allchild(p));

  lTitre = xLabelManuel(p,"I-1-b- Traitement matriciel (Fonc.01)",20,550,920,30,15,xPrimary,xPanel_color,1);

  ldefinition = xLabelManuel(p,"Dans cet partie, nous allons voir les fonctionnalites matriciel que fournit le programme, et au total 11 fonctionnalites (i a xi).",20,500,920,40,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-i- Addition et soustraction de 02 matrices",20,480,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire les operation d'addition et soustraction, l'utilisateur en arrivant a l'interface\
\n voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu (taille ligne et colonne).Une fois\
\n valider, le programme procede a la creation des champ de saisi pour les deux matrices a operer(sinon un message d'erreur s'affiche).\
\n L'utilisateur doit ensuite completer son champ afin d'effectuer l'operation de son choix.Avant de proceder au resultat l'utilisateur\
\n choisi l'operation a faire en choisissant sur le menu deroulant quelque type d'operation d'addition et/ou soustraction entre deux \
\n matrices.Enfin, l'utilisateur appuye sur le bouton proceder et la matrice resultat s'affiche si tout est verifier.\
",20,350,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-ii- Multiplication de 02 matrices",20,310,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire l'operation de multiplication matriciel, l'utilisateur en arrivant a l'interface\
\n voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu (taille ligne et colonne) en notant\
\n que la taille de colonne de la premiere doit etre egal a la taille du ligne  du second, alors le programme l'a deja fait en fixant un\
\n champ pour cet taille.L'utilisateur doit ensuite completer son champ en ajoutant un taille de ligne et colonne respectivement de la\
\n premiere et du second matrice afin d'effectuer l'operation de son choix.Et apres en validant la taille sans erreur, l'utilisateur aura\
\n deux matrices a multiplier.En le completant l'utilisateur peut ensuite passez au bouton de proceder pour afficher son resultat.\
",20,180,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-iii- Trace/Determinant/Rang d'une matrice",20,140,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire les calculs de trace, Determinant et de trouver le rang(TDR), l'utilisateur en \
\n arrivant a l'interface voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu, en sachant \
\n que pour calculer en commun le TDR, il faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule \
\n dimension (ligne,colonne).Une fois saisi et valider,le programme procede a la creation des champ de saisi pour la matrice a traiter \
\n (sinon un message d'erreur s'affiche).L'utilisateur doit ensuite completer ses champs afin d'effectuer la calcul du TDR de son choix.\
\n Et enfin l'utilisateur appuye sur le bouton proceder pour affiche les valeurs du TDR si tous est verifier.\
",20,10,920,120,12,xDark,xPanel_color,0);
endfunction
function page05(p) 
  annexes;
  librairie;
  delete(allchild(p));

  lOp = xLabelManuel(p,"  I-1-b-iv- transpose d'une matrice",20,550,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire les operation de transposition matriciel, l'utilisateur en arrivant a l'interface\
\n voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu (taille ligne et colonne).Une fois\
\n valider, le programme procede a la creation des champ de saisi pour la matrice a transposer(sinon un message d'erreur s'affiche).\
\n L'utilisateur doit ensuite completer son champ afin d'effectuer l'operation de transposition.Enfin, l'utilisateur appuye sur le \
\n bouton proceder et la matrice transposer s'affiche si tout est verifier.\
",20,420,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-v- Resolution d'un systeme lineaire",20,410,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire la resolution d'un systeme lineaire, l'utilisateur en arrivant a l'interface voit\
\n une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu, ici cela correspond au nombrer d'\
\n equation (respectivment. nombre d'inconnu) voulu.Et apres en validant la taille sans erreur, l'utilisateur aura deux matrices qui\
\n correspond au premier et second termes du systeme.En le completant l'utilisateur peut ensuite passez au bouton de proceder\
\n pour afficher les resultat de l'equation en affichant les solutions en bas si tous est verifier et que l'equation admet de(s) solution(s).\
",20,280,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-vi- Inversion d'une matrice",20,270,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a inverse une matrice,l'utilisateur en arrivant a l'interface voit une petite definition.\
\n On commence l'operation en choisissant le dimension de la matrice voulu, en sachant que pour calculer l'inverse d''une matrice, il \
\n faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule dimension (ligne,colonne).Une fois saisi et \
\n valider,le programme procede a la creation des champ de saisi pour la matrice a traiter (sinon un message d'erreur s'affiche).\
\n L'utilisateur doit ensuite completer ses champs afin d'effectuer la calcul de l'inverse appuye sur le bouton proceder apres.\
",20,140,920,120,12,xDark,xPanel_color,0);


  lOp = xLabelManuel(p,"  I-1-b-vii- Valeur et vecteur propres",20,130,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier au calcul de valeurs et vecteur propres (VVP) d'une matrice),l'utilisateur en arrivant a \
\n l'interface voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu, en sachant que pour \
\n trouver les VVP, il faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule dimension (ligne,colonne).\
\n Une fois saisi et valider,le programme procede a la creation des champ de saisi pour la matrice a traiter (sinon un message d'erreur s'\
\n affiche).L'utilisateur doit ensuite completer ses champs afin d'effectuer la calcul des VVP en appuyant sur le bouton proceder apres.\
",20,00,920,120,12,xDark,xPanel_color,0);

endfunction
function page06(p) 
  annexes;
  librairie;
  delete(allchild(p));

  lOp = xLabelManuel(p,"  I-1-b-viii- Diagonalisation d'une matrice",20,550,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire la diagonalisation d'une matrice, l'utilisateur en arrivant a l'interface voit une \
\n petite definition.On commence l'operation en choisissant le dimension de la matrice voulu (taille du ligne et du colonne).Une fois\
\n valider, le programme procede a la creation des champ de saisi pour la matrice a transposer(sinon un message d'erreur s'affiche).\
\n L'utilisateur doit ensuite completer son champ afin d'effectuer l'operation de transposition.Enfin, l'utilisateur appuye sur le \
\n bouton proceder et la matrice transposer s'affiche si tout est verifier.\
",20,420,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-ix- Decomposition de QR",20,410,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire la Decomposition de QR (DQR), l'utilisateur en arrivant a l'interface voit une\
\n petit definition.On commence l'operation en choisissant le dimension de la matrice voulu, en sachant que pour faire la DQR \
\n il faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule dimension (ligne,colonne).Et apres en \
\n validant la taille sans erreur, l'utilisateur aura les champs de sa matrice à saisir.En le completant l'utilisateur peut ensuite \
\n passez au bouton de proceder pour afficher les matrices decomposer correspondant si tous est verifier et sans erreur.\
",20,280,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-x- Factorisation de Cholesky",20,270,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier faire le Factorisation de Cholesky (FDC),l'utilisateur en arrivant a l'interface voit une\
\n petite definition. On commence l'operation en choisissant le dimension de la matrice voulu, en sachant que pour faire une FDC d'une \
\n matrice, il faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule dimension (ligne,colonne).Une fois\
\n saisi et valider,le programme procede a la creation des champ de saisi pour la matrice a traiter (sinon un message d'erreur s'affiche).\
\n L'utilisateur doit ensuite completer ses champs afin d'effectuer la FDC et d'afficher les matrices factorise par le bouton proceder\
",20,140,920,120,12,xDark,xPanel_color,0);


  lOp = xLabelManuel(p,"  I-1-b-xi- Decomposition SVD",20,130,920,20,14,xPrimary,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier a faire la decomposition en SVD(Singular value decomposition en anglais),l'utilisateur en \
\n arrivant a l'interface voit une petite definition.On commence l'operation en choisissant le dimension de la matrice voulu, en sachant \
\n que pour trouver les SVD, il faut qu'on a une matrice carre, donc le programme l'a fixe deja en tapant qu'une seule dimension (ligne,\
\n colonne).Une fois saisi et valider,le programme procede a la creation des champ de saisi pour la matrice a traiter (sinon un message \
\n d'erreur).L'utilisateur doit ensuite completer ses champs afin d'effectuer la calcul des SVD en appuyant sur le bouton proceder.\
",20,00,920,120,12,xDark,xPanel_color,0);
endfunction
function page07(p) 
  annexes;
  librairie;

  delete(allchild(p));

  lTitre = xLabelManuel(p,"I-1-c- Traitement des signaux (Fonc.02)",20,550,920,30,15,xDanger,xPanel_color,1);

  ldefinition = xLabelManuel(p,"Dans cet partie, nous allons voir les fonctionnalites signaux que fournit le programme, et au total 06 fonctionnalites (i a vi).",20,500,920,40,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-c-i- Tracer fonctions",20,480,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier au traitments des fonction, l'utilisateur en arrivant a l'interface voit une petite \
\n definition de ce qu'on appelle fonction.On commence le traitement en entrant la fonction f(x) qu'on veux tracer. Ensuite, l'\
\n utilisateur peux deja tracer sa fonction en appuyant sur le bouton tracer (c'est a dire laisser les configuration par defaut), mais \
\n aussi en bas du bouton, l'utilisateur peux choisir son configuration personnaliser en definissant les bornes du tracer des courbes.\
\n minimum et maximum qui delimite la courbe, ensuite la couleur de la courbe a tracer, apres la marque de la courbe a tracer,Et enfinf, \
\n l'utilisateur peut effacer le precedent courbe en cochant sur la case << tracer sur une nouvelle figure >>.\
",20,350,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-c-ii- Transformer de Fourrier",20,310,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier au Transformer de fourrier (TF), l'utilisateur en arrivant a l'interface voit une petite \
\n definition de ce qu'on appelle TF.On commence le traitement en entrant la fonction f(x) qu'on veux faire le TF.Ensuite, l'utilisateur \
\n peux deja transformer sa fonction en appuyant sur le bouton transformer (c'est a dire laisser la configuration par defaut), mais aussi \
\n en bas du bouton, l'utilisateur peux choisir son configuration personnaliser en definissant les bornes du tracer des courbes.Et enfin, \
\n si tout est configurer et le bouton Transformer est appuyer, alors les deux courbes superposer respectivement l'original et sa \
\n transformer y apparait a droite de la fonction.\
",20,180,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-c-iii- Inverse de Transformer de Fourrier",20,140,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier au Inverse Transformer de fourrier (IFFT), l'utilisateur en arrivant a l'interface voit \
\n une petite definition de l'IFFT.On commence le traitement en entrant la fonction f(x) qu'on veux faire le TF.Ensuite, l'utilisateur peux\
\n deja transformer sa fonction en appuyant sur le bouton transformer (c'est a dire laisser la configuration par defaut), mais aussi en bas \
\n du bouton, l'utilisateur peux choisir son configuration personnaliser en definissant les bornes du tracer des courbes.Et enfin, si tout \
\n est configurer et le bouton Transformer est appuyer, alors les deux courbes superposer respectivement l'original et sa transformer\
\n inverse y apparait a droite de la fonction.\
",20,10,920,120,12,xDark,xPanel_color,0);
endfunction
function page08(p) 
  annexes;
  librairie;
  delete(allchild(p));

  lOp = xLabelManuel(p,"  I-1-b-iv- Distribution de Dirac",20,550,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier au Distribution de Dirac (DD), l'utilisateur en arrivant a l'interface voit une petite \
\n definition de la DD.On commence le traitement en entrant la fonction de Dirac qu'on veux tracer.Ensuite, l'utilisateur peux deja tracer\
\n la courbe sa fonction en appuyant sur le bouton tracer (c'est a dire laisser la configuration par defaut),mais aussi en bas \
\n du bouton, l'utilisateur peux choisir son configuration personnaliser en choisissant d'effacer le courbe suivant ou non.Et enfin,si tout \
\n est configurer et le bouton Tracer est appuyer,alors la distribution correspondant y apparait sur la courbes et sur la listes des fonctions\
",20,420,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-v- Echelon d'une fonction",20,410,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"   Dans cette partie du programme qui est dedier à l'Echelon des fonction (E), l'utilisateur en arrivant a l'interface voit une petite \
\n definition de l'Echelon.On commence le traitement en entrant la fonction de Dirac qu'on veux tracer.Ensuite, l'utilisateur peux deja tracer\
\n tracer sa fonction en appuyant sur le bouton tracer (c'est a dire laisser la configuration par defaut),mais aussi en bas du bouton\
\n l'utilisateur peux choisir son configuration en choisissant d'effacer le courbe suivant ou non.Et enfin,si tout est configurer et \
\n le bouton Tracer est appuyer,alors la fonction Echelon correspondant y apparait sur la courbes et sur la listes des fonctions\
",20,280,920,120,12,xDark,xPanel_color,0);

  lOp = xLabelManuel(p,"  I-1-b-vi- Fonction signe (sgn)",20,270,920,20,14,xDanger,xPanel_color,1);

  lOp_Content = xLabelManuel(p,"  Dans cette partie du programme qui est dedier aux signas des fonction (Sgn), l'utilisateur en arrivant a l'interface voit une petite \
\n definition du Signe.On commence le traitement en entrant la fonction de Signes qu'on veux tracer.Ensuite, l'utilisateur peux deja tracer\
\n tracer sa fonction en appuyant sur le bouton tracer (c'est a dire laisser la configuration par defaut),mais aussi en bas du bouton\
\n l'utilisateur peux choisir son configuration en choisissant d'effacer le courbe suivant ou non.Et enfin,si tout est configurer et \
\n le bouton Tracer est appuyer,alors la fonction Signes correspondant y apparait sur la courbes et sur la listes des fonctions\
",20,140,920,120,12,xDark,xPanel_color,0);

endfunction
function page09(p)
  librairie;
  annexes;

  delete(allchild(p));

  lAvantPropos = xLabelManuel(p,"Resume",20,550,920,30,15,xWarning,xPanel_color,1);

  lAvantPropos_content = xLabelManuel(p,"\
En conslusion, nous devons retrospectivement avouer que nous sommes satisfaits de ce programme car nous avons atteint l'ob-,\
\njectif qui est de creer un outil de traitement matrices et aussi de signals puissance en utilisant le GUI Octave, et c'est fait. \
\n\
\nEn effet, ce mini-projet qui merite d'un grand projet nous a permis de comprendre et apprendre a maitriser la manipulation du logi-\
\nciel octave et surtout de la langage entierement.L'utilisation du programme nous guide generalement a surestimer les traitement \
\nmatricielles, mais aussi comment identifier, creer et de traiter un signal.\
\n\
\nEt enfin, nous ne pretendons pas a avoir resoudre la totalite du probleme poser, mais nous sommes par ailleurs convaincu que le\
\ntravail n'est qu'une etape primaire aussi bien pour une carriere professionnelle que pour des etudes plus approfondie.\
\n",20,290,920,250,12,xDark,xPanel_color,0);

  lIntro = xLabelManuel(p,"Information du programme",20,250,920,30,15,xWarning,xPanel_color,1);


  lIntro_content = xLabelManuel(p,"\
   Voici quelque information necessaire pour les utilisateurs de ce programme\n\
\n - Nom Complet du logiciel: OUTILS DE TRAITEMENTS OCTAVE\
\n - Sa version exacte: v1.0\
\n - Sa date de sortie: 2021\
\n - Developpeur: Monome 4\
\n - Mmention Juridiques: OpenSource gratuitement\
\n   ",20,10,920,230,12,xDark,xPanel_color,0);


endfunction



function setLabelPage(label,current,total)
  str = ['0' num2str(current) '/0' num2str(total) ' pages'];
  set(label,'string',str);
endfunction

function custom_quit(h,e,window)
  set(window,'visible','off');
  delete(allchild(window));
  delete(window);
endfunction


function setPage(object_event,event,pan,lPage,btnP,btnN,numPage)
  panel_view(pan,numPage);
  global iPage;
  global nPage;
  iPage = numPage;
  setLabelPage(lPage,iPage,nPage);

  if (iPage == 1)
    set(btnP,'visible','off');
    set(btnN,'visible','on');
  elseif (iPage == 9)
    set(btnN,'visible','off');
    set(btnP,'visible','on');
  else
    set(btnN,'visible','on');
    set(btnP,'visible','on');
  endif
endfunction

function l = xLabelManuel(panel,str,x,y,w,h,fSize,col,bg,bold)
  annexes;
  librairie;

  l = xLabel(panel,str,x,y,w,h);
  l = label_SCBB(l,fSize,col,bg,bold);
  set(l,'horizontalalignment','left');
  set(l,'verticalalignment','top');
endfunction



## other

func_manuel();
