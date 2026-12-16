#!/usr/bin/env python3
"""Exact enumeration of 3D monomial staircases for mixed-characteristic e=4.
R=Z[X,Y]/(2^a X^i Y^j for monomials outside a finite downset).
Coordinates are (p,i,j), p the exponent of 2. Maximal ideal (2,X,Y).
The graph is evaluated on nonunit fourth-power labels modulo Ann(m^4).
No claim beyond this family of rings.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import argparse, time

@lru_cache(None)
def partitions(n, cap=None):
    if n==0: return ((),)
    cap=min(n, cap or n)
    return tuple((a,)+b for a in range(cap,0,-1) for b in partitions(n-a,a))

@lru_cache(None)
def contained_parts(p):
    out=[]
    def rec(row,last,acc):
        if acc: out.append(tuple(acc))
        if row>=len(p): return
        for x in range(min(last,p[row]),0,-1):
            rec(row+1,x,acc+[x])
    rec(0,p[0],[])
    return tuple((sum(x),x) for x in out)

def staircases(maxvol):
    def extend(slices, vol):
        if len(slices)>=2:
            yield tuple(slices),vol
        if vol==maxvol:return
        for k,q in contained_parts(slices[-1]):
            if k+vol<=maxvol:
                yield from extend(slices+[q],k+vol)
    for n in range(1,maxvol):
        for p in partitions(n):
            yield from extend([p],n)

def get_precisions(slices):
    p=slices[0]
    return {(i,j):sum(i<len(q) and j<q[i] for q in slices) for i in range(len(p)) for j in range(p[i])}

def canonical(a):
    return tuple(sorted(a.items()))<=tuple(sorted(((j,i),x) for (i,j),x in a.items()))

def hilbert(a):
    D=max(i+j+b-1 for (i,j),b in a.items())
    h=[0]*(D+1)
    for (i,j),b in a.items():
        for p in range(b):h[p+i+j]+=1
    return h

class Ring:
    def __init__(self,a):
        self.a=a
        self.mons=tuple(sorted(a))
        self.pos={x:i for i,x in enumerate(self.mons)}
        self.mod=tuple((1<<a[x])-1 for x in self.mons)
        self.const=self.pos[0,0]
        self.mul=[[] for _ in self.mons]
        for i,(u,v) in enumerate(self.mons):
            for j,(x,y) in enumerate(self.mons):
                k=self.pos.get((u+x,v+y))
                if k is not None:self.mul[k].append((i,j))
        self.annmod=tuple((1<<max([0]+[a.get((i+v,j+w),0)-(4-v-w) for v in range(5) for w in range(5-v)]))-1 for i,j in self.mons)
        self.D=max(i+j+b-1 for (i,j),b in a.items())
        # For a vertex perturbation z in m^k, the four terms in
        # ((x+z)^4-x^4)*m^4 have minimum degrees as follows.
        self.k=next(k for k in range(1,self.D+2) if min(9+k,7+2*k,7+3*k,4*k+4)>self.D)
        self.repmod=tuple(1<<min(a[x],max(0,self.k-sum(x))) for x in self.mons)
    def mulvec(self,x,y,mask=None):
        if mask is None:mask=self.mod
        return tuple(sum(x[i]*y[j] for i,j in terms)&m for terms,m in zip(self.mul,mask))
    def fourth(self,x):
        y=self.mulvec(x,x)
        return self.mulvec(y,y,self.annmod)
    def labels(self):
        rr=[range(z) for z in self.repmod];rr[self.const]=range(0,self.repmod[self.const],2)
        return sorted(set(self.fourth(x) for x in product(*rr)))
    def test(self):
        lab=self.labels();diag={self.mulvec(x,x) for x in lab}
        ds={}
        def root(P,x):
            if x not in P:P[x]=(x,0);return x,0
            p,b=P[x]
            if p==x:return x,0
            q,t=root(P,p);P[x]=(q,b^t);return P[x]
        for i,x in enumerate(lab):
            for j in range(i):
                c=self.mulvec(x,lab[j])
                if c in diag:continue
                P=ds.setdefault(c,{})
                a,u=root(P,i);b,v=root(P,j)
                if a==b:
                    if u==v:return len(lab),c
                else:P[a]=(b,u^v^1)
        return len(lab),None

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--maxvol',type=int,default=20)
    parser.add_argument('--start',type=int,default=0)
    args=parser.parse_args()
    start=time.monotonic();counts=Counter();hist=Counter();max_labs=0
    for s,vol in staircases(args.maxvol):
        a=get_precisions(s);counts['generated']+=1
        if vol<args.start or not canonical(a):continue
        h=hilbert(a);D=len(h)-1
        if D<8 or D>14 or len(h)<6 or min(h[1:6])<2:continue
        counts['filtered']+=1;hist[(vol,D)]+=1
        n,c=Ring(a).test();counts['tested']+=1;max_labs=max(max_labs,n)
        if c is not None:
            print('COUNTEREXAMPLE',vol,D,h,a,'target',c,'labels',n,flush=True)
            return
        if counts['tested']%100==0:print('progress',dict(counts),'maxlabels',max_labs,'seconds',round(time.monotonic()-start,1),flush=True)
    print('PASS',dict(counts),'maxlabels',max_labs,'hist',dict(sorted(hist.items())),'seconds',round(time.monotonic()-start,2),flush=True)
if __name__=='__main__':main()
