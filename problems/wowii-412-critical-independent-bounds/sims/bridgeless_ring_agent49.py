#!/usr/bin/env python3
"""Finite diagnostics for the analytic 2-connected chorded-ring theorem."""
from itertools import product

def local_table(k,p,j):
    n=2*k; nb=[0]*n
    def edge(a,b):
        nb[a]|=1<<b; nb[b]|=1<<a
    for i in range(k):
        edge(i,k+i); edge((i+1)%k,k+i)
    edge(k,k+p)
    u=k+j; full=(1<<n)-1; exempt=1|(1<<u)
    def masks(neigh):
        out=[0]*(1<<len(neigh))
        for s in range(1,len(out)):
            bit=s&-s; out[s]=out[s^bit]|neigh[bit.bit_length()-1]
        return out
    dx=masks(nb[:k]); dy=masks(nb[k:]); tab={}
    core=(1<<k)-1
    for y,dy0 in enumerate(dy):
        if (dy0|1)&core!=core: continue
        for x,dx0 in enumerate(dx):
            dom=dx0|dy0
            if dom|exempt!=full: continue
            state=(bool(x&1),bool(y>>j&1),not bool(dom&1),not bool(dom>>u&1))
            cost=x.bit_count()+y.bit_count()
            tab[state]=min(tab.get(state,n+1),cost)
    return tab

def ring_min(tab,d):
    blocks={}
    for (a,wa),(b,wb),q in product(tab.items(),tab.items(),(0,1)):
        if not (a[0] or b[0]): continue
        if not q and (a[2] or b[2]): continue
        x=(a[1],a[3]); y=(b[1],b[3]); w=wa+wb+q
        blocks[x,y]=min(blocks.get((x,y),10**9),w)
    def ok(y,x): return (y[0] or not x[1]) and (x[0] or not y[1])
    best=10**9
    for start in {x for x,y in blocks}:
        dp={y:w for (x,y),w in blocks.items() if x==start}
        for _ in range(d-1):
            nxt={}
            for (x,y),w in blocks.items():
                for z,old in dp.items():
                    if ok(z,x): nxt[y]=min(nxt.get(y,10**9),old+w)
            dp=nxt
        best=min(best,min((w for y,w in dp.items() if ok(y,start)),default=10**9))
    return best

def main():
    count=0; rings=0
    for k in (5,7,9,11):
        for p,j in product(range(2,k,2),repeat=2):
            if p==j or p==k-1: continue
            tab=local_table(k,p,j)
            assert all(w>=k-1 for w in tab.values())
            for (r,u,rr,uu),w in tab.items():
                if w==k-1: assert (r,u,rr,uu)==(False,False,True,True)
                if r and (u or not rr): assert w>=k+1
            for d in range(1,10):
                assert ring_min(tab,d)==2*k*d+(d+2)//3,(k,p,j,d)
                rings+=1
            count+=1
    print(f'PASS {count} local tables, {rings} exact cyclic transfer minima')
if __name__=='__main__': main()
