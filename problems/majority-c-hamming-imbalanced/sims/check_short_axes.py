"""Finite arithmetic verification of the short-axis charge inequalities.
No external packages. The proof uses Lindsey's theorem, not this check.
"""
from itertools import combinations_with_replacement, product
from math import prod

def greedy(dims,j):
    z=1
    for d in sorted(dims,reverse=True):
        a=min(d-1,j); z*=a+1; j-=a
    assert j==0
    return z

def edges_profile(dims):
    # Coordinates are ordered by fastest-varying first, largest size first.
    profile=[0]
    for i in range(prod(dims)):
        v=i; e=0
        for d in dims:
            e+=v%d; v//=d
        profile.append(profile[-1]+e)
    return profile

def test_profiles():
    cases=0
    for t in range(1,6):
        for ds in combinations_with_replacement(range(2,8),t):
            ds=tuple(reversed(ds)); N=prod(ds); D=sum(d-1 for d in ds)
            if N>5000: continue
            E=edges_profile(ds)
            for h in range(max(D+1,ds[0]+1),D+8):
                f=[h*i-2*e for i,e in enumerate(E)]
                assert min(f[2:])>=2*h-2,(ds,h)
                for r in range(1,h):
                    j=h-r
                    if j>D:continue
                    F=greedy(ds,j);Q=greedy((*ds,r),h-1)
                    assert min(f[F:])==Q,(ds,h,r,F,Q,min(f[F:]))
                    assert min(j*i-2*E[i] for i in range(1,F))>=j,(ds,h,r)
                    if ds[0]==2: assert Q==r*2**j,(ds,h,r,Q)
                    cases+=1
    return cases

def test_supports():
    cases=0
    for ds in [(2,2),(3,2),(4,2),(3,3),(2,2,2),(3,2,2),(2,2,2,2)]:
        verts=list(product(*map(range,ds))); N=len(verts)
        nbr=[sum(1<<j for j,y in enumerate(verts) if sum(a!=b for a,b in zip(x,y))==1) for x in verts]
        D=sum(d-1 for d in ds)
        for U in range(1,1<<N):
            if U.bit_count()<2: continue
            members=[i for i in range(N) if U>>i&1]
            degs=[(nbr[i]&U).bit_count() for i in members]
            if 0 in degs: continue
            for h in range(max(D+1,max(ds)+1),D+4):
                weights=[h-d for d in degs]
                assert sum(weights)>=2*h-2
                for r in range(1,h-1):
                    j=h-r;den=h+r
                    if j>D:assert all(w>r for w in weights);continue
                    Q=greedy((*ds,r),h-1)
                    # Worst assignment puts every eligible vertex in zero-loss layer.
                    assert sum(w*(Q if w>r else den) for w in weights)>=Q*den,(ds,U,h,r,weights,Q)
                    cases+=1
    return cases
if __name__=='__main__':
    print('Lexicographic profile checks:',test_profiles())
    print('Support charge checks:',test_supports())
