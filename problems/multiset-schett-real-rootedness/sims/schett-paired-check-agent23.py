from math import comb
from collections import defaultdict
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def kernel(a,b,c,r,v,w):
    ds=(a+v+w,b+r+w,c+r+v); ns=(r,v,w)
    q=[C(d,n) for d,n in zip(ds,ns)]; z=[C(d-1,n-1) for d,n in zip(ds,ns)]
    x,y,t=q; i,j,k=z
    return x*y*t-i*j*t-i*y*k-x*j*k-2*i*j*k

def lengths(a,b,c,r,s):
    f={(0,0):1}; g={}
    for i,bit in enumerate([1]*b+[0]*c+[1,0]*r):
        h=defaultdict(int); j=defaultdict(int)
        for (u,B),v in f.items():
            for k in range(s-u+1):
                p=(u+k,B+(bit^(k%2)))
                h[p]+=v
                j[p]+=g.get((u,B),0)+(k*v if i<b+c else 0)
        f,g=h,j
    return {B:(v,a*v+g.get((u,B),0)) for (u,B),v in f.items() if u==s}

checks=0
for a,b,c in product(range(4),repeat=3):
    if a+b+c==0:continue
    for K in range(9):
        for r in range(K+1):
            s=K-r; f=lengths(a,b,c,r,s); exact=defaultdict(int)
            for v in range(s+1):
                w=s-v;B=b+K-2*v
                exact[B]+=kernel(a,b,c,r,v,w)
            for B in set(f)|set(exact):
                count,weighted=f.get(B,(0,0))
                if r==0:assert exact[B]==count,(a,b,c,K,r,B)
                else: assert r*exact[B]==C(a+s-1,r-1)*weighted,(a,b,c,K,r,B)
                checks+=1
print('exact weighted-composition coefficients checked:', checks)
