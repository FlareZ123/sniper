"""Generate certified asymmetric Fourier support caps for the exact box proof."""
from subprocess import check_output
from fractions import Fraction as F
from math import gcd
from seva_spectral50 import cos_bounds, ceil
import sys
M,C=1536,10**8
v=[C]+[ceil(C*cos_bounds(j,M)[1]) for j in range(1,M//2+1)]
kernel=" ".join(str(v[min(j,M-j)]) for j in range(M)).encode()
long=[(1,1,2),(2,1,1),(1,2,2),(2,2,1),(1,1,2,2),(2,2,1,1),(1,2,2,2),(2,2,2,1),(1,1,1,2),(2,1,1,1),(1,2,1,1),(1,1,2,1),(1,2,3,3),(3,3,2,1),(1,1,1,1,1),(1,1,1,2,2),(2,2,1,1,1),(1,1,2,2,1),(1,2,2,1,1),(1,1,2,3,3),(3,3,2,1,1),(1,1,1,1,2,2),(2,2,1,1,1,1)]
targeted=[(i,j)for i in range(1,9)for j in range(1,9)if gcd(i,j)==1]+[(3,3,1),(3,2,1),(2,3,1),(4,4,1),(5,5,1),(3,4,1),(4,3,1),(2,2,1),(1,3,3),(1,2,3),(1,3,2),(1,4,4),(1,5,5),(1,3,4),(1,4,3),(1,2,2),(1,4,3),(1,3,4),(4,1,4),(3,1,3),(1,3,1),(1,4,1),(1,5,1),(3,3,2),(2,3,3),(4,4,3),(3,4,4),(4,3,2),(2,3,4)]
assert len(long)==23 and len(targeted)==72
old=[((1,1),1243),((1,1,1),1450),((1,2,1),2180),((2,1,2),2500),((1,1,1,1),1730),((1,2,2,1),2740),((2,1,1,2),2640)]
caps={w:100*c for w,c in old}
for patterns,scale in [(long,1000),(targeted,100000)]:
    for w in patterns:
        if scale==1000:G=64 if len(w)<=4 else 32 if len(w)==5 else 16
        else:G=256 if len(w)==2 else 64
        data=check_output([sys.argv[1],str(M),str(G),*map(str,w)],input=kernel).decode().split()
        assert list(map(int,data[:3]))==[M,G,len(w)]
        V=int(data[3])
        q=3*(F(V,M*C)+F(5*sum(w[j]*4**j for j in range(len(w))),M*M))/(1-F(5,G*G))
        cap=ceil(q*scale)
        print(w,G,V,cap,scale,file=sys.stderr,flush=True)
        caps[w]=min(caps.get(w,10**9),cap*(100000//scale))
assert len(caps)==97
print(len(caps))
for w,c in sorted(caps.items()):print(len(w),c,*w)
