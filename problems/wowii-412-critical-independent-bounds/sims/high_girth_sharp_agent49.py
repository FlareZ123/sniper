#!/usr/bin/env python3
"""Exact finite diagnostics for the chorded-cycle and two-gadget theorem."""
def tables(k, p, pair=False):
    a = 2*k if pair else k
    b = a + int(pair)
    cn = [0]*a; bn = [0]*b; bb = [0]*b
    for off in range(0,a,k):
        for i in range(k):
            j=off+i; u=off+i; v=off+(i+1)%k
            bn[j] = (1<<u)|(1<<v)
        bb[off]=1<<(off+p); bb[off+p]=1<<off
    if pair: bn[-1]=1|(1<<k)
    for j,m in enumerate(bn):
        for i in range(a):
            if m>>i&1:cn[i]|=1<<j
    def unions(masks):
        z=[0]*(1<<len(masks))
        for s in range(1,len(z)):
            l=s&-s; z[s]=z[s^l]|masks[l.bit_length()-1]
        return z
    C=unions(cn); B=unions(bn); BB=unions(bb)
    ac=(1<<a)-1; bc=(1<<b)-1
    # Strict Hall characterization of a unique maximum independent set.
    for y in range(1,1<<b):
        if not (y&BB[y]): assert B[y].bit_count()>y.bit_count(),(k,p,pair,y)
    # Cheapest X (unrestricted and with root selected) covering required B mask.
    best=[a+1]*(1<<b); root=[a+1]*(1<<b)
    for x,m in enumerate(C):
        t=x.bit_count(); best[m]=min(best[m],t)
        if x&1:root[m]=min(root[m],t)
    for i in range(b):
        for m in range(1<<b):
            if not m>>i&1:
                best[m]=min(best[m],best[m|1<<i]); root[m]=min(root[m],root[m|1<<i])
    relaxed=forced_relaxed=full=forced_full=a+b+1
    for y,m in enumerate(B):
        if m|1!=ac:continue
        r=bc&~BB[y]; t=y.bit_count(); z=t+best[r]; w=t+root[r]
        relaxed=min(relaxed,z); forced_relaxed=min(forced_relaxed,w)
        if m==ac:full=min(full,z); forced_full=min(forced_full,w)
    return relaxed,forced_relaxed,full,forced_full

if __name__=='__main__':
    n=0
    for k in range(3,14,2):
        for p in range(2,k,2):
            if p==k-1: continue # disjoint chord endpoints (triangle-free)
            r,fr,f,ff=tables(k,p)
            assert (r,fr,f,ff)==(k,k,k,k+1),(k,p,r,fr,f,ff)
            n+=1
    # k=3, p=2 has adjacent chord endpoints (subcubic 13-vertex pair).
    assert tables(3,2)==(3,3,3,4)
    assert tables(3,2,True)[2]==7
    assert tables(5,2,True)[2]==11
    print(f'PASS: {n} triangle-free rooted cases, triangular root, both full pair bases; strict Hall and exact TD by split masks.')
