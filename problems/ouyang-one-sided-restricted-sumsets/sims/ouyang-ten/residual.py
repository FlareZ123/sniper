import sys,collections,math
from functools import lru_cache
@lru_cache(None)
def np(p,D,t):
    z=0
    for i in range(t):
        z+=min(p,1+i//8*(D-1))
        if z>(i+1)**2:return False
    return True
@lru_cache(None)
def bound(p,D):
    return [(m,p-m-6,min(p-m-6,m+6)) for m in range(10,min(p-20,(p-6)//2)+1) if np(p,D,m) and np(p,D,min(p-m-6,m+6))]
@lru_cache(None)
def gapF(B):
    d=B[-1];F=[]
    for g in range(1,d):
        x=tuple(len({v for b in B for v in (b-b0,g+1+b-b0) if 1<=v<=g}) for b0 in B)
        F.append((g,x,sum(x)))
    return F

tot=collections.Counter();ranks=collections.Counter();simple=collections.Counter();noshape=collections.Counter();byprime=collections.Counter();dmax=collections.defaultdict(int);res=[]
for f in sys.argv[1:]:
    for line in open(f):
        v=list(map(int,line.split()));
        if len(v)!=24:continue
        p,D,rank,d=v[:4];B=tuple(v[14:]);orig=v[4:14]
        if p==31 and D>=25:continue
        for m,c,s in bound(p,D):
            if p>m*d or p>m*(d-8)+16:continue
            tot[D]+=1;ranks[D,rank]+=1
            # averaged gap inequality (always valid); gap count cap only if 1 in D.
            F=gapF(B)
            if all(g*160 < (p-m)*h for g,x,h in F):continue
            simple[D]+=1;byprime[p,D]+=1;dmax[D]=max(dmax[D],d);res.append((p,D,rank,d,m,c,s,orig,B))
print('raw',tot,'ranks',ranks,'gapbound',simple,'dmax',dict(dmax))
for D in sorted(simple):
    print(D,[(p,n)for (p,d),n in sorted(byprime.items())if d==D])
for x in res:print(*x[:7],*x[7],*x[8],file=sys.stderr)
