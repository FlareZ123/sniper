#!/usr/bin/env python3
"""Literal independent checks of the marked gain formula and local Smith powers."""
from itertools import permutations,product
from random import Random
from math import gcd
from test_pencil_descent49 import mul,rank

def power(x,n,e,mod):
    z=1
    while n:
        if n&1:z=mul(z,x,e,mod)
        n>>=1;x=mul(x,x,e,mod)
    return z

def gains(n,pi,delta):
    adj=[[] for _ in range(2*n)]
    def edge(a,b,k):
        adj[a].append((b,k));adj[b].append((a,-k))
    for i in range(n):
        edge(2*i+1,2*((i+1)%n),-int(i==n-1))
    for t,i in enumerate(pi):
        j=pi[(t+1)%n]
        edge(2*i+(1^((delta>>i)&1)),2*j+((delta>>j)&1),
             (i%2)-(j%2)-int(t==n-1))
    assert all(len(row)==2 for row in adj)
    out=[];val={}
    for i in range(2*n):
        if i in val:continue
        val[i]=0;todo=[i];g=0
        while todo:
            u=todo.pop()
            for v,k in adj[u]:
                w=val[u]+k
                if v in val:g=gcd(g,w-val[v])
                else:val[v]=w;todo.append(v)
        out.append(abs(g))
    return out

def matrix_series(n,pi,delta,x,e,mod,s=1):
    """M_(x+z) as an F_q-linear block Toeplitz map modulo z^s."""
    pos={v:i for i,v in enumerate(pi)}
    inv=power(x,(1<<e)-2,e,mod)
    inverse=[power(inv,t+1,e,mod) for t in range(s)]
    A=[[[0]*n for _ in range(n)] for _ in range(s)]
    for i in range(n):
        for j in range(n):
            ci=i%2;cj=j%2
            A[0][i][j]=int(pos[i]<pos[j])^int(i==j and ((delta>>i)&1))
            if i<j:
                if ci==cj:A[0][i][j]^=1
                elif ci:
                    A[0][i][j]^=x
                    if s>1:A[1][i][j]^=1
                else:
                    for t,z in enumerate(inverse):A[t][i][j]^=z
            if ci!=cj:
                A[0][i][j]^=x if ci else 1
                if ci and s>1:A[1][i][j]^=1
    return [[A[u-v][i][j] if u>=v else 0
             for v in range(s) for j in range(n)]
             for u in range(s) for i in range(n)]

def predicted(gs,x,e,mod,s):
    return sum(s if g==0 else min(s,g&-g) if power(x,g,e,mod)==1 else 0 for g in gs)

def check(n,pi,delta,deep=False):
    gs=gains(n,pi,delta);rev=gains(n,pi[::-1],delta^((1<<n)-1))
    assert len(gs)==len(rev)
    c=n-rank(matrix_series(n,pi,delta,1,2,7),2,7)
    assert 0<=len(gs)-c<=2
    count=0
    for e,mod in ((2,7),(3,11)):
        for x in range(2,1<<e):
            k=predicted(gs,x,e,mod,1);kr=predicted(rev,x,e,mod,1)
            assert min(k,kr)<=len(gs)-1
            assert n-rank(matrix_series(n,pi,delta,x,e,mod),e,mod)==k,(n,pi,delta,e,x,gs)
            count+=1
        if deep:
            for s in (2,3):
                assert n*s-rank(matrix_series(n,pi,delta,2,e,mod,s),e,mod)==predicted(gs,2,e,mod,s)
                count+=1
    return count

def matchings(v):
    if not v:yield ();return
    x=v[0]
    for i,y in enumerate(v[1:],1):
        for rest in matchings(v[1:i]+v[i+1:]):yield ((x,y),)+rest

def literal_double(N):
    from collections import defaultdict
    from marked_gain49 import double_distribution
    hist=defaultdict(int)
    for B in matchings(tuple(range(2*N))):
        partner=dict(B+tuple((y,x) for x,y in B));comp={};sz=[];cs=[]
        for i in range(2*N):
            if i in comp:continue
            j=len(sz);todo=[i];comp[i]=j;vertices=[]
            while todo:
                u=todo.pop();vertices.append(u)
                for v in (u^1,partner[u]):
                    if v not in comp:comp[v]=j;todo.append(v)
            sz.append(len(vertices)//2);cs.append(sum((u%2)!=(partner[u]%2) for u in vertices)//2)
        l=len(sz);o=sum(k%2 for k in sz);C=sum(cs);J=cs.count(0);a=comp[0]
        for x,y in B:
            b=comp[x]
            cat=('so' if sz[a]%2 else 'se') if a==b else ('oo' if sz[a]%2 and sz[b]%2 else 'eo' if (sz[a]+sz[b])%2 else 'ee')
            q=sum(cs[i]==0 for i in {a,b})
            H=min(2,sum(sz[i]==2 and cs[i]==2 for i in range(l) if i not in (a,b)))
            kinds=['total','cross' if x%2!=y%2 else 'same']
            if x%2!=y%2 and a!=b and sz[b]%2 and cs[b]==1:kinds.append('special')
            for kind in kinds:hist[l,o,cat,C,q,kind,H,J]+=1
    keys={k[:-2] for k in hist}
    for l,o,cat,C,q,kind in keys:
        rows=double_distribution(N,l,o,cat,C,q,kind,N)
        for H,row in enumerate(rows):
            for J,v in enumerate(row):assert v==hist[l,o,cat,C,q,kind,H,J],(N,l,o,cat,C,q,kind,H,J,v)
        assert sum(sum(row) for row in rows)==sum(v for k,v in hist.items() if k[:-2]==(l,o,cat,C,q,kind))
    return len(keys)

def main():
    rng=Random(4949);count=0
    for n in (2,4):
        for pi in permutations(range(n)):
            for delta in range(1<<n):count+=check(n,pi,delta,True)
    for n in range(6,19,2):
        for i in range(100):
            pi=list(range(n));rng.shuffle(pi);count+=check(n,pi,rng.randrange(1<<n),i<10)
    print('PASS adjusted marked gain and Smith powers:',count,'exact comparisons',flush=True)
    import sys,tempfile
    from pathlib import Path
    sims=Path(__file__).resolve().parent.parent
    sys.path.insert(0,str(sims/'agent132'))
    from run_spectral132 import helpers
    with tempfile.TemporaryDirectory() as tmp:
        helpers(sims,tmp)
        total=sum(literal_double(N) for N in (2,4,6))
    print('PASS double-cycle marked factorial census:',total,'literal metadata classes',flush=True)
if __name__=='__main__':main()
