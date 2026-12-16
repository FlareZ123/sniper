#!/usr/bin/env python3
"""Exact finite diagnostics for full-height covers and neutralized block induction.
All computations are integers; no random search is needed for the listed tests.
"""
from itertools import product
from math import comb
from functools import lru_cache


def row_space(p, j, heights):
    q = p**j
    return list(product(*(range(0,q,p**max(0,j-h)) for h in heights)))


def detzero(x,y,q):
    return all((x[i]*y[k]-x[k]*y[i])%q==0
               for i in range(len(x)) for k in range(i))


def exact_filter_checks(p,j):
    q=p**j
    K=list(product(range(q),repeat=p))
    by0=[[] for _ in range(q)]
    for k in K:
        by0[k[0]].append(k)
    mat=[[[comb(a,i-h)%q if i>=h else 0 for h in range(p)]
          for i in range(p)] for a in range(q)]
    def apply(A,k):
        return tuple(sum(a*b for a,b in zip(row,k))%q for row in A)
    D=[[[ (A[i][h]-(i==h))%q for h in range(p)] for i in range(p)] for A in mat]
    checks=0
    for h1,h2 in sorted(set([(j,j),(max(1,j-1),j),(1,1)])):
        roots={}
        for h in set([h1,h2]):
            n=p**h
            for a in range(0,q,p**max(0,j-h)):
                norm=[[sum(mat[(a*i)%q][r][c] for i in range(n))%q for c in range(p)] for r in range(p)]
                for b in range(0,q,p**max(0,j-h)):
                    roots[h,a,b]=[k for k in by0[b] if not any(apply(norm,k))]
        for a1,a2 in row_space(p,j,[h1,h2]):
            for b1,b2 in row_space(p,j,[h1,h2]):
                L={apply(D[a2],k) for k in roots[h1,a1,b1]}
                R={apply(D[a1],k) for k in roots[h2,a2,b2]}
                literal=bool(L&R)
                pred=detzero((a1,a2),(b1,b2),q) and (not (a1%p or a2%p) or not (b1%p or b2%p))
                assert literal==pred,(p,j,h1,h2,a1,a2,b1,b2,literal,pred)
                checks+=1
    return checks


def cross_checks(p,s,j):
    q=p**j
    Q=p**s
    checks=0
    for h in range(1,s+1):
        n=p**h
        for x in range(0,Q,p**(s-h)):
            for y in range(0,q,p**max(0,j-h)):
                assert (comb(n,2)*x*y)%q==0,(p,s,j,h,x,y)
                checks+=1
    return checks


def rank_modp(rows,p):
    if not any(any(x%p for x in r) for r in rows):
        return 0
    return 2 if any(not detzero(r,u,p) for r in rows for u in rows) else 1


def active_literal(p,s,heights,b,lower,B,C):
    q=p**s
    tops=row_space(p,s,heights)
    zeros=[v for v in tops if all(x%p==0 for x in v)]
    sizes=[row_space(p,a,heights) for a in range(1,s)]
    inside_heights=[a for a in range(1,s) for _ in range(lower[a-1])]
    all_lower=list(product(*(sizes[a-1] for a in inside_heights)))
    totals=[0,0,0]
    cases=0
    for top in product(tops,repeat=b):
        rank=rank_modp(top,p)
        if rank==0: continue
        for inside in all_lower:
            outside_top=[w for w in zeros if all(detzero(w,v,q) for v in top)
                         and all(detzero(w,u,p**a) for u,a in zip(inside,inside_heights))]
            outlower=[sum(all(detzero(w,v,p**a) for v in top) for w in sizes[a-1])
                      for a in range(1,s)]
            assert all(detzero(w,z,q) for w in outside_top for z in outside_top)
            count=len(outside_top)**(B-b)
            for a in range(1,s):
                count*=outlower[a-1]**(C[a-1]-lower[a-1])
            totals[rank]+=count
            cases+=1
    return totals[1:],cases


