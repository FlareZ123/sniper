# Exploratory only: no numerical result is a certificate.
import numpy as np
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 65536
M=int(sys.argv[2]) if len(sys.argv)>2 else 1000
for d in map(int,sys.argv[3:] or [2,3,4,5,8,16]):
    z=np.exp(2j*np.pi*np.arange(N)/N); t=z/d
    w=1+t
    b=(float('inf'),0,0,0)
    wind=[]
    for n in range(M+1):
        g=w-t
        j=np.abs(g).argmin();val=abs(g[j]);
        if val<b[0]:b=val,n,j,w[j]
        if n<=50 or n%10==0:
            winding=np.angle(np.roll(g,-1)/g).sum()/(2*np.pi)
            if abs(winding)>0.1:wind.append((n,winding))
        w=1+t-t/w**d
    print(d,'min',b,'angle',b[2]*2*np.pi/N,'nonzero winds',wind[:10],flush=True)
