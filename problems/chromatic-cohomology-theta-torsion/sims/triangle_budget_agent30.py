"""Exact finite census of triangle-only cacti, testing Q_4 for order >=4.
Uses unrooted isomorphism by canonical rooted block-tree encodings, and
compares precision-2 top-axis counts against a good-prime free rank.
This is a fixed-m finite computation, not a proof for arbitrary cycles.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from check_four_odd_agent30 import shapes,graph
from cactus_primary_states_agent30 import Ring
import argparse,time

@lru_cache(None)
def size(S):return sum(1+sum(size(x) for x in B) for B in S)

def unrooted(t):
    unique={}
    for S in shapes(t,0):
        n,blocks=graph(S);inc=defaultdict(list)
        for i,B in enumerate(blocks):
            for v in B:inc[v].append(i)
        def code(v,parent=-1):
            return tuple(sorted(tuple(sorted(code(u,i) for u in blocks[i] if u!=v)) for i in inc[v] if i!=parent))
        codes=[code(v) for v in range(n)];key=min(codes)
        # Prefer root minimizing the largest child block-subtree and then
        # the largest vertex subtree inside an incident triangle.
        best=min(codes,key=lambda C:(max((size(x) for B in C for x in B),default=0),max((sum(size(x) for x in B) for B in C),default=0),C))
        unique[key]=best
    return tuple(unique[k] for k in sorted(unique))

def evaluator(R):
    @lru_cache(maxsize=1024)
    def evalS(S):
        P=R.split(R.vertex(()))
        for B in S:
            if B==((),()):P=R.bare_block(P,3);continue
            # Process larger first so the last join sees a smaller module.
            a,b=sorted(B,key=size,reverse=True)
            P=R.join(P,evalS(a),0,1,(0,1));P=R.saturated_triangle_join(P,evalS(b))
        return P
    return evalS

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=5);ap.add_argument('--hi',type=int,default=8);ap.add_argument('--m',type=int,default=4);ap.add_argument('--p',type=int,default=2);args=ap.parse_args()
    m,p=args.m,args.p;r=m-2;v=0;z=r
    while z%p==0:v+=1;z//=p
    assert v>0
    R=Ring(p,v+1,m,True);from cactus_primary_states_agent30 import good_prime
    F=Ring(good_prime(m,{}),1,m,True);E,G=evaluator(R),evaluator(F)
    for t in range(args.lo,args.hi+1):
        T=unrooted(t);start=time.monotonic();bad=[];hist=Counter()
        print('BEGIN',t,len(T),flush=True)
        for i,S in enumerate(T):
            A=R.summary(E(S));B=F.summary(G(S));excess=sum(c.get(v+1,0) for c in A.values())-sum(c.get(1,0) for c in B.values())
            assert excess>=0
            hist[excess]+=1
            if excess:bad.append((S,excess));print('AMPLIFIED',t,S,excess,flush=True)
            if (i+1)%25==0:print('progress',t,i+1,'of',len(T),'elapsed',round(time.monotonic()-start,2),flush=True)
        print('DONE',t,'unrooted',len(T),'hist',dict(hist),'elapsed',round(time.monotonic()-start,2),flush=True)
if __name__=='__main__':main()
