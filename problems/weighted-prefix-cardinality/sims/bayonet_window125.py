#!/usr/bin/env python3
"""Finite relative-window certificate for saturated bayonet critical tails.

Uses only integer arithmetic and exhaustive search.  See manuscript for the
finite-type reduction and the necessary difference-cut criterion.
"""
import argparse
from collections import Counter
from functools import lru_cache
from itertools import combinations

@lru_cache(None)
def tilings(m):
    out=[]
    def walk(s,A,B,T):
        while s<m and s in T:s+=1
        if s==m:out.append((A,B));return
        for side in (0,1) if s!=1 else (0,):
            add={s+x for x in (B if side==0 else A)}
            if T.isdisjoint(add):
                walk(s+1,A+(s,) if side==0 else A,B+(s,) if side==1 else B,T|add)
    walk(1,(0,),(0,),{0})
    return out

def shapes(L):
    """All local digit types, up to swapping the two axes."""
    found=set()
    def rec(W,A,B,side):
        p0=L//W+1
        def extend(p):
            if side==0:return tuple(a+j*W for j in range(p) for a in A),B
            return A,tuple(b+j*W for j in range(p) for b in B)
        for p in (p0,p0+1):
            AA,BB=extend(p);w=p*W
            for i,(U,V) in enumerate(((AA,BB),(BB,AA))):
                # i is the high partial axis; reverse both axes if needed.
                smallU=tuple(x for x in U if x<=2*L)
                smallV=tuple(x for x in V if x<=2*L)
                if i==side:
                    # Translate the last partial W-subblock instead of the w-block.
                    highU=tuple(x for x in U if x<W)
                    opp=tuple(x for x in V if x<W)
                    end=W
                else:
                    highU=U;opp=V;end=w
                for r in range(1,min(W,max(highU)+1)):
                    if i==side and r>=W:continue
                    h=tuple(x for x in highU if x<r)
                    window=min(L+1,end-r)
                    if window<=0:continue
                    # The partial high axis is exactly the digit prefix; opp may
                    # extend to 2L, which suffices for all window sums.
                    rep=tuple(sorted((a+b,a,b) for a in h for b in opp if r<=a+b<r+window))
                    # small axes are lower digit subsets only; no need to know
                    # higher axis entries.  Store the actual partial high prefix.
                    key=(smallU,smallV,h,r,window,rep)
                    found.add(key)
        for p in range(2,p0):
            AA,BB=extend(p)
            rec(W*p,AA,BB,1-side)
    rec(1,(0,),(0,),0)
    return sorted(found)

def edge(p,q):
    return abs(p[0]-q[0]),abs(p[1]-q[1])

class Graph:
    def __init__(self,points,base):
        # The necessary compatibility test uses an exact finite graph.
        self.points=points
        self.base_edges={edge(a,b) for a,b in combinations(base,2)}
        self.forced=[{edge(p,b) for b in base if p!=b} for p in points]
        self.pair={}
        self.base=tuple(sorted(self.base_edges))
    def add(self,E,p,chosen):
        F=E|self.forced[p]
        for q in chosen:
            if p==q:return None
            k=(min(p,q),max(p,q))
            if k not in self.pair:self.pair[k]=edge(self.points[p],self.points[q])
            F.add(self.pair[k])
        return F if cut_ok(F) else None

def cut_ok(edges):
    reach={0}; adj={}
    for i,j in edges:adj.setdefault(i,[]).append(j)
    stack=[0]
    while stack:
        i=stack.pop()
        for j in adj.get(i,()):
            if j==0:return False
            if j not in reach:reach.add(j);stack.append(j)
    return True

def profile(L,t):
    # Upper caps for every relative sum, including absent top-adjacent rows.
    a=[0]+[1]*(L-1)+[6 if t<2 else 7]
    if t==0:a[L-1]=0
    elif t==1:a[L-2]=0
    else:a[L-2]=a[L-1]=0
    assert sum(a)==L+4
    return a

def slot_options(A,B,m,L,T,slots,base):
    V=m+L
    a0=tuple(a for a in A if a<=L)
    b0=tuple(b for b in B if b<=L)
    # T is a dict of known exact representations at the window slots.
    # Small digit decompositions are known and unique, regardless of high offset.
    small={a+b:(a,b) for a in a0 for b in b0 if a+b<=L}
    assert len(small)==L+1
    opts={};allpoints=set();J=set()
    for c in slots:
        rr=set();ee=set()
        if c in T:
            a,b=T[c]
            for s,(v,u) in small.items():
                if m<c+s<=V:rr.add((a+u,b+v))
        # Exterior candidates. H is always in the window if slots form an
        # initial interval [m,...]. Therefore membership in T is exact.
        for s,(a,b) in small.items():
            H=c-b;t=V-c-a
            if t>=0 and H>=m and H not in T and H+t>m:
                x,y=small[t]
                if c not in T or (T[c][0]+y>=m and b>0):ee.add((H,t))
            H=c-a;t=V-c-b
            if t>=0 and H>=m and H not in T and H+t>m:
                x,y=small[t]
                if c not in T or (T[c][1]+x>=m and a>0):ee.add((t,H))
        # In the relaxed large case R candidates may not actually have both
        # coordinates represented. This only adds options; deduplicate below.
        if rr and ee:J.add(c)
        opts[c]=(rr,ee);allpoints.update(rr|ee)
    if len(J)<3:return None
    pts=sorted(allpoints);ids={p:i for i,p in enumerate(pts)}
    g=Graph(pts,base)
    assert cut_ok(g.base_edges)
    good=[cut_ok(g.base_edges|e) for e in g.forced]
    o={}
    for c,(rs,es) in opts.items():
        R=tuple(sorted(ids[p] for p in rs if good[ids[p]]));E=tuple(sorted(ids[p] for p in es if good[ids[p]]))
        doubles=[]
        for a in R:
            for b in E:
                if a==b:continue
                f=g.base_edges|g.forced[a]|g.forced[b]|{edge(pts[a],pts[b])}
                if cut_ok(f):doubles.append((a,b))
        o[c]=(tuple(sorted(set(R)|set(E))),tuple(doubles))
    return g,o,len(J)

