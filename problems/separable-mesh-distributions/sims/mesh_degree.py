#!/usr/bin/env python3
"""Polynomial-time maximum-growth degree for a mesh pattern on separables.

Uses the Gallot-Lhote-Nguyen barbell degree theorem, but exploits interval
nesting and the unique empty run to avoid a product automaton. Also computes
first-moment pole orders directly. State 0 is empty; -1 degree denotes no
occurrence on any separable permutation.
"""
from collections import Counter
from itertools import permutations
import argparse,random
from mesh_profile import profile

class Geometry:
    def __init__(self,tau):
        self.tau=tuple(tau);self.k=k=len(tau)
        if k<1 or sorted(tau)!=list(range(k)):raise ValueError('invalid pattern')
        I=[None]+[(a,a+h) for h in range(1,k+1) for a in range(k-h+1)
                  if max(tau[a:a+h])-min(tau[a:a+h])==h-1]
        self.intervals=I;self.n=len(I);ids={i:j for j,i in enumerate(I)}
        self.root=ids[0,k];self.length=[0]+[b-a for a,b in I[1:]]
        self.splits=[[] for _ in I];self.corners=[None];self.accessible=[True]+[False]*(len(I)-1)
        for q,(a,b) in enumerate(I[1:],1):
            lo=min(tau[a:b]);hi=lo+b-a
            self.corners.append(tuple(1<<((k+1)*i+j) for i,j in [(b,hi),(a,lo),(b,lo),(a,hi)]))
            for c in range(a+1,b):
                j=ids.get((a,c));h=ids.get((c,b))
                if j is not None and h is not None and self.accessible[j] and self.accessible[h]:
                    e=int(min(tau[a:c])>min(tau[c:b]));self.splits[q].append((e,j,h))
            self.accessible[q]=self.length[q]==1 or bool(self.splits[q])
    def loops(self,mask):
        if not 0<=mask<1<<((self.k+1)**2):raise ValueError('invalid mask')
        return [15]+[sum(1<<j for j,cell in enumerate(corners) if not cell&mask)
                     for corners in self.corners[1:]]
    def degree(self,mask,detail=False):
        if not self.accessible[self.root]:return (-1,[],[]) if detail else -1
        loop=self.loops(mask);N=self.n
        # Incoming strict-growth edges (predecessor, allowed hole-direction bitset).
        inc=[[] for _ in range(N)]
        for q in range(1,N):
            if not self.accessible[q]:continue
            # If hole is left, the selected right subtree must survive the join,
            # and vice versa. Swap left/right bits in each sign pair.
            rev=((loop[q]&5)<<1)|((loop[q]&10)>>1)
            if rev:inc[q].append((0,rev))
            for e,j,h in self.splits[q]:
                inc[q].append((j,1<<(2*e)))
                inc[q].append((h,1<<(2*e+1)))
        # For each of 16 direction subsets, reach[S][q] is the bitset of strict
        # predecessors that can reach q using only those directions.
        reach=[[0]*N for _ in range(16)]
        for S in range(1,16):
            row=reach[S]
            for q in range(1,N):
                z=0
                for j,colors in inc[q]:
                    if colors&S:z|=row[j]|(1<<j)
                row[q]=z
        deg=[0]*N;bars=[]
        for q in range(1,N):
            if not self.accessible[q]:deg[q]=-1;continue
            d=max([0]+[deg[j]+deg[h] for _,j,h in self.splits[q]])
            for j in range(q):
                if self.accessible[j] and (reach[loop[j]&loop[q]][q]>>j)&1:
                    d=max(d,deg[j]+1);bars.append((j,q))
            deg[q]=d
            assert d<=self.length[q]
        return (deg[self.root],deg,bars) if detail else deg[self.root]
    def pole(self,mask):
        if not self.accessible[self.root]:return -1
        loop=self.loops(mask);whole=[0]*self.n;roots=[(0,0)]*self.n
        for q in range(1,self.n):
            if not self.accessible[q]:whole[q]=-1;roots[q]=(-1,-1);continue
            leaf=self.length[q]==1;f=loop[q];base=[-1,-1]
            for e in (0,1):
                if leaf and f&(3<<(2*e)):base[e]=0
            for e,j,h in self.splits[q]:
                a=max(roots[j][1-e],0 if self.length[j]==1 else -1);b=whole[h]
                if a>=0 and b>=0:base[e]=max(base[e],a+b)
            if f==15:roots[q]=(max(base)+1,)*2 if max(base)>=0 else (-1,-1)
            else:roots[q]=tuple(max(base) if f&(3<<(2*e)) else base[e] for e in (0,1))
            whole[q]=max(*roots[q],0 if leaf else -1)
        return whole[self.root]

def check():
    from mesh_extrema import max_count
    from mesh_growth import pole_orders
    from mesh_algebraic import bounded
    for k in (1,2):
        for tau in permutations(range(k)):
            G=Geometry(tau)
            for m in range(1<<((k+1)**2)):
                d=G.degree(m);p=G.pole(m)
                assert p==pole_orders(profile(tau,m))[0](1),(tau,m,p)
                if k==1:assert d==int(not bounded(m)),(m,d)
                else:
                    M=m if tau==(0,1) else sum(1<<(3*i+2-j) for i in range(3) for j in range(3) if m>>(3*i+j)&1)
                    x=max_count(M,20);want=2 if x>=100 else 1 if x>=10 else 0
                    assert d==want,(tau,m,d,want)
    rng=random.Random(14141201)
    for _ in range(300):
        k=rng.randrange(3,8);tau=list(range(k));rng.shuffle(tau);tau=tuple(tau);m=rng.randrange(1<<((k+1)**2));G=Geometry(tau)
        assert G.pole(m)==pole_orders(profile(tau,m))[0](1),(tau,m,G.pole(m))
    print('1040 exhaustive length-one/two growth and mean-degree comparisons; 300 random longer mean-degree comparisons')

def census(k,representatives=None):
    out=Counter();N=1<<((k+1)**2)
    for tau in representatives or permutations(range(k)):
        G=Geometry(tau);C=Counter((G.degree(m),G.pole(m)) for m in range(N));out.update(C)
        print(''.join(str(i+1) for i in tau),sorted(C.items()),flush=True)
    print('total',sorted(out.items()))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',action='store_true');p.add_argument('--census',type=int);p.add_argument('--pattern',default='123');p.add_argument('--mask',type=int,default=0);p.add_argument('--representatives',nargs='*');a=p.parse_args()
    if a.check:check()
    elif a.census:census(a.census,[tuple(int(v)-1 for v in x) for x in a.representatives] if a.representatives else None)
    else:
        G=Geometry(tuple(int(v)-1 for v in a.pattern));print(G.intervals);print(G.degree(a.mask,True));print('mean pole order',G.pole(a.mask))
