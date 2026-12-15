#!/usr/bin/env python3
"""Exact finite checks of projective lattice direction capacities and 5/4 lower fixtures."""
from fractions import Fraction as F
from collections import defaultdict, Counter
from itertools import product, combinations
from math import gcd, lcm, isqrt
from halfspace_depth31 import dot, cross, sub, add, scale, norm2, circle_eval, valid_circle

def mv(M,x): return tuple(dot(row,x) for row in M)
def transpose(M): return tuple(zip(*M))
def primitive(v):
    d=lcm(*(x.denominator for x in map(F,v)))
    a=tuple(int(F(x)*d) for x in v)
    g=gcd(*a)
    assert g
    a=tuple(x//g for x in a)
    return a if next(x for x in a if x)>0 else tuple(-x for x in a)
def finite(c,M):
    h=mv(M,c+(F(1),))
    if not h[-1]: return None
    d=scale(h[:3],1/h[-1])
    return d if valid_circle(d) else None
def h_p(p): return (2*p[0],2*p[1],F(-1),-norm2(p))
def quad(h): return h[0]**2+h[1]**2-4*h[2]*h[3]

ID=tuple(tuple(F(i==j) for j in range(4)) for i in range(4))
INV=((F(1),F(0),F(0),F(0)),(F(0),F(1),F(0),F(0)),
     (F(0),F(0),F(0),F(1)),(F(0),F(0),F(1),F(0)))
AFF=((F(1),F(1,2),F(0),F(1)),(F(0),F(1),F(1,3),F(0)),
     (F(1,4),F(0),F(1),F(-1)),(F(0),F(0),F(0),F(1)))
PROJ=((F(1),F(0),F(0),F(0)),(F(0),F(1),F(0),F(0)),
      (F(0),F(0),F(1),F(0)),(F(1,7),F(-1,11),F(1,13),F(1)))
def inv_matrix(M):
    A=[list(map(F,row))+list(ID[i]) for i,row in enumerate(M)]
    for i in range(4):
        k=next(j for j in range(i,4) if A[j][i])
        A[i],A[k]=A[k],A[i]
        t=A[i][i]
        A[i]=[x/t for x in A[i]]
        for j in range(4):
            if i==j: continue
            t=A[j][i]
            A[j]=[x-t*y for x,y in zip(A[j],A[i])]
    return tuple(tuple(row[4:]) for row in A)

def direction_checks(M,P,Q=2):
    X=[tuple(map(F,x)) for x in product(range(-Q,Q+1),repeat=3)]
    circles={x:c for x in X if (c:=finite(x,M)) is not None}
    assert len(set(circles.values()))==len(circles)
    b=len(circles)
    normals=defaultdict(list)
    plane={}
    counts={}
    invMT=transpose(inv_matrix(M))
    incident=0
    for p in P:
        h=h_p(p)
        assert quad(h)==0
        g=mv(transpose(M),h)
        assert mv(invMT,g)==h
        L=[x for x,c in circles.items() if circle_eval(c,p)==0]
        assert all((dot(g,x+(F(1),))==0)==(circle_eval(c,p)==0) for x,c in circles.items())
        counts[p]=len(L)
        incident+=len(L)
        plane[p]=g
        if not any(g[:3]):
            assert not L
            continue
        n=primitive(g[:3])
        normals[n].append(p)
        if L:
            k=dot(n,L[0])
            assert k.denominator==1
            H=tuple(map(F,n))+(-k,)
            assert quad(mv(invMT,H))==0
            assert all(dot(n,x)==k for x in L)
        if M==ID and L:
            D=lcm(p[0].denominator,p[1].denominator)
            A,B=int(p[0]*D),int(p[1]*D)
            assert gcd(A,B,D)==1 and (A*A+B*B)%D==0
        if len(L)>=2:
            v=primitive(sub(L[1],L[0]))
            assert dot(g[:3],v)==0
    assert all(len(L)<=2 for L in normals.values())
    dirs={primitive(v) for v in product(range(-2,3),repeat=3) if any(v)}
    for v in dirs:
        P0=[p for p,g in plane.items() if dot(g[:3],v)==0]
        # An infinity-plane H_p has no incidences and does not affect the capacity.
        assert sum(counts[p] for p in P0)<=2*b
        locus=mv(M,tuple(map(F,v))+(F(0),))
        for p in P0: assert dot(h_p(p),locus)==0
        assert all(sum(circle_eval(c,p)==0 for p in P0)<=2 for c in circles.values())
    return len(P),b,incident,len(dirs),max(map(len,normals.values()),default=0)

def short_direction_checks():
    for L in [(1,2,7),(2,3,5),(3,3,3)]:
        for t in [F(1,5),F(1,3),F(1,2),F(1)]:
            candidates=set()
            for v in product(*(range(-int(t*a),int(t*a)+1) for a in L)):
                if not any(v) or gcd(*v)!=1: continue
                if sum((F(x,a))**2 for x,a in zip(v,L))<=t*t:
                    candidates.add(primitive(v))
            bound=3+4*t*t*sum(L[i]*L[j] for i,j in combinations(range(3),2))+8*t**3*L[0]*L[1]*L[2]
            assert len(candidates)<=bound
    print("PASS exact scaled short-direction counts",flush=True)

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0: n//=p; e+=1
            yield p,e
        p+=1
    if n>1: yield n,1
def squarefree_part(n):
    s=d=1
    for p,e in prime_factors(n):
        s*=p**(e//2)
        d*=p**(e%2)
    assert s*s*d==n and d>1
    return s,d

def congruence_checks():
    total=0
    for A,B,C in [(1,0,1),(1,1,2),(2,1,3),(3,2,5)]:
        Delta=B*B-4*A*C
        assert Delta<0
        for D in range(1,70):
            count=sum(gcd(a,b,D)==1 and (A*a*a+B*a*b+C*b*b)%D==0
                      for a in range(D) for b in range(D))
            local=1
            for p,e in prime_factors(D):
                N=p**e
                q=sum(gcd(a,b,N)==1 and (A*a*a+B*a*b+C*b*b)%N==0
                      for a in range(N) for b in range(N))
                if (2*A*C*Delta)%p: assert q<=2*N
                local*=q
            assert count==local
            total+=count
    print("PASS primitive definite-binary congruences",total,flush=True)

def p_eval(p,c):
    x0,x1,y0,y1,d=p
    u,v,w=c
    return (x0*x0+y0*y0+d*(x1*x1+y1*y1)-2*u*x0-2*v*y0+w,
            2*(x0*x1+y0*y1-u*x1-v*y1))
def irrational_basepoints(c,v):
    a,b,k=v
    u,w0,w=c  # u is horizontal x-center; w0 is horizontal y-center.
    A=a*a+b*b
    r=(-b,a)
    ur=u*r[0]+w0*r[1]
    D=4*ur*ur+4*k*(u*a+w0*b)-4*A*w-k*k
    assert D>0 and D%4==3 and isqrt(D)**2!=D
    s,d=squarefree_part(D)
    t0=F(ur,A)
    p0=(F(k*a,2*A),F(k*b,2*A))
    for sign in (-1,1):
        t1=F(sign*s,2*A)
        p=(p0[0]+r[0]*t0,r[0]*t1,p0[1]+r[1]*t0,r[1]*t1,d)
        assert p_eval(p,c)==(0,0)
        x0,x1,y0,y1,_=p
        assert 2*a*x0+2*b*y0==k and 2*a*x1+2*b*y1==0
        # The two rational equations for an integer parameter difference
        # define the single radical-axis pencil direction.
        normal0=(2*x0,2*y0,F(-1))
        normal1=(2*x1,2*y1,F(0))
        assert primitive(cross(normal0,normal1))==primitive(v)
        yield p

def lower_checks():
    Q,M=64,3
    S=list(product(range(-Q//2,-Q//4+1),range(Q//4,Q//2+1),range(-Q//4,Q//4+1)))
    vs=[v for v in product(range((M+1)//2,M+1),repeat=3) if gcd(v[0],v[1])==1 and v[2]%2]
    all_points=set()
    all_lines=0
    incidence=0
    for v in vs:
        reps={}
        for c in S:
            key=cross(c,v)
            reps.setdefault(key,c)
        # Exact full line count, with deterministic subsampling of basepoints
        # to keep the finite regression inexpensive.
        assert len(reps)* (1+4*Q//M)>=len(S)
        all_lines+=len(reps)
        sample=sorted(reps.values())[::max(1,len(reps)//1000)]
        for c in sample:
            pts=list(irrational_basepoints(c,v))
            assert len(set(pts))==2
            for p in pts:
                assert p not in all_points
                all_points.add(p)
                for j in range(-Q//(16*M)+1,Q//(16*M)+1):
                    C=add(c,scale(v,j))
                    assert all(abs(x)<=Q for x in C) and valid_circle(C)
                    assert p_eval(p,C)==(0,0)
                    incidence+=1
    print("PASS exact irrational-basepoint construction",len(vs),all_lines,len(all_points),incidence,flush=True)

def main():
    P=[(F(x,2),F(y,2)) for x in range(-6,7) for y in range(-6,7)]
    for i,M in enumerate([ID,INV,AFF,PROJ]):
        X=P
        if M==INV:
            X=[scale(p,1/norm2(p)) for p in P if any(p)]
        result=direction_checks(M,X)
        print("projective lattice chart",i,result,flush=True)
    short_direction_checks()
    congruence_checks()
    lower_checks()

if __name__=="__main__": main()
