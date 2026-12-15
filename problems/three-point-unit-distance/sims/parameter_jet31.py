#!/usr/bin/env python3
"""Exact finite polynomial-jet and section-elimination checks (Agent 31)."""
from fractions import Fraction as F
from collections import defaultdict, Counter
from itertools import product
from math import comb
from halfspace_depth31 import arcs, direction, dot, norm2, sub, add, scale, pencil_circle, valid_circle

Z=(0,0,0)
def clean(P): return {e:F(a) for e,a in P.items() if a}
def constant(a): return clean({Z:a})
def var(i):
    e=[0,0,0]
    e[i]=1
    return {tuple(e):F(1)}
def pa(A,B):
    C=A.copy()
    for e,a in B.items(): C[e]=C.get(e,0)+a
    return clean(C)
def ps(A,a): return clean({e:a*v for e,v in A.items()})
def pm(A,B):
    C=defaultdict(F)
    for e,a in A.items():
        for f,b in B.items(): C[tuple(x+y for x,y in zip(e,f))]+=a*b
    return clean(C)
def pp(A,k):
    B=constant(1)
    for _ in range(k): B=pm(B,A)
    return B
def deg(A): return max((sum(e) for e in A),default=-1)
def ev(A,x):
    return sum(a*x[0]**e[0]*x[1]**e[1]*x[2]**e[2] for e,a in A.items())
def deriv(A,i):
    B={}
    for e,a in A.items():
        if e[i]:
            f=list(e)
            f[i]-=1
            B[tuple(f)]=a*e[i]
    return clean(B)
def derivative_levels(A):
    L=[[A]]
    for k in range(1,deg(A)+1):
        next={}
        for B in L[-1]:
            for i in range(3):
                C=deriv(B,i)
                if C: next[tuple(sorted(C.items()))]=C
        L.append(list(next.values()))
    return L

def restricted_nonzero(A,c,v):
    # A polynomial of degree D is zero on this line iff D+1
    # distinct rational samples vanish.
    return any(ev(A,add(c,scale(v,F(t)))) for t in range(deg(A)+1))
def check_jet(P,C,A):
    C=sorted(set(C))
    assert A and all(ev(A,c)==0 for c in C)
    L=derivative_levels(A)
    nu={}
    grad={}
    for c in C:
        nu[c]=next(k for k,ds in enumerate(L) if any(ev(B,c) for B in ds))
        assert nu[c]>=1
        g=next(B for B in L[nu[c]-1] if any(ev(deriv(B,i),c) for i in range(3)))
        assert ev(g,c)==0
        grad[c]=tuple(ev(deriv(g,i),c) for i in range(3))
    mark=defaultdict(list)
    for c in C:
        for pq in arcs(c,P): mark[pq].append(c)
    deleted=Counter()
    survivors=0
    exact=0
    lambdas=Counter()
    for pq,cs in mark.items():
        v=direction(pq)
        lam=next(k for k,ds in enumerate(L) if any(restricted_nonzero(B,cs[0],v) for B in ds))
        lambdas[lam]+=1
        H=next(B for B in L[lam] if restricted_nonzero(B,cs[0],v))
        live=[]
        for c in cs:
            assert lam<=nu[c]
            if lam==nu[c]:
                assert dot(grad[c],v)==0
                deleted[c]+=1
                continue
            live.append(c)
            assert ev(H,c)==0
            exact+=nu[c]-lam
        assert sum(nu[c]-lam for c in live)<=deg(A)-lam
        assert len(live)<=deg(A)
        survivors+=len(live)
    assert all(v<=2 for v in deleted.values())
    assert sum(deleted.values())<=2*len(C)
    return len(C),sum(len(cs) for cs in mark.values()),sum(deleted.values()),survivors,exact,dict(lambdas)

