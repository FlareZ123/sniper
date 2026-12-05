from collections import Counter
from fractions import Fraction as F
from itertools import combinations

def clean(a): return {k:v for k,v in a.items() if v}
def add(*ps):
    z=Counter()
    for p in ps: z.update(p)
    return clean(z)
def mul(a,b):
    z=Counter()
    for (i,j),v in a.items():
        for (k,l),w in b.items(): z[i+k,j+l]+=v*w
    return clean(z)
def scale(a,c): return clean({k:v*c for k,v in a.items()})
def shift(a,e): return {(i+e,j+e):v for (i,j),v in a.items()}
def star(a): return {(-i,-j):v for (i,j),v in a.items()}
one={(0,0):1}; x={(1,0):1}; y={(0,1):1}; Z={(1,1):1}; g=add(y,scale(x,-1))
A=mul(x,mul(add(one,x,Z),mul(add(one,y,Z),add(one,y,Z))))
B0={(0,0):-1,(1,0):1,(2,0):1,(1,1):3,(2,1):4,(1,2):1,(3,1):1,(2,2):2,(3,2):1}
K=mul(g,add(one,scale(Z,-1),mul(B0,add(one,x,Z,mul(Z,y)))))
M=scale(mul(g,add(x,Z,mul(Z,y),mul(Z,Z))),-1)
assert mul(K,add(one,Z))==add(M,mul(A,shift(star(M),3)))
def path(r,d):
    w=[(j%2) ^ (d is not None and j in (d,d+1)) for j in range(r)]
    w=[z for a in w for z in (a,1-a)]
    c=Counter()
    for i in range(len(w)):
        k=0
        for j in range(i,len(w)):
            k+=w[j]; c[j-i+1-k,k]+=1
    return dict(c)
def deck(r,d):
    I=path(r,d)
    return add(I,mul(A,shift(add(one,star(I)),r))) # detached arms cancel

def row(a,s): return {k:v for k,v in a.items() if sum(k)==s}
checks=0
for r in range(2,82,2):
    m=r//2; base=path(r,None)
    ds=[deck(r,d) for d in range(m)]
    C=add(ds[0],scale(add(K,shift(K,r-2)),-1))
    for d in range(r-1):
        sigma=(-1)**d; W=add(shift(one,d),shift(one,r-d-2))
        assert mul(add(path(r,d),scale(base,-1)),add(one,Z))==add(mul(mul(g,g),add(Z,scale(one,-1))),scale(mul(W,M),sigma))
        assert deck(r,d)==add(C,scale(mul(W,K),sigma))
        checks+=1
    for s in range(1,2*r+8):
        exc=[d for d,D in enumerate(ds) if row(D,s)!=row(C,s)]
        assert len(exc)<=4
        for b in (1,2,3): assert sum(d%4<b for d in exc)<=b
        checks+=1
    for d in range(m-3):
        s=2*d+9
        sig=[row(add(D,scale(C,-1)),s) for D in ds]
        assert all(bool(sig[i])==(d<=i<=d+3) for i in range(m))
        assert len({tuple(sorted(sig[i].items())) for i in range(d,d+4)})==4
        checks+=1
print('PASS deck/window checks',checks)
# exact coverage marginals of random gap and q uniformly selected blocks
strategies=0
for m in range(1,49):
    a,b=divmod(m,4)
    for q in range(a+1):
        if m<=4*q: continue
        if b:
            p=[F(0) for _ in range(m)]
            for h in range(a+1):
                starts=list(range(0,4*h,4))+list(range(4*h+b,m,4))
                assert len(starts)==a
                if a:
                    for d in starts:
                        for j in range(d,d+4): p[j]+=F(q,a*(a+1))
            assert all(p[j]==(F(q,a+1) if j%4<b else F(q,a)) for j in range(m)) if a else all(v==0 for v in p)
            t=min(F(1),F(4*q+1,m),F(b*q+1,b*(a+1)))
            # In uniform-bound regime add the same deficit per point;
            # otherwise spend the entire final guess on the heavy residues.
            if t==F(4*q+1,m):
                deficits=[t-v for v in p]
                assert min(deficits)>=0 and sum(deficits)==1
                assert all(d<=1-v for d,v in zip(deficits,p))
            else:
                assert all(v>=t for j,v in enumerate(p) if j%4>=b)
                assert all(v+F(1,b*(a+1))==t for j,v in enumerate(p) if j%4<b)
        strategies+=1
print('PASS exact marginal cases',strategies)
