#!/usr/bin/env python3
"""Exact rational certificate for unbounded pole denominators.
Proof constructs a finite probability distribution of augmented spanning trees.
The script verifies internal marginals and the global average coefficients,
without enumerating an exponentially large support of trees.
"""
from fractions import Fraction as Q
from GraphicalClassZeta20 import rank_tree, rank_local_elimination

BASE=((0,3),(1,4),(2,5),(3,4),(4,5),(3,5),(6,0),(6,1))
A=((6,0),(6,1),(4,5))
B=((6,0),(6,1),(3,5))
C=((6,0),(3,4),(3,5))
D=((6,1),(3,4),(4,5))
INTERNAL=(A,B,C,D)

def graph(t):
    E=tuple((u+7*i,v+7*i) for i in range(t) for u,v in BASE)+tuple((7*i+6,7*(i+1)+3) for i in range(t-1))
    return 7*t,E

def profile(t):
    b=[Q(1)]
    for _ in range(t-1):b.append(1-b[-1]/2)
    b.reverse()
    return b,tuple(x for y in b for x in (Q(1),Q(1),Q(1),y,y,y,2*y-1))

def cert(t):
    # z_i is the marginal probability that cross edge i -> i+1 is used.
    z=[Q(0)]
    for _ in range(t-1):z.append((1-z[-1])/2)
    z.append(Q(0))
    # For each connected interval of selected cross edges, use the star
    # at h_2 of its leftmost gadget. Thus star probability 1-z_in.
    coeff=[]
    for i in range(t):
        zin,zout=z[i],z[i+1]
        P=[zin+(1-zin)/4]+[(1-zin)/4]*3
        assert sum(P)==1
        deg=[Q(1)]*6+[Q(0)]  # three forced matching edges
        for p,F in zip(P,INTERNAL):
            for u,v in F:deg[u]+=p;deg[v]+=p
        deg[3]+=zin;deg[6]+=zout;deg[2]+=1-zin
        c=[2-d for d in deg]
        assert min(c)>=0 and c[3:6]==[0]*3
        assert c[6]==0 or i==t-1
        coeff.extend(c)
    return coeff

def main():
    # Verify all 4 internal quotient spanning trees by union-find.
    for F in INTERNAL:
        p=list(range(4));part={0:0,3:0,1:1,4:1,2:2,5:2,6:3}
        def root(i):
            while p[i]!=i:i=p[i]
            return i
        for u,v in F:
            a,b=root(part[u]),root(part[v]);assert a!=b;p[a]=b
        assert len({root(i) for i in range(4)})==1
    for t in range(1,101):
        G=graph(t);b,w=profile(t);c=cert(t);d=2**(t-1)
        assert len(G[1])==9*t-1
        assert all(Q(1,2)<=x<=1 for x in b)
        assert all(2*x+y==2 for x,y in zip(b,b[1:]))
        beta=sum(b)
        assert beta==Q(2*t,3)+Q(2,9)*(1-Q(-1,2)**t)
        assert beta.denominator==d
        assert sum(c)==sum(a*x for a,x in zip(c,w))==beta
        B=tuple(int(x*d) for x in w)
        assert all(Q(y,d)==x for x,y in zip(w,B))
        assert Q(sum(B)-rank_tree(G,B),d)==beta
        if t<=5:
            k=d
            for p in (2,3):
                x=tuple(0 if not b0 else p**(k-b0) for b0 in B)
                assert rank_local_elimination(G,x,p,k)==rank_tree(G,B)
        if t<=10:print(t,'vertices',G[0],'beta',beta,'local',len(G[1])+beta,'denom',d)
    print('PASS: 100 exact family certificates, 10 modular comparisons')

if __name__=='__main__':main()
