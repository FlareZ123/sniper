"""Exact integer checks: coordinates over M, intercepts/heights over M**2."""
from collections import defaultdict
from random import Random
from math import ceil, log2

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def check(lines, points, M, K, noise=0):
    p,q,d=len(points),len(lines),len(lines[0][0]); N=p+q
    assert M%(2**K)==0 and noise<=d*(M//2**K)**2
    def gap(i,j):
        a,b=lines[i]; x,y=points[j]; return dot(a,x)+b-y
    def bit(i,j):
        g=gap(i,j)
        return g>noise or (abs(g)<=noise and (i*37+j*71)%3!=0)
    def box(a,k):
        step=M//2**k
        return tuple(min(z//step,2**k-1)*step for z in a)
    def groups(L,P,k):
        w=(M//2**k)**2
        A,X=defaultdict(list),defaultdict(list)
        for i in L: A[box(lines[i][0],k)].append(i)
        for j in P: X[box(points[j][0],k)].append(j)
        for a0,ls in A.items():
            for x0,ps in X.items():
                U,V=defaultdict(list),defaultdict(list)
                for i in ls:
                    a,b=lines[i]; U[(b+dot(sub(a,a0),x0))//w].append(i)
                for j in ps:
                    x,y=points[j]; V[(y-dot(a0,x))//w].append(j)
                for u,l in U.items():
                    for v,r in V.items(): yield u-v,l,r
    used=[0]*q; cost=0
    def emit(L,P):
        nonlocal cost
        mask=sum(1<<j for j in P)
        for i in L:
            assert not (used[i]&mask)
            assert all(bit(i,j) for j in P)
            used[i]|=mask
        cost+=len(L)+len(P)
    def masks(rects):
        m=[0]*q
        for L,P in rects:
            mask=sum(1<<j for j in P)
            for i in L:
                assert not (m[i]&mask)
                m[i]|=mask
        return m
    prev=[]
    for diff,L,P in groups(range(q),range(p),0):
        if diff>2*d: emit(L,P)
        elif diff>=-2*d: prev.append((L,P))
        else: assert all(not bit(i,j) for i in L for j in P)
    for k in range(1,K+1):
        before=cost; oldcost=sum(len(L)+len(P) for L,P in prev)
        oldmask=masks(prev); fragments=[]
        for L,P in prev:
            for diff,l,r in groups(L,P,k):
                if diff>2*d: emit(l,r)
                elif diff>=-2*d: fragments.append((l,r))
                else: assert all(not bit(i,j) for i in l for j in r)
        assert cost-before<=2**d*(5+2*d)*oldcost
        prev=[(L,P) for diff,L,P in groups(range(q),range(p),k) if abs(diff)<=2*d]
        newmask=masks(prev)
        assert newmask==masks(fragments)
        assert all((a&b)==a for a,b in zip(newmask,oldmask))
        assert sum(len(L)+len(P) for L,P in prev)<=(4*d+1)*N*2**(d*k)
    area=sum(len(L)*len(P) for L,P in prev)
    cap=max((len(L) for L,P in prev),default=0)
    assert all(abs(gap(i,j))<(3*d+1)*(M//2**K)**2 for L,P in prev for i in L for j in P)
    for L,P in prev:
        for i in L:
            for j in P:
                if bit(i,j): emit([i],[j])
    for i in range(q):
        assert used[i]==sum(1<<j for j in range(p) if bit(i,j))
    return cost,area,cap

def main():
    rng=Random(71)
    for d in (1,2,3):
        for _ in range(100):
            M=32; K=rng.randrange(4)
            def sample(): return (tuple(rng.randrange(M+1) for _ in range(d)),rng.randrange(-M*M,2*M*M))
            lines=[sample() for _ in range(rng.randrange(1,30))]; points=[sample() for _ in range(rng.randrange(1,30))]
            check(lines,points,M,K,rng.randrange(d*(M//2**K)**2+1))
    print('300 arbitrary integer-coordinate cases incl. perturbed near-gap bits passed')
    for m in range(1,9):
        K=ceil(log2(m)); M=4*m*2**K
        lines=[((k*M//(4*m),), l*M*M//(4*m*m)) for k in range(m) for l in range(-m*m,4*m*m+1)]
        points=[((rng.randrange(M+1),),rng.randrange(M*M+1)) for _ in range(m**3)]
        cost,area,cap=check(lines,points,M,K)
        assert cap<=25
        print(f'm={m} lines={len(lines)} points={len(points)} cost={cost} uncertain={area} cap={cap}')
if __name__=='__main__': main()
