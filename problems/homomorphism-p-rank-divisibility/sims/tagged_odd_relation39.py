"""Exact finite diagnostic for truncated-symmetric invariant-factor formula.

Enumerates every rational canonical type for the indicated small (p,d),
calculating the full derivative relation ideal over F_p by sparse elimination.
No reliance on the formula for generation or rank of the ideal.
"""
from itertools import product
from collections import defaultdict
from math import prod


def poly_mod(a, f, p):
    a = list(a)
    while a and a[-1] == 0:
        a.pop()
    while len(a) >= len(f):
        c = a[-1]
        k = len(a)-len(f)
        for i,b in enumerate(f):
            a[k+i] = (a[k+i]-c*b) % p
        while a and not a[-1]:
            a.pop()
    return tuple(a)


def invariant_factors(p, d, mx=None):
    if not d:
        yield ()
        return
    for k in range(1,d+1):
        for coeffs in product(range(p), repeat=k):
            f = coeffs+(1,)
            if mx is not None and poly_mod(mx,f,p):
                continue
            for tail in invariant_factors(p,d-k,f):
                yield (f,)+tail


def companion(fs, p):
    cols=[]
    off=0
    for f in fs:
        k=len(f)-1
        cols.extend({off+i+1:1} for i in range(k-1))
        cols.append({off+i:(-c)%p for i,c in enumerate(f[:-1]) if c})
        off+=k
    return cols


def add(a,b,c,p):
    for i,x in b.items():
        y=(a.get(i,0)+c*x)%p
        if y:
            a[i]=y
        elif i in a:
            del a[i]
    return a


def basis(vectors,p):
    B={}
    for a0 in vectors:
        a=dict(a0)
        while a:
            k=max(a)
            c=a[k]
            if k in B:
                add(a,B[k],-c,p)
            else:
                inv=pow(c,-1,p)
                B[k]={i:(x*inv)%p for i,x in a.items()}
                break
    return list(B.values())


def variable_mul(a,i,p):
    b={}
    q=p**i
    for m,c in a.items():
        if m//q%p < p-1:
            b[m+q]=c
    return b


def linear_mul(a, x,p):
    b={}
    for i,c in x.items():
        add(b,variable_mul(a,i,p),c,p)
    return b


def degree_counts(p,d):
    h=[1]
    for _ in range(d):
        z=[0]*(len(h)+p-1)
        for i,a in enumerate(h):
            for k in range(p):
                z[i+k]+=a
        h=z
    return h


def relation_ideal_dimension(F,p):
    d=len(F)
    deg2=[]
    for i in range(d):
        for j in range(i+1,d):
            fi=linear_mul({p**j:1},F[i],p)
            fj=linear_mul({p**i:1},F[j],p)
            deg2.append(add(fi,fj,-1,p))
    degp=[]
    # Enumerate ALL projective vectors, rather than relying on additivity
    # of the derivative relation after balancing.
    for coords in product(range(p),repeat=d):
        x={i:c for i,c in enumerate(coords) if c}
        if not x or next(iter(x.values()))!=1:
            continue
        Fx={}
        for i,c in x.items():
            add(Fx,F[i],c,p)
        xp={0:1}
        for _ in range(p-1):
            xp=linear_mul(xp,x,p)
        degp.append(linear_mul(xp,Fx,p))
    h=degree_counts(p,d)
    R=[]
    dim=0
    for k in range(2,len(h)):
        gens=[variable_mul(r,i,p) for r in R for i in range(d)]
        if k==2: gens+=deg2
        if k==p: gens+=degp
        R=basis(gens,p)
        assert len(R)<=h[k]
        dim+=len(R)
    return dim


def exceptional(f,p):
    a=len(f)-1
    rows=[]
    for h in range(a):
        for k in (p*h,p*h+1):
            r=poly_mod((0,)*k+(1,),f,p)
            rows.append({i:x for i,x in enumerate(r) if x})
    return a-len(basis(rows,p))


def check(p,d):
    n=p**d
    count=exc=0
    for fs in invariant_factors(p,d):
        F=companion(fs,p)
        actual=n-1-relation_ideal_dimension(F,p)
        a=sorted(len(f)-1 for f in fs)
        b=sum(exceptional(f,p) for f in fs)
        predicted=(p-1)*sum(x*p**(len(a)-1-i) for i,x in enumerate(a))+b
        assert actual==predicted,(p,d,fs,actual,predicted,b)
        count+=1
        exc+=bool(b)
    print('relation',p,d,'types',count,'nonzero exceptional',exc,'PASS',flush=True)
    return count,exc

if __name__=='__main__':
    counts=[check(p,d) for p,d in [(3,2),(3,3),(3,4),(5,2),(5,3),(7,2)]]
    print('TOTAL',sum(a for a,b in counts),'exceptional',sum(b for a,b in counts))
