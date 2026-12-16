"""All 141 residual rank >=6 witnesses; deterministic trial zero."""
from itertools import product

def emit(i,B,Q,beta,v,c):
    print(i,len(B),*B,0,len(Q),*Q,len(beta),*beta,v,c,0)

def qs():
    return [(3,),(5,),(7,),(3,3)]

i=0
for k in (6,7):
    for r in range(k//2+1):
        def beta(x):
            y=x
            for j in range(r):
                if x&(1<<(k-2-2*j)):y^=1<<(k-1-2*j)
            return y
        b=[beta(x) for x in range(1<<k)]
        I=1<<(k-1) if r else None
        X=1<<(k-1-2*r) if k>2*r else None
        Y=1<<(k-2-2*r) if k>2*r+1 else None
        for c in [0]+([I] if I is not None else [])+([X] if X is not None else []):
            vs=[0]
            if c==X and X is not None:
                vs.append(X)
                if Y is not None:vs.append(Y)
            elif X is not None:vs.append(X)
            for v in vs:
                for Q in (qs() if k==6 else [(3,)]):
                    emit(i,(2,)*k,Q,b,v,c);i+=1
assert i==109

def mixed_beta(x):
    t=x>>5;y=x&31;z=y
    if y&8:z^=16
    if y&2:z^=4
    return (((4-t+2*(y&1))%4)<<5)|z
b=[mixed_beta(x) for x in range(128)]
for c0,c1,c2 in product((0,64),(0,16),(0,4)):
    for Q in qs():
        emit(i,(4,2,2,2,2,2),Q,b,32,c0+c1+c2);i+=1
assert i==141
