options obs=100; /* cap input rows for the captured run */

/* stand-in for the microqua.SIP06 table (the original is a binary sas7bdat);
   same column names, small simulated rows */
libname microqua "input";
data microqua.SIP06;
  length ident_ind 8 duree_handi 8 maladie_chronique $30 sexenq fnivdip fsitua sq3g $1
         eadepl eairre eaexi eabrui eaenv ealati eapeur eafam eacol $1;
  do i = 1 to 60;
    ident_ind = 1000 + i;
    sexenq = put(1 + mod(i*2 + floor(i/3) + i*i, 2), 1.);
    fnivdip = put(1 + mod(i*5 + floor(i/4) + i*i, 5), 1.);
    fsitua = put(1 + mod(i*8 + floor(i/5) + i*i, 4), 1.);
    sq3g = put(1 + mod(i*11 + floor(i/6) + i*i, 3), 1.);
    eadepl = put(1 + mod(i*14 + floor(i/7) + i*i, 4), 1.);
    eairre = put(1 + mod(i*17 + floor(i/8) + i*i, 4), 1.);
    eaexi = put(1 + mod(i*20 + floor(i/9) + i*i, 4), 1.);
    eabrui = put(1 + mod(i*23 + floor(i/10) + i*i, 4), 1.);
    eaenv = put(1 + mod(i*26 + floor(i/11) + i*i, 4), 1.);
    ealati = put(1 + mod(i*29 + floor(i/12) + i*i, 4), 1.);
    eapeur = put(1 + mod(i*32 + floor(i/13) + i*i, 4), 1.);
    eafam = put(1 + mod(i*35 + floor(i/14) + i*i, 5), 1.);
    eacol = put(1 + mod(i*38 + floor(i/15) + i*i, 5), 1.);
    if mod(i,6)=0 then duree_handi = 9999;
    else duree_handi = 2 + mod(i*17,38) + (mod(i,5)=0)*0.5;
    if mod(i,4)=0 then maladie_chronique = "";
    else if mod(i,4)=1 then maladie_chronique = "Cancer";
    else if mod(i,4)=2 then maladie_chronique = "Pulmonaire";
    else maladie_chronique = "Peau";
    zben_1 = mod(i,5)=0;
    zsyn_1 = mod(i,7)=0;
    zpol_1 = mod(i,11)=0;
    zart_1 = mod(i,3)=0;
    zspo_1 = mod(i,2);
    fnelev = mod(i,6);
    duree_chomage = mod(i,6);
    if mod(i,10)=0 then duree_chomage = 9999;
    eacom=1; eahum=1; eaethi=1; ealour=1; elip=1; eahsem=1; sq1g=1; sq2g=1; fepr=1; fpermer=1; flnais=1; fnaip=1; fnaim=1; fhand=1; fmaldu=1; fsafa=1; fdec=1; fsep=1; fcofam=1; fdrog=1; fviopr=1; fgue=1; zreli_1=1; eacap=1; EDM=1; TAG=1;
    zremen = 800 + mod(i*137,2500);
    agenq = 25 + mod(i*3,35);
    output;
  end;
  drop i;
run;
