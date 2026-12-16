import sys,math
from collections import Counter,defaultdict
from functools import lru_cache
N=11; CUT=256
@lru_cache(None)
def mbound(D):
    z=0
    for t in range(1,150):
        z+=1+((t-1)//9)*(D-1)
        if z>t*t:
            assert t<=125
            assert 1+((t-1)//9)*(D-1)<=257
            return t-8
    raise Exception(D)
@lru_cache(None)
def check(B):
    D=len({x-y for x in B for y in B});d=B[-1]
    assert len(B)==11 and B[0]==0 and 2*d<257
    if D==21:assert d==10;return D,d,0
    assert 23<=D<=33
    m=mbound(D)
    return D,d,m*(d-9)+18
one=Counter();mx=defaultdict(int);twocases=[];shortmx=defaultdict(int);count=0
for line in open(sys.argv[1]):
    a=list(map(int,line.split()));k=a[0];assert k in (1,2)
    P=list(zip(a[1::2],a[2::2]));D=len({(x-u,y-v)for x,y in P for u,v in P});one[k,D]+=1
    if k==1:
        B=tuple(x for x,y in P);assert 2*B[-1]<257;D,d,b=check(B);mx[1,D]=max(mx[1,D],b);assert b<257
        continue
    assert D in (31,33)
    K=5 if D==31 else 4
    wx=max(x for x,y in P)-min(x for x,y in P);wy=max(y for x,y in P)-min(y for x,y in P)
    assert 2*(2*K*wx*wy)<257
    good=set();n=0
    for x in range(-K*wx,K*wx+1):
        for y in range(-K*wy,K*wy+1):
            if math.gcd(x,y)!=1 or (x,y)<(0,0):continue
            v=sorted(a*y-b*x for a,b in P)
            if len(set(v))<11:continue
            assert 2*(v[-1]-v[0])<257
            z=v[0];g=math.gcd(*(a-z for a in v));B=tuple((a-z)//g for a in v);B=min(B,tuple(B[-1]-a for a in B[::-1]));DD,d,b=check(B);n+=1;good.add(B)
            shortmx[D,DD]=max(shortmx[D,DD],d)
            if DD<=29:assert b<257;mx[2,DD]=max(mx[2,DD],b)
            elif DD==31:assert 5*d<257
            elif DD==33:assert 4*d<257
            else:raise Exception(DD)
    twocases.append((D,wx,wy,n,len(good)));count+=n
print('models',one)
print('large-m bounds',[(D,mbound(D)) for D in range(23,34,2)])
print('max hole-bound primes',sorted(mx.items()))
print('rank2 short relations',twocases,'total',count)
print('rank2 projections maximum spans',sorted(shortmx.items()))
