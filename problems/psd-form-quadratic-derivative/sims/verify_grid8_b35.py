#!/usr/bin/env python3
"""Independent exact grid8 rank replay and saturated-grid quartic obstruction.
No external dependencies. Chart s, a1,a2, b1,...,b5 (centered blocks).
"""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import defaultdict
from random import Random
from math import comb
N=8
Z=(0,)*N

def clean(x): return {k:v for k,v in x.items() if v}
def const(c): return {Z:Q(c)} if c else {}
def add(*ps):
    z=defaultdict(Q)
    for p in ps:
        for k,v in p.items(): z[k]+=v
    return clean(z)
def sc(c,p): return clean({k:c*v for k,v in p.items()})
def mul(p,q):
    z=defaultdict(Q)
    for a,c in p.items():
        for b,d in q.items(): z[tuple(x+y for x,y in zip(a,b))]+=c*d
    return clean(z)
def power(p,k):
    q=const(1)
    for _ in range(k): q=mul(q,p)
    return q
def der(p,i):
    z={}
    for k,c in p.items():
        if k[i]: z[k[:i]+(k[i]-1,)+k[i+1:]]=c*k[i]
    return z
def dd(p,v): return add(*(sc(v[i],der(p,i)) for i in range(N) if v[i]))
def repeated(p,v,k):
    for _ in range(k): p=dd(p,v)
    return p
def lap(p,I,block):
    if block==0: return sc(2,der(der(p,0),0))
    n=len(I)+1
    return add(*(sc((i==j)-Q(1,n),der(der(p,i),j)) for i in I for j in I))
def full_lap(p): return add(lap(p,[0],0),lap(p,[1,2],1),lap(p,list(range(3,8)),2))
def ev(p,v):
    return sum(c*prod_int(a**b for a,b in zip(v,k)) for k,c in p.items())
def prod_int(xs):
    z=1
    for a in xs:z*=a
    return z

def main():
    zz=[{tuple(int(i==j) for j in range(N)):Q(1)} for i in range(N)]
    s=zz[0]; a=zz[1:3]; b=zz[3:]
    x=[add(sc(Q(1,3),s),p) for p in a]+[add(sc(Q(1,3),s),*(sc(-1,p) for p in a))]
    y=[add(sc(Q(1,6),s),p) for p in b]+[add(sc(Q(1,6),s),*(sc(-1,p) for p in b))]
    S=power(s,2); U=add(*(power(p,2) for p in x)); V=add(*(power(p,2) for p in y)); R=add(U,V)
    ex=[mul(mul(*t[:2]),t[2]) for t in combinations(x,3)]
    ey=[mul(mul(*t[:2]),t[2]) for t in combinations(y,3)]
    F=mul(S,mul(add(sc(2,U),sc(-1,S)),add(sc(2,V),sc(-1,S))))
    G=mul(power(s,3),add(*ex)); H=mul(power(s,3),add(*ey)); B=add(*(power(p,2) for p in ex+ey))
    M=1000*8640000**6; eps=Q(1,4320); eta=Q(1,1+360*(8000+21*M))
    P=add(F,sc(Q(73,6),G),sc(Q(73,12),H),sc(eps,power(R,3)),sc(M,B))
    nodes=[(Q(1),)+tuple(Q(int(i==k))-Q(1,3) for k in range(2))+tuple(Q(int(j==k))-Q(1,6) for k in range(5)) for i in range(3) for j in range(6)]
    def q(p):return add(*(repeated(p,w,4) for w in nodes))
    def qs(p):return add(q(p),sc(eta,full_lap(full_lap(p))))
    # Formula for the three pure-block trace factors, independently evaluated.
    assert q(F)==sc(12,add(sc(72,R),sc(-148,S)))
    assert q(G)==sc(72,add(S,sc(-1,U)))
    assert q(H)==sc(144,add(S,sc(-1,V)))
    assert q(B)=={}
    QP=qs(P)
    radii=[sc(Q(1,2),S),add(U,sc(Q(-1,3),S)),add(V,sc(Q(-1,6),S))]
    indices=[[0],[1,2],list(range(3,8))]
    C=[]
    for i,rr in enumerate(radii):
        # q_strict(D) rr^3 is quadratic supported on rr; use block Laplacian.
        num=lap(QP,indices[i],i).get(Z,Q(0))
        den=lap(qs(power(rr,3)),indices[i],i).get(Z,Q(0))
        assert num<0 and den>0
        C.append(-num/den)
    Pstar=add(P,*(sc(c,power(r,3)) for c,r in zip(C,radii)))
    assert qs(Pstar)=={}
    # Build an evaluation minor from ordinary coordinate second derivatives.
    # Modular evaluations use exact rational polynomial coefficients.
    cols=[der(der(Pstar,i),j) for i in range(N) for j in range(i,N)]
    def mod(c,p):
        assert c.denominator%p
        return c.numerator*pow(c.denominator,-1,p)%p
    def rankminor(p):
        cc=[{k:mod(c,p) for k,c in f.items()} for f in cols]
        rng=Random(3535)
        rows=[]; points=[]; piv=[]
        for k in range(1000):
            v=tuple(rng.randrange(p) for _ in range(N))
            vals=[sum(c*prod_int(pow(a,e,p) for a,e in zip(v,m)) for m,c in f.items())%p for f in cc]
            tmp=vals[:]
            for i,r in zip(piv,rows):
                k0=tmp[i];tmp=[(x-k0*y)%p for x,y in zip(tmp,r)]
            if any(tmp):
                i=next(i for i,t in enumerate(tmp) if t)
                r=[x*pow(tmp[i],-1,p)%p for x in tmp]
                rows.append(r);piv.append(i);points.append((v,vals))
            if len(rows)==36:break
        assert len(rows)==36
        # determinant by ordinary elimination of the literal 36x36 matrix
        mat=[v[:] for _,v in points]; det=1
        for i in range(36):
            j=next(j for j in range(i,36) if mat[j][i])
            if i!=j:mat[i],mat[j]=mat[j],mat[i];det=-det
            v=mat[i][i];det=det*v%p;inv=pow(v,-1,p)
            for j in range(i+1,36):
                t=mat[j][i]*inv%p;mat[j]=[(a-t*b)%p for a,b in zip(mat[j],mat[i])]
        assert det
        return det, [v for v,_ in points]
    for prime in [103,107,109,113,127]:
        try: d,pts=rankminor(prime)
        except (AssertionError,ValueError,StopIteration): continue
        print('Pstar terms',len(Pstar),'positive corrections',all(c>0 for c in C),'evaluation minor determinant mod',prime,'=',d)
        print('points:',pts)
        break
    else: raise RuntimeError('rank certificate failed')
    # Symmetric quartic K=c(s^4-4s^2 e2)+a*s*e3+b*e4, a=8c.
    def E(x,k):return sum(prod_int(t) for t in combinations(x,k))
    for x,want in [([1,1,1,1],(0,1)),([1,1,1,-1],(-16,-1))]:
        s=sum(x); assert (s**4-4*s*s*E(x,2)+8*s*E(x,3),E(x,4))==want
    print('saturated-grid quartic evaluation obstruction PASS')
if __name__=='__main__':main()
