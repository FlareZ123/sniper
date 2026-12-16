"""Exact finite diagnostic for adaptive-six-point-agent81.md; stdlib only.
This verifies gadgets, safe test rows, interpolation determinants, and band
arithmetic, not the universal real weighted-support argument.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import prod

X = [((1,0),(0,-1)),((-1,1),(3,-2)),((-2,1),(3,-1)),
     ((-1,0),(0,1)),((1,-1),(-3,2)),((2,-1),(-3,1))]
Y = [((1,0),(-3,1)),((2,-1),(-3,2)),((1,-1),(0,1)),
     ((-1,0),(3,-1)),((-2,1),(3,-2)),((-1,1),(0,-1))]
RAYS = [(1,0),(0,1),(1,1),(3,2),(2,1),(3,1)]
SLOPES = {F(0),F(1),F(3,2),F(2),F(3)}
CASES = [
 (1,1,[((1,),(1,)),((3,),(2,)),((2,),(1,))],12),
 (1,2,[((3,),(1,3)),((2,),(1,2)),((3,),(3,1))],648),
 (1,3,[((3,),(1,1,3))],9),
 (2,1,[((1,1),(1,)),((1,2),(1,)),((2,1),(1,))],4),
 (2,2,[((3,3),(2,3))],54),
 (3,1,[((1,1,1),(1,))],1)]


def subsums(vals):
    return {sum(x) for h in range(len(vals)+1) for x in combinations(vals,h)}


def comps(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(1,n-k+2):
            for tail in comps(n-i,k-1):
                yield (i,)+tail


def determinant(M):
    k=len(M)
    return sum((-1)**sum(p[i]>p[j] for i in range(k) for j in range(i+1,k))
               *prod(M[i][p[i]] for i in range(k)) for p in permutations(range(k)))


def projection(P,d):
    return sorted(tuple(sum(c*x[z] for c,x in zip(d,p)) for z in range(2)) for p in P)


def signed_project(mu,d):
    c=Counter()
    for p,w in mu.items():
        c[tuple(sum(a*x[z] for a,x in zip(d,p)) for z in range(2))]+=w
    return {v:w for v,w in c.items() if w}


def vec(k,inds,values):
    x=[0]*k
    for i,c in zip(inds,values): x[i]=c
    return tuple(x)


def local(a,b):
    k=a+b
    A=range(a); B=range(a,k)
    indices=[(*I,l) for I in combinations(A,4) for l in B]
    T=[vec(k,I,[1]*5) for I in indices]
    S=set()
    for block in (A,B):
        for coeffs in product(range(3),repeat=len(block)):
            S.add(vec(k,block,coeffs))
    for aa,bb,rows,_ in CASES:
        for I in combinations(A,aa):
            for J in combinations(B,bb):
                for av,bv in rows:
                    for mask in product((0,1),repeat=aa+bb):
                        S.add(vec(k,I+J,[c*m for c,m in zip(av+bv,mask)]))
    for i in A:
        for l in B:
            for c in (1,F(3,2),2,3):
                S.add(vec(k,(i,l),(c,1)))
        for l,ll in combinations(B,2):
            S.add(vec(k,(i,l,ll),(1,1,1)))
    for l in B:
        S.add(vec(k,tuple(A)+(l,),(F(1,4),)*a+(1,)))
    # All actual safe tests in this finite diagnostic are checked against all witnesses.
    assert all(not d[l] or F(sum(d[i] for i in I),d[l]) in SLOPES
               for d in S for *I,l in indices)
    W=[]
    for *I,l in indices:
        def lift(p):
            return vec(k,tuple(I)+(l,),[p[0]]*4+[p[1]])
        # vec fills absent coordinates with scalar zero; use quadratic pairs everywhere.
        def lift_pair(p):
            return tuple(x if isinstance(x,tuple) else (0,0) for x in lift(p))
        mu={lift_pair(x):1 for x in X}
        mu.update({lift_pair(y):-1 for y in Y})
        assert len(mu)==12
        W.append(mu)
    count=0
    for i,mu in enumerate(W):
        for d in S:
            assert not signed_project(mu,d); count+=1
        for j,d in enumerate(T):
            assert bool(signed_project(mu,d))==(i==j); count+=1
    return count,len(S),len(T)


def band_checks():
    b=[]
    for j in range(25):
        p=2**j; h=0
        while p>=12**(h+1):h+=1
        b.append((F(p,12**h),j,h))
        u,v=divmod(j+1,3)
        assert 9**5*2**(5*j)<8**5*12**(4*u+v+1)
    b.sort()
    assert b[0][0]==1 and max(h for _,_,h in b)==6
    assert all(8*y[0]<=9*x[0] for x,y in zip(b,b[1:]+[(F(12),0,0)]))
    assert [j for _,j,_ in b]==[0,18,11,4,22,15,8,1,19,12,5,23,16,9,2,20,13,6,24,17,10,3,21,14,7]
    return 25


def main():
    assert len(set(X+Y))==12
    assert all(projection(X,d)==projection(Y,d) for d in RAYS)
    assert projection(X,(4,1))!=projection(Y,(4,1))
    for a,b,rows,wanted in CASES:
        for av,bv in rows:
            assert all(F(s,c) in SLOPES for s in subsums(av) for c in bv)
        M=[[prod(c**e for c,e in zip(av+bv,E)) for E in comps(4,a+b)] for av,bv in rows]
        assert determinant(M)==wanted
    count=0
    for a,b in [(4,1),(5,2),(6,2)]:
        c,s,t=local(a,b);count+=c
        print('local',a,b,'safe',s,'private',t,'comparisons',c)
    print('PASS:',count,'lifted signed projection comparisons; 6 determinants and',band_checks(),'band inequalities')

if __name__=='__main__': main()
