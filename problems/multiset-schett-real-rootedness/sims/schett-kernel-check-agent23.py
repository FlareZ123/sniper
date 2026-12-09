from math import comb
from functools import lru_cache
from collections import Counter
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def kernel(a,b,c,u,v,w):
    ds=(a+v+w,b+u+w,c+u+v); ns=(u,v,w)
    q=[C(d,n) for d,n in zip(ds,ns)]; r=[C(d-1,n-1) for d,n in zip(ds,ns)]
    x,y,z=q; i,j,k=r
    return x*y*z-i*j*z-i*y*k-x*j*k-2*i*j*k

def multiply(f,g):
    out=Counter()
    for t,a in f.items():
        for s,b in g.items():out[tuple(x+y for x,y in zip(t,s))]+=a*b
    return out

@lru_cache(None)
def tree(i,k):
    if k==0:return Counter({(0,0,0):1})
    j,l=[j for j in range(3) if j!=i]
    out=Counter()
    for p in range(k):
        for v,c in multiply(tree(j,p),tree(l,k-1-p)).items():
            v=list(v);v[i]+=1;out[tuple(v)]+=c
    return out

@lru_cache(None)
def forest(a,b,c,k):
    if a+b+c==0:return Counter({(0,0,0):1}) if k==0 else Counter()
    m=[a,b,c];i=next(i for i in range(3) if m[i]);m[i]-=1
    out=Counter()
    for p in range(k+1):out.update(multiply(tree(i,p),forest(*m,k-p)))
    return out

ncheck=0;collapsed=0
for a,b,c in product(range(4),repeat=3):
    for k in range(8):
        f=forest(a,b,c,k)
        for u in range(k+1):
            for v in range(k-u+1):
                w=k-u-v
                assert f[u,v,w]==kernel(a,b,c,u,v,w),(a,b,c,u,v,w)
                collapsed+=1
            r=u;s=k-r;B=b+c;A=a+s
            got=sum(f[r,v,s-v] for v in range(s+1))
            want=C(A,r)*(C(B+2*r+s,s)-C(B+2*r+s-1,s-1))-2*C(A-1,r-1)*C(B+2*r+s-1,s-1)
            assert got==want,(a,b,c,r,s,got,want)
        ncheck+=1
print('forest instances',ncheck,'exact three-type kernel entries',collapsed)
