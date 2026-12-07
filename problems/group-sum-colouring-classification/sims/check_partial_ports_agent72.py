#!/usr/bin/env python3
"""Exact diagnostics for the partial-port exterior transfer; stdlib only."""
from itertools import permutations, combinations
from math import factorial, ceil
from random import Random
from collections import deque


def partitions(n):
    a = [0]*n
    def rec(i,k):
        if i==n:
            yield tuple(a),k
        else:
            for v in range(k+1):
                a[i]=v
                yield from rec(i+1,max(k,v+1))
    if n: yield from rec(1,1)
    else: yield (),0


def coeff(n, neigh):
    ans=0
    for a,k in partitions(n):
        w=(-1)**(k-1)*factorial(k-1)
        for ns in neigh: w*=-len({a[i] for i in ns})
        ans+=w
    return ans


def falling(x,k):
    z=1
    for i in range(k): z*=x-i
    return z


def precolour(n,s,t,neigh,missing=None):
    # First t left colours are fixed. In off-diagonal case fix an extra
    # outside colour t; unselected A may use only missing or new colours.
    a=list(range(t))+[0]*(n-t)
    base=t+(missing is not None)
    def rec(i,k):
        if i==n:
            w=falling(-base,k-base)
            for ns in neigh: w*=-len({a[j] for j in ns})
            return w
        allowed=range(k+1) if i>=s else ([missing] if missing is not None else [])+list(range(base,k+1))
        z=0
        for v in allowed:
            a[i]=v
            z+=rec(i+1,max(k,v+1))
        return z
    return rec(t,base)


def sign(pi): return (-1)**sum(pi[i]>pi[j] for i in range(len(pi)) for j in range(i+1,len(pi)))


def stirling(n,k):
    row=[1]+[0]*n
    for _ in range(n): row=[0]+[row[i-1]+i*row[i] for i in range(1,n+1)]
    return row[k] if 0<=k<=n else 0


def regular(s,D,t):
    u,d=s-t,D-t
    a=sum(stirling(u,k)*falling(-t,k)*(-t-k)**d for k in range(u+1))
    b=sum(stirling(u+1,k+1)*falling(-t-1,k)*(-t-k)**d for k in range(u+1))
    return a,b,a-t*b


def signed_test(s,D,t,L,toy):
    # Toy residual has one additional left vertex and two asymmetric right
    # neighbourhoods, testing the orientation average independently.
    reg=[tuple(range(s))]*(D-t)
    R=reg+([(0,s),(1,2,s)] if toy else [])
    n=s+int(toy)
    aa=precolour(n,s,t,R)
    bb=[precolour(n,s,t,R,i) for i in range(t)]
    alpha=factorial(t)*aa
    beta=factorial(t-1)*sum(bb)
    gR=alpha-t*beta
    a,b,g=regular(s,D,t)
    assert (a,b)==(precolour(s,s,t,reg),precolour(s,s,t,reg,0))
    assert aa*beta>0 and aa*gR<0 and a*b>0 and a*g<0
    assert gR*g%t==0
    pred=(-1)**(t*L+t-1)*g**(L-2)*(gR*g//t-L*gR*g+(L-1)*gR*b+beta*g)
    offs=[0]+[n+i*s for i in range(L-1)]
    total=n+(L-1)*s
    ordinary=[tuple(offs[i]+j for j in ns) for i in range(L) for ns in (R if i==0 else reg)]
    got=0
    for pi in permutations(range(t)):
        nbrs=list(ordinary)
        for i in range(L):
            prev=(i-1)%L
            # Incoming matching uses pi only at residual block.
            mapping=pi if i==0 else tuple(range(t))
            for j in range(t):
                nbrs.append(tuple(offs[i]+k for k in range(s) if k!=j)+(offs[prev]+mapping[j],))
        got+=sign(pi)*coeff(total,nbrs)
    assert got==pred,(s,D,t,L,toy,got,pred)
    return factorial(t)


def assemble(s,D,j,t,rng):
    r=D-s; a,h=divmod(j,r); e=ceil(s*h/r); m=max(2,ceil(s/r)); L=a-m
    assert L>=2 and 2*t>=s
    xC=s*m+e; yC=D*m+e+h
    C=[]; marked=[]
    for i in range(xC):
        copies=((i+1)*yC)//xC-i*yC//xC
        ns=[(i+k)%xC+s for k in range(s)]
        C.append(ns[:])
        for _ in range(copies-1):
            if len(marked)<s and (not marked or marked[-1][0]!=i):
                marked.append((i,len(C)))
            C.append(ns[:])
    assert len(marked)==s
    for i,(w,idx) in enumerate(marked): C[idx].remove(w+s); C[idx].append(i)
    R=C+[[w+s for w,_ in marked]]+[list(range(s)) for _ in range(D-t-1)]
    n=s+xC; offs=[0]+[n+i*s for i in range(L-1)]
    N=n+(L-1)*s
    right=R+[list(range(offs[i],offs[i]+s)) for i in range(1,L) for _ in range(D-t)]
    for i in range(L):
        prev=(i-1)%L; pi=list(range(t)); rng.shuffle(pi)
        for k in range(t): right.append([offs[i]+l for l in range(s) if l!=k]+[offs[prev]+pi[k]])
    assert N==ceil(s*j/r) and len(right)==N+j
    adj=[[] for _ in range(N+len(right))]
    for z,ns in enumerate(right,N):
        assert len(ns)==len(set(ns))==s
        for v in ns: adj[z].append(v);adj[v].append(z)
    assert all(s<=len(adj[v])<=D for v in range(N))
    assert sum(D-len(adj[v]) for v in range(N))==r*e-s*h
    return adj


def connected_after(adj,cut):
    seen=set(cut); v=next(i for i in range(len(adj)) if i not in seen); seen.add(v); todo=[v]
    while todo:
        for w in adj[todo.pop()]:
            if w not in seen: seen.add(w);todo.append(w)
    return len(seen)==len(adj)


def main():
    arith=0
    for s in range(3,25):
        for D in range(s+1,s+7):
            for p in (2,3,5,7,11,13,17,19,23,29,31):
                t=s if s*(s-1)%p else s-1 if s%p==0 else s-2
                if 2*t<s: continue
                a,b,g=regular(s,D,t)
                assert g%p!=0 and a*b>0 and a*g<0
                if t<s: assert (a%p,b%p,g%p)==(0,1,1)
                arith+=1
    sums=graphs=cuts=exact=0
    for s,D,t,L,toy in [(3,4,2,2,False),(3,5,2,2,True),(3,4,3,2,True),(3,4,2,3,False),(4,5,2,2,False),(4,6,2,2,True),(4,5,3,2,False),(4,5,4,2,False),(5,6,3,2,False)]:
        sums+=signed_test(s,D,t,L,toy)
    rng=Random(72)
    for s in range(3,11):
        for D in range(s+1,s+5):
            r=D-s; m=max(2,ceil(s/r))
            for t in (s,s-1,s-2):
                if 2*t<s: continue
                for h in range(r):
                    adj=assemble(s,D,r*(m+2)+h,t,rng);graphs+=1
                    for _ in range(20):
                        assert connected_after(adj,rng.sample(range(len(adj)),s-1));cuts+=1
                    if s==3 and D==4:
                        for cut in combinations(range(len(adj)),s-1):
                            assert connected_after(adj,cut);exact+=1
    print(f'PASS {arith} modular regular coefficients; 9 signed identities / {sums} literal holonomies; {graphs} assemblies, {cuts} seeded maximal cuts, {exact} exhaustive cuts')

if __name__=='__main__': main()
