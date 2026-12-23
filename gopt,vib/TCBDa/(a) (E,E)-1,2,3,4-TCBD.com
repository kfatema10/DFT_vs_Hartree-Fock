 $contrl runtyp=optimize coord=zmt nzvar=  24 $end
 $basis  gbasis=N31 ngauss=6 ndfunc=1 npfunc=1 $end
 $data
title
C1
 c
 c   1 cc2     
cl    1 clc3        2 clcc3     
 c    2 cc4         1 ccc4          3 dih4   
cl    2 clc5        1 clcc5         3 dih5   
 c    4 cc6         2 ccc6          1 dih6   
cl    4 clc7        6 clcc7         2 dih7   
 h    6 hc8         4 hcc8          7 dih8   
cl    6 clc9        4 clcc9         7 dih9   
 h    1 hc10        3 hccl10        2 dih10  
 
cc2=        1.335000
clc3=       1.740000
clcc3=      120.000
cc4=        1.500000
ccc4=       120.000
dih4=         0.000
clc5=       1.740000
clcc5=      120.000
dih5=       180.000
cc6=        1.335000
ccc6=       120.000
dih6=       180.000
clc7=       1.740000
clcc7=      120.000
dih7=       180.000
hc8=        1.089000
hcc8=       120.000
dih8=         0.000
clc9=       1.740000
clcc9=      120.000
dih9=       180.000
hc10=       1.070000
hccl10=     120.000
dih10=      180.000
 
 
 $end
