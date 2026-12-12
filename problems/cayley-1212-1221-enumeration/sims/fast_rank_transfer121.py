#!/usr/bin/env python3
"""Rectangular prefix-sum rank transfer, exact for every fixed subtree cap.
Requires subtree_transfer121.py and its dependency minimum_insert121.py.
"""
from collections import Counter,defaultdict
from itertools import combinations,product
from functools import lru_cache
from subtree_transfer121 import shapes,profile,kernel,orders,direct
import argparse

def addto(dst,src,sgn=1,shift=0):
    for e,v in src.items():dst[e+shift]+=sgn*v

def convolve(P,K,shift):
    out=Counter()
    for a,c in P.items():
        for b,k in K.items():out[a+b+shift]+=c*k
    return out

class Prefix:
    def __init__(self,n,d,rows):
        self.n,self.d=n,d
        m=n+1;length=m**d;self.m=m
        tab=[Counter() for _ in range(length)]
        for x,P in rows.items():
            assert len(x)==d and tuple(sorted(set(x)))==x and 0<=x[0] and x[-1]<n
            ix=0
            for a in x:ix=ix*m+a+1
            tab[ix].update(P)
        for ax in range(d):
            stride=m**(d-1-ax)
            for i in range(length):
                if (i//stride)%m:addto(tab[i],tab[i-stride])
        self.tab=tab
    def box(self,lo,hi):
        if any(a>=b for a,b in zip(lo,hi)):return Counter()
        out=Counter()
        for s in product((0,1),repeat=self.d):
            ix=0
            for j,k in enumerate(s):ix=ix*self.m+(hi[j] if k else lo[j])
            addto(out,self.tab[ix],(-1)**(self.d-sum(s)))
        assert all(v>=0 for v in out.values())
        return +out

@lru_cache(maxsize=16384)
def rectangles(n,s,o):
    e=len(s);assert sum(o)==e
    cuts=(0,)+tuple(x-j for j,x in enumerate(s))+(n,)
    lo=[];hi=[];j=0
    for bit in o:
        if bit:j+=1
        else:lo.append(cuts[j]);hi.append(cuts[j+1])
    return tuple(lo),tuple(hi)

def transfer_fast(Q,pmax,nmax,weighted=True,verbose=False,state_callback=None):
    S=shapes(min(Q,nmax-1));prof=[profile(w) for w in S];bydim=defaultdict(list)
    for i,(d,*_) in enumerate(prof):bydim[d].append(i)
    cur={(i,d):{tuple(range(d)):Counter({v if weighted else 0:1})}
         for i,(d,*_,v) in enumerate(prof) if d<=nmax}
    tables=Counter();queries=0
    for p in range(1,pmax+1):
        if state_callback is not None:state_callback(p,S,prof,cur)
        for (i,n),rows in cur.items():
            for P in rows.values():
                for E,c in P.items():tables[n,p,E]+=c
        if verbose:print('P',p,'rank states',sum(map(len,cur.values())),'queries',queries,flush=True)
        if p==pmax:break
        dst=defaultdict(lambda:defaultdict(Counter))
        for (i,n),rows in cur.items():
            d=prof[i][0];pref=Prefix(n,d,rows)
            for e in range(1,min(Q+1,nmax-n)+1):
                js=bydim[e];os=orders(d,e)
                ks={o:[(j,kernel(S[i],S[j],o,weighted)) for j in js] for o in os}
                ks={o:[(j,K) for j,K in pairs if K] for o,pairs in ks.items()}
                for s in combinations(range(n+e),e):
                    for o,pairs in ks.items():
                        if not pairs:continue
                        lo,hi=rectangles(n,s,o);queries+=1
                        P=pref.box(lo,hi)
                        if not P:continue
                        for j,K in pairs:
                            T=convolve(P,K,prof[j][-1] if weighted else 0)
                            dst[j,n+e][s].update(T)
        cur=dst
    return tables

def check_rectangles(nmax=7):
    nchecks=0
    for n in range(1,nmax+1):
        for d in range(1,min(n,4)+1):
            rows={x:Counter({0:1+sum((j+2)*v*v for j,v in enumerate(x)),1:1+sum(x)**2})
                  for x in combinations(range(n),d)}
            pref=Prefix(n,d,rows)
            for e in range(1,5):
                for s in combinations(range(n+e),e):
                    old=[i for i in range(n+e) if i not in s];S=set(s);expected=defaultdict(Counter)
                    for x,P in rows.items():
                        a=[old[i] for i in x];o=tuple(int(k in S) for k in sorted(a+list(s)))
                        expected[o].update(P)
                    for o in orders(d,e):
                        assert pref.box(*rectangles(n,s,o))==expected[o],(n,d,e,s,o)
                        nchecks+=1
    return nchecks

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--Q',type=int,default=2);ap.add_argument('--pmax',type=int,default=5);ap.add_argument('--nmax',type=int,default=5);ap.add_argument('--check',type=int,default=5);ap.add_argument('--rect',type=int,default=6);a=ap.parse_args()
    if a.rect:print('rectangular injection identities PASS',check_rectangles(a.rect),flush=True)
    if a.check:
        for Q in range(min(a.Q,a.check-1)+1):
            H=transfer_fast(Q,a.check,a.check);D=direct(a.check,Q)
            assert H==D,(Q,H,D)
            print('literal Q',Q,'nonzero coefficients',len(H),'total',sum(H.values()),flush=True)
    H=transfer_fast(a.Q,a.pmax,a.nmax,verbose=True)
    print('nonzero coefficients',len(H),'total',sum(H.values()))
if __name__=='__main__':main()
