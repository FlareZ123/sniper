#!/usr/bin/env python3
"""Full actual-order equality components for small two-block decks.
Order pair normalization fixes source ordinary slots in increasing order and
also fixes the relative order of target-exclusive slots only up to the
symmetries preserving the exceptional weight pairs (here they are distinct).
Consequently we instead enumerate both exclusive/interleaving orders in source,
keeping common-unit slots increasing, and every target ordinary order.
"""
from itertools import product, permutations
from collections import Counter
from mixed42 import pairings

def compositions(T,k):
    if k==1:
        yield (T,); return
    for a in range(T+1):
        for b in compositions(T-a,k-1):yield (a,)+b

def states(k,n):
    return [(c,s) for c in compositions(n,k) for s in permutations([i for i in range(k) if c[i]==1])]

class DSU:
    def __init__(self,N):self.p=list(range(N))
    def root(self,a):
        p=self.p
        while p[a]!=a:p[a]=p[p[a]];a=p[a]
        return a
    def join(self,a,b):
        a=self.root(a);b=self.root(b)
        if a!=b:self.p[a]=b

def check(a,b,k,n):
    m=n-a-b;st=states(k,n);sd={s:i for i,s in enumerate(st)};N=len(st);rev=[sd[(c,s[::-1])] for c,s in st]; counts=Counter()
    for typ,ex in enumerate(pairings(a,b)):
        r=len(ex)-2; C=m-r
        if C<0:continue
        P=ex+((1,1),)*C; common=tuple(range(len(ex),len(P)))
        U=tuple(i for i,p in enumerate(P) if p[0]==1);W=tuple(i for i,p in enumerate(P) if p[1]==1)
        Us=[u for u in permutations(U) if tuple(i for i in u if i in common)==common];Ws=list(permutations(W))
        # Every labeling is evaluated independently in both presentations.
        rows=[]
        for z in product(range(k),repeat=len(P)):
            cs=[]
            for j in (0,1):
                c=[0]*k
                for i,w in zip(z,P):c[i]+=w[j]
                cs.append(tuple(c))
            rows.append((z,*cs))
        L=[];R=[]
        for orders,side,out in ((Us,0,L),(Ws,1,R)):
            for order in orders:
                out.append([sd[(row[side+1],tuple(row[0][i] for i in order if row[side+1][row[0][i]]==1))] for row in rows])
        ct=Counter()
        for l in L:
            for rvec in R:
                d=DSU(2*N)
                for x,y in zip(l,rvec):d.join(x,N+y)
                ident=all(d.root(i)==d.root(N+i) for i in range(N));reverse=all(d.root(i)==d.root(N+rev[i]) for i in range(N))
                ct[(ident,reverse)]+=1
                if not (ident or reverse):raise AssertionError((a,b,k,n,typ,'orientation fail'))
        counts.update(ct)
        print('type',typ,'order pairs',len(Us)*len(Ws),'states',N,'assignments',len(rows),'counts',dict(ct),flush=True)
    print('PASS',a,b,k,n,'total',sum(counts.values()),'classification',dict(counts),flush=True)
    return counts
if __name__=='__main__':
    for k,n in ((2,7),(3,8),(4,9)):check(3,2,k,n)
