from fractions import Fraction as F
from seva_spectral50 import cos_bounds, ceil
from subprocess import check_output
import sys
M,G,C=768,64,10**8
cases=[
 ((1,1),1243,31756190386),
 ((1,1,1),1450,37048475566),
 ((1,2,1),2180,55596136839),
 ((2,1,2),2500,63792031042),
 ((1,1,1,1),1730,44115754528),
 ((1,2,2,1),2740,69870530007),
 ((2,1,1,2),2640,67249228479)]
def kernel():
    v=[C]+[ceil(C*cos_bounds(j,M)[1]) for j in range(1,M//2+1)]
    return [v[min(j,M-j)] for j in range(M)]
if sys.argv[1:]==['kernel']:
    print(*kernel())
elif len(sys.argv)==4 and sys.argv[1]=='check':
    data=open(sys.argv[3],'rb').read()
    assert list(map(int,data.split()))==kernel()
    for w,h,v in cases:
        out=list(map(int,check_output([sys.argv[2],str(M),str(G),*map(str,w)],input=data).split()))
        assert out[:4]==[M,G,len(w),v]
        upper=3*(F(v,M*C)+F(5*sum(4**k*x for k,x in enumerate(w)),M*M))/(1-F(5,G*G))
        assert upper<F(h,1000)
        print(w,v,upper,'PASS')
else:
    raise SystemExit('kernel | check executable cosine_table')