X,Y,W=var(0),var(1),var(2)
ONE=constant(1)
def main_jets():
    grid=[(F(x),F(y)) for x in range(-4,5) for y in range(-4,5)]
    # Repeated component x=0, intersecting planes w=-1 and y=0.
    A=pm(pm(pp(X,2),Y),pa(W,ONE))
    C=[]
    for a in [(F(t),F(0)) for t in range(-3,4)]+[(F(0),F(t)) for t in range(-3,4)]:
        for r in {norm2(sub(p,a)) for p in grid if p!=a}:
            C.append(a+(norm2(a)-r,))
    C+= [(F(x),F(y),F(-1)) for x in range(-3,4) for y in range(-3,4)]
    p,q=(F(-1),F(0)),(F(1),F(0))
    C+= [pencil_circle(p,q,F(t,2)) for t in range(-8,9)]
    result=check_jet(grid,C,A)
    assert result[2]>0 and max(result[-1])>=2
    print("repeated crossing-plane jets",result,flush=True)
    # A ruled nonsingular quadratic surface.
    B=pa(pa(W,ONE),ps(pm(X,Y),-1))
    C=[(F(x),F(y),F(x*y-1)) for x in range(-4,5) for y in range(-4,5)]
    print("ruled quadratic jets",check_jet(grid,C,B),flush=True)
    # Singular cone, including the vertex and several generator lines.
    D=pa(pa(pp(X,2),pp(Y,2)),ps(pp(pa(W,constant(2)),2),-1))
    C=[]
    for x,y,r in [(1,0,1),(0,1,1),(3,4,5),(4,3,5),(1,0,-1),(0,1,-1)]:
        for t in range(-3,4):
            c=(F(t*x),F(t*y),F(t*r-2))
            if valid_circle(c): C.append(c)
    C.append((F(0),F(0),F(-2)))
    print("singular cone jets",check_jet(grid,C,D),flush=True)
    # Polynomial with high multiplicity along every component.
    print("thick cone jets",check_jet(grid,C,pp(D,3)),flush=True)

def substitute_plane(A):
    T=pa(pa(pa(W,ps(pp(X,2),-1)),ps(pp(Y,2),-1)),ONE)
    E,O={},{}
    for (i,j,k),a in A.items():
        M=ps(pm(pm(pp(X,i),pp(Y,j)),pp(T,k//2)),a)
        if k%2: O=pa(O,M)
        else: E=pa(E,M)
    return pa(pp(E,2),ps(pm(T,pp(O,2)),-1))

def eval_univariate(H,t): return sum(a*t**i for i,a in enumerate(H))
def rem_quadratic(H,N,B,C):
    # reduce using N t^2+B t+C=0
    H=list(H)
    for i in range(len(H)-1,1,-1):
        a=H[i]/N
        H[i-1]-=a*B
        H[i-2]-=a*C
        H[i]=0
    H+= [F(0)]*max(0,2-len(H))
    return H[0],H[1]

def main_elimination():
    polys=[pm(pa(W,ps(X,-1)),pa(Y,ONE)),
           pa(pa(pp(X,2),pp(Y,2)),ps(pp(W,2),-1)),
           pm(pp(pa(X,W),2),pa(W,constant(3))),
           pp(W,4)]
    centers=[tuple(map(F,b)) for b in product(range(-2,3),repeat=3)]
    pcount=scount=0
    for A in polys:
        G=substitute_plane(A)
        assert G and deg(G)<=2*deg(A)
        for b in centers:
            u=b[:2]
            c=u+(norm2(b)-1,)
            assert ev(G,c)==ev(A,b)*ev(A,(b[0],b[1],-b[2]))
            if ev(A,b)==0: assert ev(G,c)==0
            pcount+=1
        for R in [F(1,2),F(1),F(3,2),F(2)]:
            for b in centers:
                if not any(b): continue
                alpha=(R*R+norm2(b)-1)/(2*R)
                ell=alpha-b[2]
                if not ell: continue
                u=(b[0]/ell,b[1]/ell)
                w=(b[2]+alpha)/ell
                v=u+((w-1)/2,)
                assert scale(v,ell)==b
                N=norm2(v)
                assert N and N*ell*ell-R*(w+1)*ell+R*R-1==0
                H=[F(0)]*(deg(A)+1)
                for e,a in A.items():
                    H[sum(e)]+=a*v[0]**e[0]*v[1]**e[1]*v[2]**e[2]
                assert eval_univariate(H,ell)==ev(A,b)
                if R==1:
                    assert ell==(w+1)/N
                    assert N**deg(A)*ev(A,scale(v,(w+1)/N))==N**deg(A)*ev(A,b)
                else:
                    other=(R*R-1)/(N*ell)
                    assert ell+other==R*(w+1)/N
                    a0,a1=rem_quadratic(H,N,-R*(w+1),R*R-1)
                    value=N*a0*a0+R*(w+1)*a0*a1+(R*R-1)*a1*a1
                    assert value==N*ev(A,b)*ev(A,scale(v,other))
                    if ev(A,b)==0: assert value==0
                scount+=1
    print("PASS exact plane/sphere algebraic elimination",pcount,scount,flush=True)

if __name__=="__main__":
    main_jets()
    main_elimination()
