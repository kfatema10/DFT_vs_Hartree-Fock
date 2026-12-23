 $contrl runtyp=optimize coord=zmt nzvar=  24 $end
 $basis  gbasis=N31 ngauss=6 ndfunc=1 npfunc=1 $end
 $data
title
C1
 c
 c   1 cc2     
 h    1 hc3         2 hcc3      
 c    2 cc4         1 ccc4          3 dih4   
cl    2 clc5        1 clcc5         3 dih5   
cl    1 clc6        3 clch6         2 dih6   
 c    4 cc7         2 ccc7          1 dih7   
cl    4 clc8        7 clcc8         2 dih8   
cl    7 clc9        4 clcc9         8 dih9   
 h    7 hc10        4 hcc10         8 dih10  
 
cc2=        1.335000
hc3=        1.089000
hcc3=       120.000
cc4=        1.500000
ccc4=       120.000
dih4=         0.000
clc5=       1.740000
clcc5=      120.000
dih5=       180.000
clc6=       1.740000
clch6=      120.000
dih6=       180.000
cc7=        1.335000
ccc7=       120.000
dih7=       180.000
clc8=       1.740000
clcc8=      120.000
dih8=       180.000
clc9=       1.740000
clcc9=      120.000
dih9=         0.000
hc10=       1.089000
hcc10=      120.000
dih10=      180.000
 
 
 $end
