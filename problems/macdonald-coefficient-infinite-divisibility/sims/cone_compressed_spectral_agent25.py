#!/usr/bin/env python3
"""Exact Gaussian-integer diagnostics for the cone-compressed moment theorem.
No external dependency. Diagnostic, not the proof of the universal theorem.
"""
from itertools import combinations, permutations
from random import Random

ZERO=(0,0); ONE=(1,0)
def add(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def conj(a): return a[0],-a[1]
def sc(c,a): return c*a[0],c*a[1]
def summ(xs):
    z=ZERO
    for x in xs: z=add(z,x)
    return z

def dot(x,y): return summ(mul(conj(a),b) for a,b in zip(x,y))
def abs2(z): return z[0]**2+z[1]**2
def gram(vs): return [[dot(x,y) for y in vs] for x in vs]
def ident(r): return [[ONE if i==j else ZERO for j in range(r)] for i in range(r)]
def mm(A,B): return [[summ(mul(a,b) for a,b in zip(row,col)) for col in zip(*B)] for row in A]
def mv(A,v): return [summ(mul(a,b) for a,b in zip(row,v)) for row in A]
def frame(vs,ws):
    return [[summ(sc(w,mul(v[i],conj(v[j]))) for v,w in zip(vs,ws)) for j in range(len(vs[0]))] for i in range(len(vs[0]))]
def q(v,A):
    z=dot(v,mv(A,v)); assert z[1]==0; return z[0]
def cycle(K,S):
    a,*T=S
    out=ZERO
    for p in permutations(T):
        c=(a,)+p; z=ONE
        for i,j in zip(c,c[1:]+c[:1]): z=mul(z,K[i][j])
        out=add(out,z)
    assert out[1]==0
    return out[0]
def all_cycles(vs):
    K=gram(vs)
    return [cycle(K,S) for k in range(1,len(vs)+1) for S in combinations(range(len(vs)),k)]
def verify(vs,ws,anchors,degree=10):
    M=frame(vs,ws); powers=[ident(len(M)),M]
    for _ in range(2,degree+1): powers.append(mm(powers[-1],M))
    count=0
    for a in anchors:
        for k in range(2,degree+1):
            lhs=q(a,powers[k]);rhs=sum(w*w*abs2(dot(a,v))*q(v,powers[k-2]) for v,w in zip(vs,ws))
            assert lhs>=rhs,(vs,ws,a,k,lhs,rhs)
            count+=1
    return count

def main():
    rng=Random(20261203); checked=0; accepted=0
    for r in (2,3,4):
        for _ in range(70):
            # Nonnegative-real Gram, repeated vectors and zero weights allowed.
            vs=[tuple((rng.randrange(4),0) for _ in range(r)) for _ in range(7)]
            ws=[rng.randrange(5) for _ in vs]
            checked+=verify(vs,ws,vs)
        for _ in range(100):
            # Independent exact exhaustive filtering of complex fixtures.
            # Bias toward a common first coordinate to obtain both passing and failing cases.
            vs=[tuple([(3,0)]+[(rng.randrange(-2,3),rng.randrange(-2,3)) for _ in range(r-1)]) for _ in range(6)]
            if min(all_cycles(vs))<0: continue
            accepted+=1
            ws=[rng.randrange(5) for _ in vs]
            checked+=verify(vs,ws,vs)
    # Conic compression/Jensen with exact integer averaging: identical projectors
    # represented by duplicate rays, mixed with arbitrary other projectors.
    for _ in range(50):
        r=3
        a=tuple((rng.randrange(4),0) for _ in range(r))
        b=tuple((rng.randrange(4),0) for _ in range(r))
        c=tuple((rng.randrange(4),0) for _ in range(r))
        vs=[a,a,b,c]
        x=[0,4,2,1]; y=[4,0,2,1]; w=[2,2,2,1]
        assert frame(vs,x)==frame(vs,y)==frame(vs,w)
        checked+=verify(vs,w,vs)
        # Compare averaged diagonal terms to original for every power.
        M=frame(vs,w); P=ident(r)
        for k in range(9):
            for v0 in vs:
                R=lambda z:sum(t*t*abs2(dot(v0,v))*q(v,P) for t,v in zip(z,vs))
                assert R(x)+R(y)>=2*R(w)
                checked+=1
            P=mm(P,M)
    # Non-scalable rank-three connected frame with a repeated largest eigenvalue.
    # All third-coordinate fractions are 1/5, so I/3 is outside their convex hull.
    vs=[((2,0),(0,0),(1,0)),((2,0),(0,0),(-1,0)),((0,0),(2,0),(1,0)),((0,0),(2,0),(-1,0))]
    M=frame(vs,[1]*4)
    assert M==[[(8,0),ZERO,ZERO],[ZERO,(8,0),ZERO],[ZERO,ZERO,(4,0)]]
    W=frame(vs[1:],[1]*3)
    e2=(ZERO,ONE,ZERO)
    assert mv(W,e2)==[(0,0),(8,0),(0,0)]
    assert abs2(dot(vs[0],e2))==0
    rhs=sum(abs2(dot(vs[0],v))*abs2(dot(e2,v)) for v in vs[1:])
    assert rhs==8
    assert cycle(gram(vs),(0,1,2))==-6
    # At finite powers the spectral obstruction eventually becomes a moment violation.
    P=ident(3); violation=None
    for k in range(2,100):
        lhs=q(vs[0],mm(mm(P,W),W)); rhs=sum(abs2(dot(vs[0],v))*q(v,P) for v in vs[1:])
        if lhs<rhs:
            violation=k; break
        P=mm(P,W)
    assert violation is not None
    print(f'PASS {checked} exact moment/Jensen comparisons; {accepted} exhaustively cycle-positive complex fixtures; rank-three spectral obstruction gives finite-power violation k={violation}')
if __name__=='__main__': main()
