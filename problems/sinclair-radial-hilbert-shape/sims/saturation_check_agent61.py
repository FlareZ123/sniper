#!/usr/bin/env python3
"""Replay cardinality-saturation / free-element bounds using the exact block solver.
Independent primal-flat saturation calculation, dual harmonic weighted profiles.
"""
from itertools import product, combinations
from math import comb
import argparse,random
from exact_blocks import compressed_profiles,Basis

def B(p,j): return comb(p,j) if 0<=j<=p else 0

def rank_binary(vectors):
    n=len(vectors);out=[]
    for mask in range(1<<n):
        bs={}
        for i,v in enumerate(vectors):
            if not (mask>>i)&1:continue
            while v:
                k=v.bit_length()
                if k not in bs:bs[k]=v;break
                v^=bs[k]
        out.append(len(bs))
    return out

def graph_rank(nv,edges):
    out=[]
    for mask in range(1<<len(edges)):
        p=list(range(nv));r=0
        def f(i):
            while p[i]!=i:i=p[i]
            return i
        for i,(a,b) in enumerate(edges):
            if (mask>>i)&1:
                x,y=f(a),f(b)
                if x!=y:p[x]=y;r+=1
        out.append(r)
    return out

def saturation(rank):
    n=len(rank).bit_length()-1;r=rank[-1]
    cl=[];layers=[[] for _ in range(r+1)]
    for m in range(1<<n):
        c=m
        for e in range(n):
            if rank[m|(1<<e)]==rank[m]:c|=1<<e
        cl.append(c)
        if c==m:layers[r-rank[m]].append(m)
    old=Basis(1);old.insert([1]);s=[1];ds=[1];widths=[1]
    for i in range(1,r+1):
        rows=layers[i];src={m:j for j,m in enumerate(layers[i-1])}
        sizes=sorted(set(n-m.bit_count() for m in rows))
        ds.append(len(sizes));widths.append(len(rows));nxt=Basis(len(rows))
        for e in range(n):
            mp=[src[cl[m|(1<<e)]] if not (m>>e)&1 else -1 for m in rows]
            for v in old.chosen:
                for a in sizes:
                    nxt.insert([v[j] if j>=0 and n-m.bit_count()==a else 0 for m,j in zip(rows,mp)])
        old=nxt;s.append(len(old))
    return s,ds,widths

def dual_table(rank):
    n=len(rank).bit_length()-1;full=(1<<n)-1
    return [m.bit_count()+rank[full^m]-rank[-1] for m in range(1<<n)]

def free_profiles(rank,p):
    n=len(rank).bit_length()-1;s=(1,)*n+((p,) if p else ());tab=dual_table(rank)
    table={a:tab[sum(1<<i for i in range(n) if a[i])] for a in product(*(range(v+1) for v in s))}
    return compressed_profiles(s,table)

def bounds(s,ds,p,k):
    m=L=0;lo=hi=0
    for i,(v,d) in enumerate(zip(s,ds)):
        if i and d>1:m+=1;L+=d
        j=k-i
        hi+=v*B(p,j)
        if L<=j<=p:lo+=v*min(B(p,j-m),B(p,j))
    return lo,hi

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=12);args=ap.parse_args()
    rng=random.Random(61);es=list(combinations(range(4),2))
    cases=[('K4',graph_rank(4,es)),('K4-ear',graph_rank(5,es+[(0,4),(1,4)])),
      ('theta',graph_rank(5,[(0,i) for i in (2,3,4)]+[(1,i) for i in (2,3,4)]+[(0,1)])),
      ('Fano',rank_binary(list(range(1,8)))),('U35',[min(3,i.bit_count()) for i in range(32)])]
    for k in range(7):
        cases.append(('binary'+str(k),rank_binary(rng.sample(range(1,16),7+k%2))))
    count=0;coeff=0;eq=0
    for ix,(name,r) in enumerate(cases):
        if not args.start<=ix<args.stop:continue
        sat,ds,w=saturation(r);print(name,'S',sat,'sizes',ds,'W',w,flush=True)
        for p in (0,1,2,4,8,15,30) if ix<4 else (0,1,2,4,8,15):
            a,b=free_profiles(r,p)
            for k,v in enumerate(b):
                lo,hi=bounds(sat,ds,p,k)
                assert lo<=v<=hi,(name,p,k,lo,v,hi)
                eq+=lo==hi;coeff+=1
            count+=1
        print('  passed',count,coeff,eq,flush=True)
    print('PASS',count,'exact profiles',coeff,'coefficients',eq,'forced exact')
