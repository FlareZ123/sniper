#!/usr/bin/env python3
"""Exact two-rectangle quota lemma for D=8,10. Standard library only."""
from itertools import product, permutations
from fractions import Fraction as F
import time

def cases(m):
    n=2*m; seen=set();sizes=[(m-1,m),(m,m-1),(m,m)]
    for (a,b),(c,d) in product(sizes,repeat=2):
        for p in range(max(0,a+c-n),min(a,c)+1):
            for q in range(max(0,b+d-n),min(b,d)+1):
                k=min((a,b,c,d,p,q),(c,d,a,b,p,q),(b,a,d,c,q,p),(d,c,b,a,q,p))
                if k not in seen:seen.add(k);yield k

def groups(n,k):
    a,b,c,d,p,q=k
    rows=[n-a-c+p,a-p,c-p,p];cols=[n-b-d+q,b-q,d-q,q]
    return [(i,x) for i,x in enumerate(rows) if x],[(i,x) for i,x in enumerate(cols) if x]

def compositions(s,caps):
    if len(caps)==1:
        if s<=caps[0]:yield (s,)
        return
    for a in range(max(0,s-sum(caps[1:])),min(s,caps[0])+1):
        for b in compositions(s-a,caps[1:]):yield (a,)+b

def tables(r,c,k,m):
    q1=k[0]+k[1]-(2*m-2);q2=k[2]+k[3]-(2*m-2)
    t1=[i*len(c)+j for i,(a,_) in enumerate(r) for j,(b,_) in enumerate(c) if a&1 and b&1]
    t2=[i*len(c)+j for i,(a,_) in enumerate(r) for j,(b,_) in enumerate(c) if a&2 and b&2]
    def rec(i,cs,flat):
        if i==len(r):
            s1=sum(flat[x] for x in t1);s2=sum(flat[x] for x in t2)
            if s1>=q1 and s2>=q2 and (m!=4 or q1!=2 or s1==2) and (m!=4 or q2!=2 or s2==2):yield flat
            return
        for row in compositions(r[i][1],cs):yield from rec(i+1,tuple(x-y for x,y in zip(cs,row)),flat+row)
    return list(rec(0,tuple(x for _,x in c),()))

def rational_feasible(columns,b):
    """Phase-I simplex, artificial identity basis, Bland's pivot rules; all rational."""
    N=len(columns);d=len(b);assert all(x>=0 for x in b)
    T=[[F(col[i]) for col in columns]+[F(i==j) for j in range(d)] for i in range(d)]
    b=list(b);basis=list(range(N,N+d));steps=0
    while True:
        artificial=[i for i in range(d) if basis[i]>=N]
        if not any(b[i] for i in artificial):break
        enter=next((j for j in range(N+d) if j not in basis and F(j>=N)<sum(T[i][j] for i in artificial)),None)
        assert enter is not None, 'infeasible'
        leave=min((i for i in range(d) if T[i][enter]>0),key=lambda i:(b[i]/T[i][enter],basis[i]))
        p=T[leave][enter];T[leave]=[x/p for x in T[leave]];b[leave]/=p
        for i in range(d):
            if i==leave or not T[i][enter]:continue
            p=T[i][enter];T[i]=[x-p*y for x,y in zip(T[i],T[leave])];b[i]-=p*b[leave]
        basis[leave]=enter;steps+=1
        assert all(x>=0 for x in b)
    x=[F(0)]*N
    for i,j in enumerate(basis):
        if j<N:x[j]=b[i]
    return x,steps

def distribution(m,k):
    n=2*m;r,c=groups(n,k);ts=tables(r,c,k,m);assert ts
    target=[F(a*b,n) for _,a in r for _,b in c]
    N=len(ts);eps=F(1,1000*N)
    inds=[i*len(c)+j for i in range(len(r)-1) for j in range(len(c)-1)]
    columns=[(1,)+tuple(t[j] for j in inds) for t in ts]
    b=[F(1)]+[target[j] for j in inds]
    b=[x-eps*sum(t[j] for t in columns) for j,x in enumerate(b)]
    x,steps=rational_feasible(columns,b);ww=[v+eps for v in x]
    assert all(w>0 for w in ww) and sum(ww)==1
    assert all(sum(z*t[j] for z,t in zip(ww,ts))==tar for j,tar in enumerate(target))
    return r,c,ts,ww,steps

def bad_cliques(n,m,r,c,ts):
    ri=[i for i,(_,a) in enumerate(r) for _ in range(a)]
    ci=[i for i,(_,a) in enumerate(c) for _ in range(a)]
    g=len(c);gcell=[ri[i]*g+ci[j] for i in range(n) for j in range(n)]
    possible=[[any(t[a]>=1 and t[b]>=(2 if a==b else 1) for t in ts) for b in range(len(r)*g)] for a in range(len(r)*g)]
    adj=[]
    for x in range(n*n):
        i,j=divmod(x,n);a=gcell[x];mask=0
        for y in range(x+1,n*n):
            k,l=divmod(y,n);b=gcell[y]
            if i==k or j==l or not possible[a][b]:mask|=1<<y
        adj.append(mask)
    rc=[0]*n;cc=[0]*n;chosen=[];bad=[];nodes=0
    def rec(mask):
        nonlocal nodes
        nodes+=1
        if len(chosen)==n:bad.append(tuple(chosen));return
        while mask and mask.bit_count()>=n-len(chosen):
            lsb=mask&-mask;mask^=lsb;x=lsb.bit_length()-1;i,j=divmod(x,n)
            if rc[i]>=m or cc[j]>=m:continue
            rc[i]+=1;cc[j]+=1;chosen.append(x)
            rec(mask&adj[x]);chosen.pop();rc[i]-=1;cc[j]-=1
    rec((1<<(n*n))-1)
    return bad,nodes

def check(m):
    t0=time.time();tot=0;exceptions=0;nodes=0;pivots=0;ntables=0
    for k in sorted(cases(m)):
        tot+=1;r,c,ts,ww,steps=distribution(m,k);pivots+=steps;ntables+=len(ts)
        bad,nn=bad_cliques(2*m,m,r,c,ts);nodes+=nn;exceptions+=len(bad)
        if bad:
            n=2*m;rb=[a for a,x in r for _ in range(x)];cb=[a for a,x in c for _ in range(x)]
            q1=k[0]+k[1]-(n-2);q2=k[2]+k[3]-(n-2)
            for f in bad:
                ff=set(f)
                def ok(p):
                    if any(i*n+j in ff for i,j in enumerate(p)):return False
                    h1=sum(bool(rb[i]&1 and cb[j]&1) for i,j in enumerate(p));h2=sum(bool(rb[i]&2 and cb[j]&2) for i,j in enumerate(p))
                    return h1>=q1-1 and h2>=q2-1 and (h1>=q1 or h2>=q2)
                assert any(ok(p) for p in permutations(range(n))), (k,f)
        if tot%10==0:print(m,tot,'pivots',pivots,'seconds',round(time.time()-t0,2),flush=True)
    assert tot=={4:65,5:96}[m] and exceptions=={4:8,5:0}[m]
    print('PASS',m,'profiles',tot,'tables',ntables,'clique nodes',nodes,'exceptions',exceptions,'pivots',pivots,'seconds',round(time.time()-t0,2))
if __name__=='__main__':
    import sys
    for m in ([int(sys.argv[1])] if len(sys.argv)>1 else [4,5]):check(m)
