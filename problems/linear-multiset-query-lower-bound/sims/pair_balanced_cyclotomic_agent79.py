#!/usr/bin/env python3
"""Literal deck and exact adaptive decoder for pair-balanced one-arm cycles.
Requires Python 3 and SymPy. No finite check is used as a proof premise.
"""
from collections import Counter
from itertools import product
import random
import sympy as sp
from sympy.polys.domains import QQ
z, y = sp.symbols('z y')

def poly(a):
    return sp.Poly.from_list(list(reversed(a)), z, domain=QQ)

def deck(a):
    r = len(a); w = [b for v in a for b in (v, 1-v)]
    d = [Counter() for _ in range(2*r+4)]
    d[1].update([0,1]); d[2][1] += 1  # detached arm
    for k,c in enumerate((0,1,1),1): d[2*r+k][r+c] += 1
    for i in range(2*r):
        c=0
        for j in range(i,2*r):
            c += w[j]; l=j-i+1
            d[l][c] += 1
            for k,b in enumerate((0,1,1),1):
                d[2*r-l+k][r-c+b] += 1
    return d

def moments(a):
    r=len(a)
    H=[sum(a[r-j:])-sum(a[:j]) for j in range(r+1)]
    M=[sum(a[i]!=a[i+j] for i in range(r-j)) for j in range(r+1)]
    return H,M

def even(d,b,j):
    low=d[2*j][j-1]-b[2*j][j-1]
    high=d[2*j][j+1]-b[2*j][j+1]
    assert (low-high)%2==0
    h=(low-high)//2
    return h,2*high+h

def odd(d,b,j):
    low=d[2*j+1][j-1]-b[2*j+1][j-1]
    high=d[2*j+1][j+1]-b[2*j+1][j+1]
    return low-high,low+high

def initial(d,b,r):
    N=r+1; m=r//2; H=[None]*(r+1); H[0]=H[r]=0
    js=list(range(1,m+2)) if r%2 else [N-t for t in range(1,m+1)]
    us={}
    for j in js:
        h,u=even(d,b,j); H[j-1]=H[r-j+1]=h; us[j]=u
    assert all(v is not None for v in H)
    C=[None]*N; C[0]=r
    for j,u in us.items(): C[j]=C[N-j]=r-1-2*(u-H[j])
    assert all(v is not None for v in C)
    A=[H[i]-H[i+1] for i in range(r)]
    # T*T^R = S^2-A^2; T*T^R mod (z^N-1) is rotated cyclic autocorrelation.
    Q=poly([-1]+[0]*(N-1)+[1]); ap=poly(A)
    W=(poly(C)*poly([0]*(r-1)+[1])+ap**2).rem(Q)
    return A,W,len(js)

def root_space(W,N):
    Q=poly([-1]+[0]*(N-1)+[1]); cols=[]
    for k in sp.divisors(N):
        f=sp.Poly(sp.cyclotomic_poly(k,z),z,domain=QQ); u=W.rem(f)
        if u.is_zero: continue
        K=QQ.algebraic_field(sp.CRootOf(f,0)); w=K(u.all_coeffs())
        F=sp.Poly.from_dict({(2,):K.one,(0,):-w},y,domain=K)
        fac=F.factor_list()[1][0][0]; assert fac.degree()==1
        v=sp.Poly.from_list((-fac.rep.to_list()[-1]).to_list(),z,domain=QQ)
        assert (v*v-u).rem(f).is_zero
        g=Q.exquo(f); t=(v*g*sp.invert(g,f)).rem(Q)
        cols.append(sp.Matrix([t.nth(i) for i in range(N)]))
    return sp.Matrix.hstack(*cols) if cols else sp.zeros(N,0)

def decode(d,b,r,space=None):
    A,W,q=initial(d,b,r); N=r+1; mid=(r-1)//2
    supp=[i for i in range(r) if A[i]==0]
    if not supp: return tuple((v+1)//2 for v in A),q,0
    h=supp[0]; V=root_space(W,N) if space is None else space
    k=V.cols; assert k>=1
    # Maintain affine coefficient space; fix all known zero positions and first sign.
    rows=[V.row(i) for i in range(N) if i==r or A[i]!=0]+[V.row(h)]
    vals=[0]*(len(rows)-1)+[1]
    extra=0
    while True:
        B=sp.Matrix.vstack(*rows); rhs=sp.Matrix(vals)
        sol,params=B.gauss_jordan_solve(rhs)
        sol0=sol.subs({v:0 for v in params}); fixed=V*sol0
        dirs=B.nullspace(); i=next((i for i in range(h+1,mid+1) if any((V.row(i)*v)[0] for v in dirs)),None)
        if i is None:
            S=list(fixed[:r]); assert all(S[j]==S[r-1-j] for j in range(r))
            assert all(v in (-1,0,1) for v in S)
            return tuple(int((S[j]+A[j]+1)/2) for j in range(r)),q+extra,k
        t=h+i; j=t+1; l=r-j
        assert 1<=j<r
        _,ms=odd(d,b,j)
        cs=(r-l)+(r-l-1)-2*ms
        aa=poly(A)**2
        target=cs+aa.nth(t)+aa.nth(t-1)
        # S_h=1 and all coefficients before i fixed; truncate unknowns.
        prefix=poly([fixed[v] if v<i else 0 for v in range(r)])**2
        value=(target-prefix.nth(t)-prefix.nth(t-1))/2
        assert value in (-1,1)
        rows.append(V.row(i)); vals.append(value); extra+=1
        assert extra<=k-1

def canon(a):
    return min(tuple(a),tuple(1-v for v in reversed(a)))

def main():
    rng=random.Random(79); literal=decoded=0; maxextra=0; cache={}
    for r in range(2,15):
        b=deck([0]*r)
        # all small cases, seeded larger sample
        cases=list(product((0,1),repeat=r)) if r<=8 else [tuple(rng.randrange(2) for _ in range(r)) for _ in range(32)]
        for a in cases:
            d=deck(a); H,M=moments(a)
            for j in range(1,r+1):
                assert even(d,b,j)==(H[j-1],M[j]+M[r+1-j]+H[j]); literal+=1
            for j in range(1,r):
                l=r-j; assert odd(d,b,j)==(H[l]+H[l+1],M[l]+M[l+1]); literal+=1
            A,W,q=initial(d,b,r); key=(r,tuple(W.all_coeffs()))
            if key not in cache:cache[key]=root_space(W,r+1)
            out,budget,k=decode(d,b,r,cache[key]); assert canon(out)==canon(a)
            assert budget<=(r+1)//2+max(0,k-1); maxextra=max(maxextra,budget-q); decoded+=1
    print('PASS',literal,'literal query identities;',decoded,'exact adaptive decodes;',len(cache),'cyclotomic root spaces; max extra',maxextra)
if __name__=='__main__':main()
