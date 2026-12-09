# Direct versus analytic third-coefficient identity, integer arithmetic.
from math import prod, comb
from itertools import combinations, permutations
from functools import lru_cache

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c
def scl(a,k): return [k*v for v in a]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]+=u*v
    return c
@lru_cache(None)
def rf(k):
    p=[1]
    for j in range(k): p=mul(p,[j,1])
    return p
@lru_cache(None)
def I(k):
    d=prod(k[j]-k[i] for i in range(len(k)) for j in range(i+1,len(k)))
    if not d: return [0]
    p=[d]
    for j in k: p=mul(p,rf(j))
    return p
def lower(k,j,a): return tuple(v-a*(i==j) for i,v in enumerate(k))
def canon(p):
    while len(p)>1 and p[-1]==0: p=p[:-1]
    return p
def calc(k):
    m=len(k);n0=m*(m-1);i=I(k);C=[0];H2=[0];W3=[0];B=[0]
    for j,a in enumerate(k):
        if a>=2:
            kj=lower(k,j,1); q=a*(a-1)
            C=add(C,scl(I(kj),q))
            W3=add(W3,scl(add(I(kj),scl(mul(I(lower(k,j,2)),[a-2,1]),-1)),q))
            for ell,b in enumerate(kj):
                if b>=2: H2=add(H2,scl(I(lower(kj,ell,1)),q*b*(b-1)))
        if a>=3: B=add(B,scl(I(lower(k,j,2)),a*(a-1)*(a-2)))
    assert min(W3)>=0
    assert min(add(H2,B))>=0
    return canon(add(add(scl(i,n0*(n0-2)),scl(C,2*n0)),add(add(H2,B),scl(W3,5))))
def tprod(a,b):
    c=[[0],[0],[0]]
    for i in range(3):
        for j in range(3-i): c[i+j]=add(c[i+j],mul(a[i],b[j]))
    return c
@lru_cache(None)
def entry(n):
    return [rf(n),scl(rf(n-1),n*(n-1)) if n>=2 else [0],scl(rf(n-2),comb(n-1,2)*n*n) if n>=3 else [0]]
def direct(k):
    m=len(k);res=[[0],[0],[0]]
    for p in permutations(range(m)):
        sign=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m));v=[[sign],[0],[0]]
        for a in range(m): v=tprod(v,entry(a+k[p[a]]))
        for a in range(3): res[a]=add(res[a],v[a])
    return canon(scl(res[2],2))
ct=0
for m in range(1,5):
    for k in combinations(range(m+5),m):
        assert calc(k)==direct(k),(k,calc(k),direct(k));ct+=1
print('Exact direct-vs-identity checks:',ct)
