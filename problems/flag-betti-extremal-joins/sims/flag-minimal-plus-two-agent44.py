#!/usr/bin/env python3
"""Exact pointwise degree-k Betti and global area for n=2k+4."""
from itertools import combinations
import random


def rank(cols):
    p={}
    for c in cols:
        while c:
            h=c.bit_length()-1
            if h in p:c^=p[h]
            else:p[h]=c;break
    return len(p)


def betti(n,k,E):
    def faces(d):return [s for s in combinations(range(n),d+1) if all(e in E for e in combinations(s,2))]
    A,B,C=faces(k-1),faces(k),faces(k+1)
    def bd(X,Y):
        pos={s:i for i,s in enumerate(X)}
        return [sum(1<<pos[s[:i]+s[i+1:]] for i in range(len(s))) for s in Y]
    return len(B)-rank(bd(A,B))-rank(bd(B,C))


def bound(p,q):
    if q<p+2 or q>5*p+1:return 0
    if q==p+4:return 4
    if q==p+5:return 3
    if p+3<=q<=3*p+3:return 2
    return 1


def full_core_case(p,S,T,xy_missing):
    """Independent formula from core cones and common link."""
    pairs=[{2*i,2*i+1} for i in range(p)]
    a=int(S in pairs);b=int(T in pairs)
    if xy_missing:return int(bool(S and T))+a+b
    if not S or not T:return 0
    U=S|T
    if any(len(P&U)==1 for P in pairs):return 1+a+b
    r=sum(P<=U for P in pairs)
    if r==1:return a+b  # one pair: adding xy merges/reduces one component
    if r==2:return 1+a+b+int(S!=U and T!=U)
    return 1+a+b


def construction(p):
    n=2*p+2;x,y=2*p,2*p+1;U=set(combinations(range(n),2))
    M={(2*i,2*i+1) for i in range(p)}
    H=M|{(v,x) for v in range(2*p)}|{(v,y) for v in range(2*p)}|{(x,y)}
    order=sorted(U-H)
    # Keep x nonadjacent to the first pair and y to the second pair.
    order += [(v,x) for v in range(2,2*p)]
    order += [(v,y) for v in range(2*p) if v not in (2,3)]
    order += [(x,y),(0,x),(2,y)]
    order += sorted(U-set(order))
    return order


def main():
    p=2;n=6;k=1;edges=list(combinations(range(n),2));U=set(edges);N=len(edges)
    beta=[];maxima=[0]*(N+1)
    for mask in range(1<<N):
        E={e for j,e in enumerate(edges) if mask>>j&1};q=N-len(E)
        b=betti(n,k,E);assert b<=bound(p,q),(q,b,E)
        maxima[q]=max(maxima[q],b);beta.append(b)
    assert maxima==[bound(p,q) for q in range(N+1)]
    dp=[0]*(1<<N)
    for mask in range(1,1<<N):
        dp[mask]=beta[mask]+max(dp[mask^(1<<j)] for j in range(N) if mask>>j&1)
    assert dp[-1]==6*p+4
    print('PASS 32768 n=6 static graphs and complete subset-DP optimum',dp[-1],flush=True)
    rng=random.Random(44);count=0
    for p in range(2,7):
        n=2*p+2;k=p-1;x,y=2*p,2*p+1;U=set(combinations(range(n),2));M={(2*i,2*i+1) for i in range(p)}
        for rep in range(100):
            S={v for v in range(2*p) if rng.randrange(2)};T={v for v in range(2*p) if rng.randrange(2)};xy=bool(rng.randrange(2))
            H=M|{(v,x) for v in S}|{(v,y) for v in T}|({(x,y)} if xy else set())
            actual=betti(n,k,U-H);pred=full_core_case(p,S,T,xy)
            assert actual==pred<=bound(p,len(H)),(p,S,T,xy,actual,pred)
            count+=1
        order=construction(p);E=set();area=0
        for e in order:
            E.add(e);q=len(U)-len(E);b=betti(n,k,E)
            assert b==bound(p,q),(p,q,b,bound(p,q))
            area+=b
        assert area==6*p+4
        print('PASS p',p,'sharp construction area',area,flush=True)
    print('PASS',count,'independent core-link formulas and 5 all-stage sharp constructions')

if __name__=='__main__':main()
