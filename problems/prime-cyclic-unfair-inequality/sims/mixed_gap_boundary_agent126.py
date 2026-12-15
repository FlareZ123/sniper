#!/usr/bin/env python3
"""Exact diagnostics for the step-two AP boundary reduction (Agent126)."""
from fractions import Fraction as F
from random import Random
from itertools import product


def dot(x, y):
    return sum(a*b for u,v in zip(x,y) for a,b in zip(u,v))


def mix(mats, weights):
    return tuple(tuple(sum(w*m[j][i] for w,m in zip(weights,mats))
                       for i in range(len(mats[0][0])))
                 for j in range(len(mats[0])))


def center(M):
    b, a = len(M), len(M[0])
    row = [sum(M[j][i] for j in range(b))/F(b) for i in range(a)]
    col = [sum(v)/F(a) for v in M]
    grand = sum(col)/b
    return tuple(tuple(M[j][i]-row[i]-col[j]+grand for i in range(a))
                 for j in range(b))


def chains(vertices, edges):
    ans = [[0]]
    for i in range(vertices-1):
        if i in edges:
            ans[-1].append(i+1)
        else:
            ans.append([i+1])
    return ans


def cap(c):
    m = len(c)
    return m*(m*m-1)


def weights(c, total):
    m = len(c)
    return [F(6*(j+1)*(m-j-1), cap(c))*total for j in range(m-1)]


def prob(rng, n):
    v = [rng.randrange(1,8) for _ in range(n)]
    return [F(x,sum(v)) for x in v]


