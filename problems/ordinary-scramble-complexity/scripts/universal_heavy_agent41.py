#!/usr/bin/env python3
"""Diagnostics for universal directional heavy-port necessity and explicit star gap."""
from itertools import combinations
from random import Random
from functools import lru_cache
from check_heavy_port_agent41 import masks, adj, components, cut, gadget, heavy

def exact(n,edges,A,h,r,eligible=None):
    if n<h:return False
    U=(1<<n)-1; a=adj(n,edges)
    big=adj(n,[(u,v,w) for u,v,w in edges if w>=r]); blocks=list(components(big,U))
    cuts=[]
    for i in range(1,(1<<len(blocks))-1,2):
        S=sum(B for j,B in enumerate(blocks) if i>>j&1)
        if cut(edges,S)<r:cuts.append(S)
    @lru_cache(None)
    def sig(C):
        pos=neg=0
        for i,S in enumerate(cuts):
            if C&~S==0:pos|=1<<i
            elif C&S==0:neg|=1<<i
        return pos,neg
    domains=set()
    for D in masks(n,h-1):
        opts=set(sig(C) for C in components(a,U^D) if C&A and (eligible is None or eligible(C&A)))
        if not opts:return False
        if (0,0) in opts:continue
        opts={x for x in opts if not any(y!=x and y[0]&~x[0]==0 and y[1]&~x[1]==0 for y in opts)}
        domains.add(tuple(sorted(opts)))
    domains=tuple(domains)
    @lru_cache(None)
    def search(pos,neg):
        best=None
        for opts in domains:
            compatible=[]
            for x,y in opts:
                if x&neg or y&pos:continue
                if x&~pos==0 and y&~neg==0:break
                compatible.append((x,y))
            else:
                if not compatible:return False
                if best is None or len(compatible)<len(best):best=compatible
        return best is None or any(search(pos|x,neg|y) for x,y in best)
    return search(0,0)

def make(p,d,k,B_edges,nB,portloc,c):
    s=p-d;m=k-d-1;nA=p+m
    ea=heavy(range(p,nA),k)+[(i,p+i%m,c) for i in range(p)]
    eb=[(nA+u,nA+v,w) for u,v,w in B_edges]
    att=[(i,nA+portloc[i],1) for i in range(p)]
    return nA,nB,ea,eb,att

def deficiency(p,nB,edges,ports):
    a=adj(nB,edges);U=(1<<nB)-1
    for d in range(p):
        for D in masks(nB,d):
            if all(sum(1 for v in ports if C>>v&1)<p-d for C in components(a,U^D)):
                return d,D
    return None

def main():
    cnt=0
    for p,k in [(3,k) for k in range(5,11)]+[(4,k) for k in [7,9,10]]+[(5,9),(5,12)]:
        d=1;s=p-d;q=k-p;t=(q+s-1)//s
        if t*(s-1)>=q:continue
        nA,nB,ea,eb,att=make(p,d,k,[(i,p,k) for i in range(p)],p+1,list(range(p)),t+1)
        n=nA+nB;A=(1<<nA)-1;ng,eg=gadget(nA,ea,att,k)
        assert exact(n,ea+eb+att,A,k-1,k-1) and not exact(n,ea+eb+att,(1<<n)-1,k,k)
        assert exact(ng,eg,A,k,k) and not exact(ng,eg,(1<<ng)-1,k+1,k+1)
        print('star gap',p,k,'t',t,'values',k-1,k,flush=True);cnt+=1
    rng=Random(410512);tests=0;root_tests=0
    for _ in range(25):
        p=rng.choice([3,4]);nB=rng.randrange(p,p+2)
        B=[(v,rng.randrange(v),p+1) for v in range(1,nB)]
        for u,v in combinations(range(nB),2):
            if rng.random()<.1:B.append((u,v,p+1))
        ports=rng.sample(range(nB),p);bad=deficiency(p,nB,B,ports)
        if bad is None:continue
        d,D=bad;s=p-d;k=p+s
        nA,nB,ea,eb,att=make(p,d,k,B,nB,ports,2);A=(1<<nA)-1;ng,eg=gadget(nA,ea,att,k)
        assert not exact(nA+nB,ea+eb+att,A,k,k)
        assert exact(ng,eg,A,k,k);tests+=1
        k=p+1;nA,nB,ea,eb,att=make(p,d,k,B,nB,ports,k);A=(1<<nA)-1;ng,eg=gadget(nA,ea,att,k)
        T=(1<<p)-1;Z=A^T
        pred=lambda S: bool(S&Z) or (S&T).bit_count()>=s
        assert not exact(nA+nB,ea+eb+att,A,k,k,pred)
        assert exact(ng,eg,A,k,k,pred);root_tests+=1
    print('PASS star_gap_pairs',cnt,'ordinary_directional_testers',tests,'fixed_threshold_multiroot_testers',root_tests,flush=True)
if __name__=='__main__':main()