def active_formula(p,s,heights,b,lower,B,C):
    X=[p**sum(min(a,h) for h in heights) for a in range(s+1)]
    Z=X[s]//X[s-1]
    Sb=(p**b-1)//(p-1)
    Wb=Z**b-1-Sb*(Z-1)
    inside_count=1
    for a in range(1,s):
        inside_count*=X[a]**lower[a-1]
    r2=X[s-1]**b*Wb*inside_count
    if Z==1: return [0,r2]
    D=[]
    F=[]
    for h in range(s):
        D.append((X[h]//p**h)**(b-1))
        f=1
        for a in range(1,s):
            k=min(a,h)
            f*=(p**(a-k)*X[k])**lower[a-1]
        F.append(f)
    rank1=0
    for h in range(s):
        d=D[h]-(D[h-1] if h else 0)
        for g in range(s):
            e=F[g]-(F[g-1] if g else 0)
            exponent=(s-max(1,h,g))*(B-b)
            exponent+=sum(min(a,s-h)*(C[a-1]-lower[a-1]) for a in range(1,s))
            rank1+=d*e*p**exponent
    rank1*=Sb*(Z-1)*X[s-1]*p**((s-1)*(b-1))
    return [rank1,r2]


def zero_branch(p,s,heights,types,old,M):
    """Count all compatible block assignments via memoized mask recursion.
    types list (b, lower heights tuple, number of copies).
    old list of (height, row). All top rows are nonprimitive.
    """
    q=p**s
    top=[r for r in row_space(p,s,heights) if all(x%p==0 for x in r)]
    spaces={a:row_space(p,a,heights) for a in range(1,s)}
    states=[]
    for b,lo,n in types:
        ans=[]
        for T in product(top,repeat=b):
            if not all(detzero(v,w,p**a) for v in T for a,w in old):
                continue
            for L in product(*(spaces[a] for a in lo)):
                ans.append((T,tuple(zip(lo,L))))
        states.append(ans)
    def compatible(x,y):
        T,L=x; U,K=y
        return (all(detzero(v,w,q) for v in T for w in U)
                and all(detzero(v,w,p**a) for v in T for a,w in K)
                and all(detzero(v,w,p**a) for v in U for a,w in L))
    masks=[]
    for st in states:
        masks.append([tuple(sum(1<<j for j,y in enumerate(s2) if compatible(x,y)) for s2 in states) for x in st])
    @lru_cache(None)
    def count(left,allowed):
        if not any(left): return 1
        i=next(i for i,n in enumerate(left) if n)
        nxt=list(left);nxt[i]-=1;nxt=tuple(nxt)
        val=0
        bits=allowed[i]
        while bits:
            bit=bits&-bits; bits-=bit
            j=bit.bit_length()-1
            new=tuple(a&b for a,b in zip(allowed,masks[i][j]))
            val+=count(nxt,new)
        return val%M
    val=count(tuple(t[2] for t in types),tuple((1<<len(x))-1 for x in states))
    assert val==1,(p,s,heights,types,old,M,val)
    return count.cache_info().currsize,tuple(map(len,states))


if __name__=='__main__':
    n=0
    for p,j in [(2,1),(2,2),(2,3),(3,1),(3,2)]:
        n+=exact_filter_checks(p,j)
    print('full quotient literal lift tests',n,flush=True)
    n=0
    for p in (2,3,5):
        for s in range(2,5):
            for a in range(1,s):
                n+=cross_checks(p,s,a)
    print('cross-height generator power tests',n,flush=True)
    n=0
    cases=[(2,1,[1,1],2,[],3,[]),(2,2,[2,1],2,[1],4,[2]),
           (2,2,[2,2],2,[1],4,[2]),(2,3,[3,2],1,[1,1],3,[2,2]),
           (2,3,[3,2],2,[0,1],3,[0,2]),(3,2,[2,1],2,[1],3,[2]),
           (3,2,[2,2],1,[1],2,[2]),(2,3,[3],3,[1,1],5,[2,2])]
    for args in cases:
        actual,k=active_literal(*args)
        expected=active_formula(*args)
        assert actual==expected,(args,actual,expected)
        n+=k
    print('rank-stratified active assignments checked',n,'across',len(cases),'cases',flush=True)
    zcases=[(2,3,[3,3],[(2,(),6)],[],3),
            (2,3,[3,2],[(1,(2,),6)],[],3),
            (2,3,[3,2],[(2,(),6),(1,(2,),6)],[(2,(1,0))],3),
            (2,3,[3,2],[(1,(2,),20)],[(2,(1,0))],5),
            (3,3,[3,2],[(1,(),2)],[],2),
            (2,4,[4,2],[(1,(),6)],[(3,(1,0))],3)]
    for args in zcases:
        print('zero branch',args,'DP states/block-state counts',zero_branch(*args),flush=True)
    print('ALL PASS',flush=True)
