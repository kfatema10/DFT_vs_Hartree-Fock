 $contrl runtyp=optimize coord=zmt nzvar=  24 $end
 $basis  gbasis=N31 ngauss=6 ndfunc=1 npfunc=1 $end
 $data
title
C1
 c
 c   1 cc2     
cl    1 clc3        2 clcc3     
 c    2 cc4         1 ccc4          3 dih4   
 h    2 hc5         1 hcc5          3 dih5   
 c    4 cc6         2 ccc6          1 dih6   
cl    1 clc7        3 clccl7        2 dih7   
cl    4 clc8        2 clcc8         1 dih8   
cl    6 clc9        4 clcc9         2 dih9   
 h    6 hc10        4 hcc10         2 dih10  
 
cc2=        1.335000
clc3=       1.740000
clcc3=      120.000
cc4=        1.500000
ccc4=       120.000
dih4=         0.000
hc5=        1.070000
hcc5=       120.000
dih5=       120.000
cc6=        1.335000
ccc6=       120.000
dih6=       180.000
clc7=       1.740000
clccl7=     120.000
dih7=       180.000
clc8=       1.740000
clcc8=      120.000
dih8=       300.000
clc9=       1.740000
clcc9=      109.471
dih9=       180.000
hc10=       1.070000
hcc10=      109.471
dih10=      300.000
 
 
 $end