def solve(g,options,m,L,t,target):
    caps=profile(L,t);row=[sum(p)-m for p in g.points]
    opts={c:[(p,) for p in sing if caps[row[p]]]+[p for p in dbl if caps[row[p[0]]] and caps[row[p[1]]] and (row[p[0]]!=row[p[1]] or caps[row[p[0]]]>=2)] for c,(sing,dbl) in options.items()}
    # Every empty slot costs one unit of excess.  This DFS considers both
    # singles and doubles, unlike a search for three doubles alone.
    if sum(max(map(len,v),default=0) for v in opts.values())<target:return None,0
    nodes=0
    def extend(chosen,E,counts,group):
        for p in group:
            if p in chosen or counts[row[p]]>=caps[row[p]]:return None
            F=g.add(E,p,chosen)
            if F is None:return None
            chosen=chosen+(p,);E=F;counts=counts.copy();counts[row[p]]+=1
        return chosen,E,counts
    def dfs(chosen,E,counts,rem):
        nonlocal nodes
        nodes+=1
        need=target-len(chosen)
        if need<=0:return chosen
        if sum(max(map(len,v),default=0) for v in rem.values())<need:return None
        live={};best=None;potential=0
        for c,groups in rem.items():
            good=[]
            for p in groups:
                x=extend(chosen,E,counts,p)
                if x is not None:good.append((p,x))
            cap=max((len(p) for p,_ in good),default=0);potential+=cap
            live[c]=(good,cap)
        if potential<need:return None
        # Prefer constrained slots with little slack; choices of size 2 first.
        best=min(live,key=lambda c:(len(live[c][0]),-live[c][1],c))
        good,cap=live[best]
        rest={c:[p for p,_ in v] for c,(v,k) in live.items() if c!=best}
        for p,(P,F,C) in sorted(good,key=lambda z:(-len(z[0]),z[0])):
            w=dfs(P,F,C,rest)
            if w is not None:return w
        if potential-cap>=need:return dfs(chosen,E,counts,rest)
        return None
    w=dfs((),g.base_edges,[0]*(L+1),opts)
    return None if w is None else tuple(g.points[p] for p in w),nodes

def run(L,stop=False):
    stat=Counter();survivors=[]
    def check(kind,A,B,m,slots,T,base,label):
        stat[kind+'_shapes']+=1
        r=slot_options(A,B,m,L,T,slots,base)
        if r is None:return False
        g,o,J=r
        stat[kind+'_J3']+=1
        if sum(bool(d) for s,d in o.values())<3:return False
        stat[kind+'_doubles3']+=1
        for t in range(3):
            w,n=solve(g,o,m,L,t,len(slots)+3);stat[kind+'_nodes']+=n
            if w is not None:
                survivors.append((kind,label,t,w));stat[kind+'_survives']+=1
                if stop:return True
        return False
    for m in range(L+1,3*L+1):
        for A,B in tilings(m):
            T={a+b:(a,b) for a in A for b in B}
            assert len(T)==len(A)*len(B)
            slots=range(m,m+L+1)
            base=[(a,b) for a in A for b in B if a+b<m]
            if check('small',A,B,m,slots,T,base,(m,A,B)):return stat,survivors
    for U,B,h,r,window,rep in shapes(L):
        Q=10*L+100;m=Q+r;A=U+tuple(Q+a for a in h)
        T={Q+c:(Q+a,b) for c,a,b in rep}
        slots=range(m,m+window)
        # Only known mandatory products are used.  All lower coordinates are
        # at most 2L, all lower sums at most 3L, and actual m>3L.
        base=[(a,b) for a in U for b in B if a+b<=3*L]
        base += [(Q+a,b) for a in h for b in B if a+b<r]
        if check('large',A,B,m,slots,T,base,(U,B,h,r,window,rep)):return stat,survivors
    return stat,survivors

def main():
    p=argparse.ArgumentParser();p.add_argument('gaps',type=int,nargs='+');p.add_argument('--stop',action='store_true');p.add_argument('--require-unsat',action='store_true');a=p.parse_args()
    for L in a.gaps:
        stat,s=run(L,a.stop)
        print('gap',L,dict(stat),'survivors',len(s),flush=True)
        for item in s[:5]:print(item,flush=True)
        if a.require_unsat:assert not s,(L,len(s))

if __name__=='__main__':main()