def check(a, R, S, rng):
    k = len(R)
    # Translate B; its parity classes may swap. Re-extract starts.
    B = sorted([2*x for x in R]+[2*x+1 for x in S]); lo=B[0]
    B = [x-lo for x in B]
    R = [x//2 for x in B if x%2==0]
    S = [x//2 for x in B if x%2]
    B = [2*x for x in R]+[2*x+1 for x in S]  # parity-major order
    A = list(range(0,2*a,2)); T = {x+y for x in A for y in B}
    assert len(T)==2*a*k
    h = [s+1-r for r,s in zip(R,S)]; h += [1-x for x in h]
    X = [i for i in range(max(A)+1) if i not in A and all(i+b in T for b in B)]
    Y = [j for j in range(max(B)+1) if j not in B and all(j+x in T for x in A)]
    Uindices = [u for u in range(a-1) if all(0<=u+t<a for t in h)]
    assert X==[2*u+1 for u in Uindices]
    E = [{j for j in range(k-1) if starts[j+1]-starts[j]==a} for starts in (R,S)]
    Ym = {}
    for parity,starts in enumerate((R,S)):
        for j in E[parity]:
            for t in range(1,a):
                y=2*(starts[j]+t)+parity
                Ym[y]=(parity,j,t)
    assert sorted(Ym)==Y
    if not X or not Y: return (0,0,0,0)
    # Exact raw double-centered shifts, independently constructed from literal sums.
    Ms=[]; Ns=[]
    for u,x in zip(Uindices,X):
        literal=center([[int(r+b in {x+z for z in B}) for r in A] for b in B])
        expected=center([[int(i==u+t) for i in range(a)] for t in h])
        assert literal==expected; Ms.append(literal)
    for y in Y:
        parity,j,t=Ym[y]; p=[F(int(i<t))-F(t,a) for i in range(a)]
        expected=tuple(tuple((int(c==parity*k+j+1)-int(c==parity*k+j))*x for x in p)
                       for c in range(2*k))
        literal=center([[int(r+b in {y+z for z in A}) for r in A] for b in B])
        assert literal==expected; Ns.append(literal)
    for m,x in zip(Ms,X):
        for v,y in zip(Ns,Y):
            ex=int(not ({x+z for z in B}&{y+z for z in A}))
            assert dot(m,v)==-ex
            m_ref=Ms[X.index(2*(a-1)-x)]
            assert -dot(m_ref,v)==int(x+y not in T)
    C=[chains(k,e) for e in E]; SC=sum(cap(c) for cc in C for c in cc)
    q={y:F(0) for y in Y}
    for parity,cc in enumerate(C):
        starts=(R,S)[parity]
        for c in cc:
            if cap(c)==0: continue
            for j,w in zip(c,weights(c,F(cap(c),SC))):
                for t in (1,a-1): q[2*(starts[j]+t)+parity]+=w/2
    assert sum(q.values())==1
    V=mix(Ns,[q[y] for y in Y]); assert dot(V,V)==F(6,SC)
    H=sum((2*x-1)**2 for x in h[:k]); eps=F(3,4*(k*k-1))
    for _ in range(5):
        p=prob(rng,len(X)); q1=prob(rng,len(Y)); U=mix(Ms,p); V1=mix(Ns,q1)
        assert dot(U,U)>=F(6*H,a*(a*a-1)) and dot(V1,V1)>=F(6,SC)
        assert dot(U,V1)**2 <= (1-eps)*dot(U,U)*dot(V1,V1)
        if E[0]==E[1]: assert dot(U,V1)==0
    parallel=0
    if len(set(h[:k]))==1:
        parallel=1
        m=abs(h[0]-h[k]); lower=min(h[0],h[k]); rowchains=[list(range(r,a,m)) for r in range(m)]
        SA=sum(cap(c) for c in rowchains)
        p={u:F(0) for u in Uindices}
        for c in rowchains:
            if cap(c)==0:continue
            for r,w in zip(c,weights(c,F(cap(c),SA))): p[r-lower]+=w
        assert sum(p.values())==1
        U=mix(Ms,[p[u] for u in Uindices]); assert dot(U,U)==F(6*k,SA)
        assert dot(U,V)==0
    if not E[0] or not E[1]:
        assert H*3>=SC
        for _ in range(3):
            U=mix(Ms,prob(rng,len(X))); V1=mix(Ns,prob(rng,len(Y)))
            assert 2*dot(U,V1)**2<=dot(U,U)*dot(V1,V1)
    if k==2 and len(E[0])+len(E[1])==1:
        start=0 if E[0] else k; t=h[start+1]-h[start]; s=h[start]+h[start+1]-1
        assert t>=1 and (s-t)%2==1
        if (t,s)!=(1,0): assert (t-1)**2+2*s*s>=2
        else: assert sorted(B)==[0,1,2*a+1,2*a+2]
    return (1,len(X)*len(Y),parallel,1 if k==2 else 0)


def main():
    rng=Random(126); total=[0,0,0,0]
    # Exhaustive two-block gap/offset combinations (up to translation).
    for a,dx,dy,offset in product(range(2,8),range(5),range(5),range(-4,5)):
        ans=check(a,[0,a+dx],[offset,offset+a+dy],rng)
        total=[x+y for x,y in zip(total,ans)]
    # Arbitrary mixed and matching adjacency graphs; fixed seed.
    for _ in range(1800):
        a=rng.randrange(2,12); k=rng.randrange(2,8)
        R=[0]; S=[rng.randrange(-3,4)]
        for _ in range(k-1):
            R.append(R[-1]+a+rng.randrange(4)); S.append(S[-1]+a+rng.randrange(4))
        ans=check(a,R,S,rng); total=[x+y for x,y in zip(total,ans)]
    # Long parallel chains with arbitrary missing gaps and odd offsets.
    for a,k,m in product(range(2,11),range(2,7),range(1,10,2)):
        R=[0]
        for j in range(k-1):R.append(R[-1]+a+(2 if j%3==2 else 0))
        ans=check(a,R,[x+(m-1)//2 for x in R],rng)
        total=[x+y for x,y in zip(total,ans)]
    print('PASS: %d finite mixed-gap boundaries, %d literal cross pairs, %d parallel optimizers, %d four-element cases'%tuple(total))

if __name__=='__main__':main()
