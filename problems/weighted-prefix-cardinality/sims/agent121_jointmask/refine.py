#!/usr/bin/env python3
import os,sys,json,time,random
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from h54_joint import *

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x^=y

def conflict_graph(F,V,f,r,bf,br):
    rev=[w[::-1]for w in F];R=sp2(F,f,bf);T=sp2(rev,r,br)
    W=[v[::-1]for v in V];n=len(V)
    G=[0]*n
    for i,v in enumerate(V):
        A=F+[v];B=rev+[W[i]];S=add2(F,R,v,f,bf);U=add2(rev,T,W[i],r,br)
        assert S is not None and U is not None
        for j in range(i+1,n):
            w=V[j]
            if (v.count('a')<=3 and v.count('a')==w.count('a') and v.count('b')==w.count('b')) or add2(A,S,w,f,bf)is None or add2(B,U,W[j],r,br)is None:
                G[i]|=1<<j;G[j]|=1<<i
    return G

def greed_cliques(G,order):
    N=(1<<len(G))-1;out=set()
    for i in order:
        C=1<<i;P=G[i]
        while P:
            j=next(j for j in order if P>>j&1);C|=1<<j;P&=G[j]
        if C.bit_count()>1:out.add(C)
    return out

def add_cliques(rows,cliques,seen):
    for C in sorted(cliques):
        if C in seen:continue
        seen.add(C);rows.append(({i:1 for i in bits(C)},1))

def ambiguity(F,V,S,f,r,bf,br):
    W=F+[V[i]for i in S]
    return sp2(W,f,bf)is None or sp2([w[::-1]for w in W],r,br)is None

def solve_pair(F,V,rows,weights,target,f,r,bf,br,oldsol=None,limit=20):
    G=conflict_graph(F,V,f,r,bf,br);n=len(V);seen=set();rng=random.Random(121)
    orders=[sorted(range(n),key=lambda i:G[i].bit_count(),reverse=True),sorted(range(n),key=lambda i:weights[i],reverse=True)]
    if oldsol is not None:orders.append(sorted(range(n),key=lambda i:oldsol[i],reverse=True))
    for order in orders:add_cliques(rows,greed_cliques(G,order),seen)
    for it in range(limit):
        ok,U,sol=row_bound(rows,weights,target)
        if ok:return True,U,('pair-dual',it,len(rows))
        if sol is None:return False,U,('no-dual',it,len(rows))
        order=sorted(range(n),key=lambda i:(sol[i],G[i].bit_count()),reverse=True)
        new={C for C in greed_cliques(G,order) if sum(sol[i]for i in bits(C))>1.0000001 and C not in seen}
        if new:add_cliques(rows,new,seen);continue
        # higher-order ambiguity support: for a conflict, cut by sum x <= |S|-1.
        for trial in range(10):
            order=sorted(range(n),key=lambda i:sol[i]+rng.random()*0.02,reverse=True)
            S=[];mask=0
            for i in order:
                if sol[i]>0.05 and not G[i]&mask:S.append(i);mask|=1<<i
            if len(S)>1 and ambiguity(F,V,S,f,r,bf,br):
                for i in S[:]:
                    T=[j for j in S if j!=i]
                    if ambiguity(F,V,T,f,r,bf,br):S=T
                if sum(sol[i] for i in S)>len(S)-1+1e-7:
                    rows.append(({i:1 for i in S},len(S)-1));break
        else:return False,U,('pair-open',it,len(rows))
    return False,U,('limit',limit,len(rows))

def job2(t):
    i,f,r,k,bf,br,*_=t
    prep,status=prepare(i,f,r,k,bf,br)
    if prep is None:return t,True,None,status
    F,V,rows,weights,target=prep
    ok,U,sol=row_bound(rows,weights,target)
    if ok:return t,True,U,'initial-dual'
    ok,U,report=solve_pair(F,V,rows,weights,target,f,r,bf,br,sol)
    return t,ok,U,report

if __name__=='__main__':
    data=json.load(open(sys.argv[1]));n=len(data);start=time.time();open2=[];H=Counter()
    with ProcessPoolExecutor(max_workers=4)as e:
        for j,(t,ok,U,R) in enumerate(e.map(job2,data,chunksize=1),1):
            H[str(R[0] if isinstance(R,tuple)else R)]+=1
            if not ok:open2.append(t[:6]+[U,R])
            if j%20==0 or j==n:print(j,n,H,'elapsed',round(time.time()-start,1),flush=True)
    json.dump(open2,open(sys.argv[1]+'.refine.json','w'));print('OPEN',len(open2),flush=True)
