#!/usr/bin/env python3
"""Independent exact trace checker; no search or cover optimization needed.
Run: python anchor4_verify.py trace.txt
The generator is untrusted: the checker reconstructs each universe, all ball
intersections, and all branch domains, and checks every leaf witness.
"""
import sys, hashlib, json
from itertools import combinations
from pathlib import Path

def require(c):
    if not c: raise ValueError('invalid certificate')

def cases():
    for t in range(3):
        D=15; E=(1<<t)-1 | (((1<<(4-t))-1)<<4)
        seen=set()
        for c in range(10):
            tag=((D>>c)&1)+2*((E>>c)&1)
            if tag in seen: continue
            seen.add(tag)
            W=[0,D,E]
            for i,j in combinations(range(10),2):
                x=(1<<i)|(1<<j)
                if (x>>c)&1 or x&D==x or x&E==x: W.append(x)
            yield ['LOCAL',str(t),str(c)],W,3,4,3,6
    for m,A in enumerate(([0,15,51,60],[0,15,51,85],[0,15,51,195])):
        W=list(A)
        for v in range(1024):
            if v.bit_count()%2 or v in A: continue
            ds=[(v^a).bit_count() for a in A]
            near=sum(d<=2 for d in ds)
            if near and (near>1 or all(d in (2,4) for d in ds)):
                W.append(v)
        yield ['EQUI',str(m)],W,4,5,7,0

def verify(lines,header,W,h,target,cap,omit):
    require(next(lines).split()==header)
    allmask=(1<<len(W))-1; anchors=(1<<h)-1
    balls={y:sum(1<<i for i,w in enumerate(W) if (w^y).bit_count()==1) for y in range(1024) if y.bit_count()%2}
    multis=[B for B in balls.values() if B.bit_count()>=2]
    stats={'nodes':0,'safe_leaves':0,'cover_leaves':0,'forbidden_extensions':0}
    def walk(S,P):
        stats['nodes']+=1
        while True:
            row=next(lines).split(); kind=row[0]; a=list(map(int,row[1:]))
            if kind=='F':
                require(header[0]=='EQUI' and len(a)==2)
                i,f=a; require(0<=i<len(W) and (P>>i)&1 and f>=0 and f&S==f and f.bit_count()==3)
                ids=[i]+[j for j in range(len(W)) if (f>>j)&1]
                ds=[(W[x]^W[y]).bit_count() for x,y in combinations(ids,2)]
                require(min(ds)>=4 and max(ds)>4)
                P^=1<<i; stats['forbidden_extensions']+=1; continue
            if kind=='S':
                require(len(a)==1); R=a[0]
                require(R>=0 and R&S==R and R.bit_count()==target)
                require(all((J:=B&S).bit_count()<2 or J&~R for B in multis))
                stats['safe_leaves']+=1; return
            if kind=='C':
                require(a and a[0]==len(a)-1 and a[0]<=cap and all(y in balls for y in a[1:]))
                U=0
                for y in a[1:]: U|=balls[y]
                require(((S|P)&~omit)&~U==0)
                stats['cover_leaves']+=1; return
            if kind=='B':
                require(len(a)==1 and 0<=a[0]<len(W)); b=1<<a[0];require(P&b)
                walk(S|b,P^b);walk(S,P^b);return
            raise ValueError(f'unknown or failing leaf: {row}')
    walk(anchors,allmask^anchors)
    require(next(lines).split()==['END',str(stats['nodes']),str(stats['safe_leaves']+stats['cover_leaves'])])
    require(stats['nodes']==2*(stats['safe_leaves']+stats['cover_leaves'])-1)
    return {'case':' '.join(header),'universe_size':len(W),**stats}

def main():
    data=Path(sys.argv[1]).read_bytes(); lines=iter(data.decode().splitlines()); records=[]
    for c in cases(): records.append(verify(lines,*c))
    require(next(lines,None) is None)
    print(json.dumps({'status':'all cases accepted','sha256':hashlib.sha256(data).hexdigest(),'cases':records},indent=2))
if __name__=='__main__': main()
