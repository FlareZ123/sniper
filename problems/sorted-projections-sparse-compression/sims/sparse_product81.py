"""Exact diagnostics for the tensor-switching theorem, not a proof of real separation.
Run: python3 sparse_product81.py
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb

GADGETS = {
    3: (((0,0),(1,1),(2,-1)), ((0,1),(1,-1),(2,0))),
    4: (((0,0),(1,1),(2,-3),(3,-2)), ((0,1),(2,0),(1,-2),(3,-3))),
}

def indicator(k, inds, weights=None):
    d = [0]*k
    for i,w in zip(inds, weights or [1]*len(inds)):
        d[i]=w
    return tuple(d)

def signed_project(mu, d):
    ans = Counter()
    for x,w in mu.items():
        ans[sum(a*b for a,b in zip(x,d))] += w
    return {x:w for x,w in ans.items() if w}

def local(q,k):
    basis = [indicator(k,[i]) for i in range(k)]
    if q==1:
        return [(0,)*k], basis, [{(0,)*k:1,t:-1} for t in basis]
    if q==2:
        targets = [indicator(k,[i,j]) for i,j in combinations(range(k),2)]
        witnesses=[]
        for i,j in combinations(range(k),2):
            x=indicator(k,[i,j]); y=indicator(k,[i,j],[1,-1])
            witnesses.append({x:1,tuple(-u for u in x):1,y:-1,tuple(-u for u in y):-1})
        return basis, targets, witnesses
    a=k-2; A=range(a); B=range(a,k)
    assert a>=q-1
    target_indices = [(*I,l) for I in combinations(A,q-1) for l in B]
    targets = [indicator(k,I) for I in target_indices]
    safe=set(basis)
    # Finite pure test grids: degree q-1 polynomial unisolvence is checked below.
    for block in (A,B):
        for inds in combinations(block,1):
            safe.add(indicator(k,inds))
        for size in range(2,min(len(block),q-1)+1):
            for inds in combinations(block,size):
                for coeffs in product(range(1,q),repeat=size):
                    safe.add(indicator(k,inds,coeffs))
    for size in range(2,q+1):
        for inds in combinations(range(k),size):
            if any(i<a for i in inds) and any(i>=a for i in inds):
                safe.add(indicator(k,inds))
    if q==4:
        for i in A:
            for l in B:
                safe.add(indicator(k,[i,l],[2,1]))
    safe.add((1,)*a+(q-1,)*(k-a))
    safe.difference_update(targets)
    witnesses=[]
    for inds in target_indices:
        def lift(p):
            d=[0]*k
            for i in inds[:-1]: d[i]=p[0]
            d[inds[-1]]=p[1]
            return tuple(d)
        X,Y=GADGETS[q]
        mu={lift(x):1 for x in X}; mu.update({lift(y):-1 for y in Y})
        assert len(mu)==2*q
        witnesses.append(mu)
    return sorted(safe),targets,witnesses

def monomials(k,degree):
    return list(combinations_with_replacement(range(k),degree))

def combinations_with_replacement(seq,r):
    from itertools import combinations_with_replacement as cwr
    return cwr(seq,r)

def rank_mod(rows,p=1000003):
    pivots={}
    for row in rows:
        row=[x%p for x in row]
        for j in sorted(pivots):
            c=row[j]
            if c:
                row=[(x-c*y)%p for x,y in zip(row,pivots[j])]
        for j,x in enumerate(row):
            if x:
                pivots[j]=[y*pow(x,-1,p)%p for y in row]; break
    return len(pivots)

def mul(values):
    ans=1
    for x in values: ans*=x
    return ans

def tensor(a,b):
    return {x+y:w*z for x,w in a.items() for y,z in b.items()}

def check_local(q,k):
    safe,targets,witnesses=local(q,k)
    mon=monomials(k,q-1)
    rows=([mul(d[i] for i in I) for I in mon] for d in safe)
    assert rank_mod(rows)==comb(k+q-2,q-1)
    count=0
    for i,mu in enumerate(witnesses):
        assert sum(w>0 for w in mu.values())==q
        assert sum(w<0 for w in mu.values())==q
        for d in safe:
            assert not signed_project(mu,d); count+=1
        for j,d in enumerate(targets):
            assert bool(signed_project(mu,d))==(i==j); count+=1
    return (safe,targets,witnesses),count

def check_product(left,right):
    S,T,W=left; S2,T2,W2=right
    count=0
    # Representative safe mixed directions and all target tuple groups.
    for i,mu in enumerate(W):
        for j,nu in enumerate(W2):
            m=tensor(mu,nu)
            assert len(m)==len(mu)*len(nu)
            assert sum(w>0 for w in m.values())==len(m)//2
            for s in S:
                assert not signed_project(m,s+T2[j]); count+=1
            for s in S2:
                assert not signed_project(m,T[i]+s); count+=1
            for i2,t in enumerate(T):
                for j2,t2 in enumerate(T2):
                    # Generic scalings guarantee some direction distinguishes the true group;
                    # a wrong group must vanish for every scaling. Enumerate 3 choices.
                    result=[]
                    for c in (1,3,7):
                        result.append(bool(signed_project(m,t+tuple(c*x for x in t2))))
                        count+=1
                    assert any(result)==(i==i2 and j==j2)
    return count

def main():
    cases={}; local_count=0
    for q,k in [(1,3),(2,4),(3,5),(4,6)]:
        cases[q],count=check_local(q,k); local_count+=count
        print('local',q,k,'targets',len(cases[q][1]),'exact checks',count)
    pc=0
    for a,b in [(1,3),(1,4),(2,3),(2,4),(3,3),(3,4),(4,4)]:
        c=check_product(cases[a],cases[b]); pc+=c
        print('product',a,b,'N',2*a*b,'exact checks',c)
    br=sorted([Fraction(3**v,2**((3**v).bit_length()-1)) for v in range(7)])+[Fraction(2)]
    assert all(8*y<=9*x for x,y in zip(br,br[1:]))
    assert all(2**(5*v+25-s)>3**(4*v+8) for v in range(7) for s in range(3))
    for n in range(2**14,2**17):
        h=n.bit_length()-1
        opts=[]
        for v in range(7):
            u=h-((3**v).bit_length()-1)
            N=2**u*3**v
            if N<=n and 8*n<9*N:
                a=u+1-v; r,s=divmod(a,3)
                E=4*r+s+3*v
                assert a>=0 and 2**(3*(E+3))>n**4
                opts.append(E)
        assert opts
    print('PASS',local_count,'local and',pc,'product projection checks; 114688 integer band cases')
if __name__=='__main__': main()
