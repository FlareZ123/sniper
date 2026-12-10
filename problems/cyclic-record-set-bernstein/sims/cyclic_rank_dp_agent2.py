#!/usr/bin/env python3
"""Integer-only pointed cyclic record DP; no polynomial integration or subset DP.

For fixed signs, canonical plus r, optional record mask, compute the entire
root-rank spectrum in O(n^3) arithmetic and O(n^2) cells.  Weights are optional
integer record marks.  The recurrence works over any commutative ring.
"""
from collections import Counter
from itertools import permutations, product


def spectrum(sign, r, mask=None, weights=None):
    n=len(sign)
    if not sign[r] or (mask is not None and not(mask>>r&1)):
        return [0]*n
    if weights is None:weights=[1]*n
    # At length t, row c contains D[a,t-c-a,c] for 0<=a<=t-c.
    old=[[1]]
    for t,i in enumerate(((r-j)%n for j in range(n-1,0,-1)),1):
        allow_flat=mask is None or not(mask>>i&1)
        allow_rec=mask is None or bool(mask>>i&1)
        prefix=[]
        for row in old:
            p=[0]
            for v in row:p.append(p[-1]+v)
            prefix.append(p)
        new=[]
        for c in range(t+1):
            row=[]
            for a in range(t-c+1):
                b=t-c-a
                v=0
                if sign[i]:
                    if allow_flat and a:v+=a*old[c][a-1]
                    if allow_rec and b:v+=weights[i]*(prefix[c][-1]-prefix[c][a])
                else:
                    if allow_flat and b:v+=b*old[c][a]
                    if allow_flat and c:v+=c*old[c-1][a]
                    if allow_rec and a:v+=weights[i]*prefix[c][a]
                row.append(v)
            new.append(row)
        old=new
    return [old[n-1-a][a] for a in range(n)]


def support(sign,r,mask):
    """Theorem: exact interval of feasible k, returned as a Python range."""
    n=len(sign)
    roots=[i for i in range(n) if mask>>i&1]
    if r not in roots or not sign[r]:return range(0)
    if len(roots)>1:
        prev=next((r-d)%n for d in range(1,n) if mask>>((r-d)%n)&1)
        if sign[prev]:return range(0)
    minus_roots=sum(not sign[i] for i in roots)
    lo=sum(sign)+minus_roots
    # The gap immediately preceding r in cyclic increasing order.
    minus_leaves=0
    for d in range(1,n):
        i=(r-d)%n
        if mask>>i&1:break
        minus_leaves+=not sign[i]
    return range(lo,n-minus_leaves+1)


def records(sign,p):
    # independent direct scan, with fixed index traversal and current root index.
    n=len(sign)
    r=max((i for i in range(n) if sign[i]),key=lambda i:p[i])
    R=1<<r;root=r
    for i in list(range(r-1,-1,-1))+list(range(n-1,r,-1)):
        if (p[i]>p[root])==bool(sign[i]):
            root=i;R|=1<<i
    return r,R,p[r]-1


def certify(max_n=7):
    counts=Counter()
    for n in range(2,max_n+1):
        for sign in product((False,True),repeat=n):
            if all(sign) or not any(sign):continue
            hist=Counter(records(sign,p) for p in permutations(range(1,n+1)))
            counts['orientations']+=1;counts['permutations']+=sum(hist.values())
            for r in range(n):
                if not sign[r]:continue
                weighted=[0]*n;weights=[i+2 for i in range(n)]
                for mask in range(1<<n):
                    if not(mask>>r&1):continue
                    v=spectrum(sign,r,mask)
                    assert v==[hist[r,mask,k] for k in range(n)],(sign,r,mask,v)
                    assert [k+1 for k,x in enumerate(v) if x]==list(support(sign,r,mask)),(sign,r,mask,v)
                    counts['pointed spectra']+=1
                    w=1
                    for i in range(n):
                        if i!=r and mask>>i&1:w*=weights[i]
                    for k,x in enumerate(v):weighted[k]+=w*x
                assert weighted==spectrum(sign,r,weights=weights)
        print(n,dict(counts),flush=True)
    return counts

if __name__=='__main__':
    import sys
    certify(int(sys.argv[1]) if len(sys.argv)>1 else 7)
