"""Finite exact tests of the general short-axis residual bound.
The analytic proof depends on Lindsey's edge-isoperimetric theorem.
"""
from itertools import combinations_with_replacement, product
from math import prod

def greedy(dims,j):
    z=1
    for d in sorted(dims,reverse=True):
        a=min(d-1,j); z*=a+1; j-=a
    assert j==0
    return z

def edge_profile(ds):
    E=[0]
    for i in range(prod(ds)):
        v=i; e=0
        for d in ds:e+=v%d;v//=d
        E.append(E[-1]+e)
    return E

def test_profiles():
    cases=0
    for t in range(1,6):
        for ds in combinations_with_replacement(range(2,7),t):
            ds=tuple(reversed(ds)); N=prod(ds); Delta=sum(d-1 for d in ds)
            if N>1300:continue
            E=edge_profile(ds)
            for h in range(max(ds)+1,max(ds)+5):
                for sat in [(),(h+1,), (2*h,h+1)]:
                    # exact scaled perspective W(z)=z phi(2E(z)/z), no fractions needed.
                    A=prod(sat);D=sum(n-1 for n in sat)+h-1
                    Fs=[greedy((*sat,h+1),max(D-d,0)) for d in range(Delta+2)]
                    W=[0]
                    for z in range(1,N+1):
                        k,t0=divmod(2*E[z],z)
                        W.append((z-t0)*Fs[k]+t0*Fs[k+1])
                    assert min(W[2:])==A*2*(h-1),(ds,h,sat)
                    for r in range(1,h):
                        j=h-r
                        if j>Delta:continue
                        F=greedy(ds,j);Q=greedy((*ds,r),h-1)
                        assert min(W[F:])==A*Q,(ds,h,r,sat,F,Q,min(W[F:]),A)
                        assert min(j*i-2*E[i] for i in range(1,F))>=j,(ds,h,r)
                        cases+=1
    return cases

def test_supports():
    cases=0
    for ds in [(2,2),(3,2),(4,2),(3,3),(2,2,2),(3,2,2),(2,2,2,2)]:
        verts=list(product(*map(range,ds)));N=len(verts)
        nbr=[sum(1<<j for j,y in enumerate(verts) if sum(a!=b for a,b in zip(x,y))==1) for x in verts]
        Delta=sum(d-1 for d in ds)
        for h in range(max(ds)+1,max(ds)+4):
            for sat in [(),(h+1,)]:
                A=prod(sat);D=sum(n-1 for n in sat)+h-1
                Fs=[greedy((*sat,h+1),max(D-d,0)) for d in range(Delta+1)]
                for U in range(1,1<<N):
                    if U.bit_count()<2:continue
                    ds0=[(nbr[i]&U).bit_count() for i in range(N) if U>>i&1]
                    if 0 in ds0:continue
                    W=[Fs[d] for d in ds0]
                    assert sum(W)>=A*(2*h-2)
                    for r in range(1,h-1):
                        j=h-r;den=h+r
                        if j>Delta:assert all(w>A*r for w in W);continue
                        Q=greedy((*ds,r),h-1)
                        assert sum(w*(Q if w>A*r else den) for w in W)>=A*Q*den,(ds,U,h,r,W,Q,A)
                        cases+=1
    return cases
if __name__=='__main__':
    print('Exact lexicographic perspective checks:',test_profiles())
    print('Exact support charge checks:',test_supports())
