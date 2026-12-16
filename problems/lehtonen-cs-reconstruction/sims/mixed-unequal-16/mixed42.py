#!/usr/bin/env python3
"""Literal residual alignment paths for two unequal blocks.  No numerical heuristics."""
from itertools import product, permutations
from collections import deque, Counter
from functools import lru_cache


def pairings(a,b):
    return (((a,a),(b,b)), ((a,b),(b,a)), ((a,1),(1,a),(b,b)),
            ((b,1),(1,b),(a,a)), ((a,b),(b,1),(1,a)),
            ((a,1),(b,a),(1,b)), ((a,1),(b,1),(1,a),(1,b)))

@lru_cache(None)
def partitions(T,q,minimum=1):
    if q==0: return ((),) if T==0 else ()
    return tuple((v,)+w for v in range(minimum,T//q+1) for w in partitions(T-v,q-1,v))

def valid(c,p):
    q=len(c)
    return min(c)>0 and all(0<=j<=q and (j==q or c[j]==1) for j in p) and all(p.count(j)==(c[j]==1) for j in range(q))

def states(q,T,r):
    for c in partitions(T,q):
        if c.count(1)>r:continue
        for p in product(range(q+1),repeat=r):
            if valid(c,p):yield c,p

class Graph:
    def __init__(self,a,b,q,T,typ):
        self.a,self.b,self.q,self.T,self.typ=a,b,q,T,typ
        self.exc=pairings(a,b)[typ]; self.r=len(self.exc)-2; self.C=T-a-b-self.r
        self.source=tuple(j for j,(u,v) in enumerate(self.exc) if u==1)
        self.target=tuple(j for j,(u,v) in enumerate(self.exc) if v==1)
        if self.r==2:
            self.target=tuple(next(j for j,(u,v) in enumerate(self.exc) if v==1 and u==self.exc[h][1]) for h in self.source)
        self.sides=(self.source,self.target)
    def edges(self,node):
        side,(c,p)=node;q=self.q;ex=self.exc;r=self.r
        # All exceptional labels must fit the current positive capacities.
        sidep=self.sides[side];otherp=self.sides[1-side]
        # A specified exclusive singleton fixes its exceptional-slot label.
        allowed=[]
        for j,w in enumerate(ex):
            if j in sidep:
                h=p[sidep.index(j)]
                allowed.append((h,) if h<q else tuple(i for i,v in enumerate(c) if v>=2))
            else:allowed.append(tuple(i for i,v in enumerate(c) if v>=w[side]))
        seen=set()
        for lab in product(*allowed):
            rem=list(c);d=list(c)
            for i,w in zip(lab,ex):
                rem[i]-=w[side];d[i]+=w[1-side]-w[side]
            if min(rem)<0 or min(d)<=0:continue
            v=tuple(i if d[i]==1 else q for i in (lab[j] for j in otherp))
            if not valid(d,v):continue
            node2=(1-side,(tuple(d),v))
            if node2 not in seen:
                seen.add(node2)
                # Explicit edge labels: common fill determined by rem, same on both shores.
                word=tuple(lab)+tuple(i for i in range(q) for _ in range(rem[i]))
                assert len(word)==len(ex)+self.C
                yield node2,word
    def path(self,state,limit=None):
        # bidirectional exhaustive BFS; optional limit can only produce an undecided state.
        start=(0,state);target=(1,state)
        a={start:None};b={target:None};fa=[start];fb=[target]
        while fa and fb:
            if limit is not None and len(a)+len(b)>limit:return None,'limit',len(a)+len(b)
            if len(fa)>len(fb):
                a,b=b,a;fa,fb=fb,fa;start,target=target,start
            fn=[]
            for node in fa:
                for nbr,word in self.edges(node):
                    if nbr in a:continue
                    a[nbr]=(node,word);fn.append(nbr)
                    if nbr in b:
                        def trace(parent,x):
                            out=[]
                            while parent[x] is not None:
                                x,w=parent[x];out.append(w)
                            return out
                        path=trace(a,nbr)[::-1]+trace(b,nbr)
                        return (path if start[0]==0 else path[::-1]),'pass',len(a)+len(b)
            fa=fn
        return None,'fail',len(a)+len(b)

def test(a,b,q,T,lim=None):
    import time
    start=time.monotonic();fail=[];counts=Counter();data=[]
    for typ,ex in enumerate(pairings(a,b)):
        G=Graph(a,b,q,T,typ);r=G.r
        if G.C<0:continue
        for s in states(q,T,r):
            p,status,nodes=G.path(s,lim)
            counts[status]+=1;counts['nodes']+=nodes
            if status=='pass':
                data.append((typ,s,p));counts['length']+=len(p);counts['max']=max(counts['max'],len(p))
            else:fail.append((typ,s,status,nodes))
    print(a,b,q,T,dict(counts), 'seconds',round(time.monotonic()-start,3),flush=True)
    for f in fail:print('FAIL',f,flush=True)
    return data,fail

if __name__=='__main__':
    import argparse,json
    p=argparse.ArgumentParser();p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('q',type=int);p.add_argument('T',type=int);p.add_argument('--limit',type=int);p.add_argument('--output');args=p.parse_args()
    data,fail=test(args.a,args.b,args.q,args.T,args.limit)
    if args.output:open(args.output,'w').write(json.dumps({'a':args.a,'b':args.b,'q':args.q,'T':args.T,'paths':data,'fail':fail},separators=(',',':'))+'\n')
