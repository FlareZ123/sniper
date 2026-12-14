#!/usr/bin/env python3
"""Exact first-spatial-digit compatibility for the six-primary C3 coatom residuals."""
from itertools import product
from six_private_coatom14 import PAIRS, vp

PROFILES = [(5,13,-2,1,13),(5,14,-1,2,7),(5,34,-11,2,17),
            (5,37,-8,1,37),(5,38,-7,2,19),(5,41,-4,1,41),
            (5,43,-2,1,43),(5,46,1,2,23),(7,11,-7,1,11)]

def options(p, foreign, X, T):
    vals=(0,X,T)
    t={z:sum(vals[i] for i in z) for z in PAIRS}
    res={z:tuple(sorted(vals[i]%p for i in z)) for z in PAIRS}
    S=1+max(vp(a-b,p) for a in set(t.values()) for b in set(t.values()) if a!=b)
    M=32//foreign
    out={}
    for first in PAIRS:
        if first==(0,0): continue
        if (first[0]==first[1] or first==(1,2)) and max(abs(p*foreign*vals[i]) for i in first)>32*p: continue
        grp=tuple(z for z in PAIRS if res[z]==res[first])
        for suffix in product(grp,repeat=S-1):
            states=(first,)+suffix
            if not all(any(k in z for z in states) for k in (1,2)): continue
            tr=(0,)+tuple(t[z] for z in states)
            nxt=0; digits=[]
            for i in range(S,0,-1):
                delta=tr[i]-tr[i-1]; pw=p**(i-1)
                if delta%pw: break
                nxt+=delta//pw
                if abs(nxt)>M: break
                digits.append(foreign*nxt)
            else:
                ds=tuple(reversed(digits))
                out.setdefault(ds[0],[]).append((states,ds))
    return out

def cube_witness(a):
    """Free 3-primary slab; unit anchors on the other three factors.
    a_i = x_i - y_ij - y_ik + z, with all seven f-digits in [-8,8].
    """
    if max(a)-min(a)>32: return None
    if any(abs(a[i]+a[j]-a[k])>48 for i,j,k in ((0,1,2),(0,2,1),(1,2,0))): return None
    for y01,y02,y12,z in product(range(-8,9),repeat=4):
        x=(a[0]+y01+y02-z,a[1]+y01+y12-z,a[2]+y02+y12-z)
        if all(abs(v)<=8 for v in x): return (*x,y01,y02,y12,z)
    return None

if __name__=='__main__':
    for r,X,T,mu,q in PROFILES:
        ap=options(3,r,X,T); ar=options(r,3,X,T)
        m=3*r*mu; aq=[m]+([2*m] if 2*m<=32 else [])
        combos=list(product(sorted(ap),sorted(ar),aq))
        survivors=[(a,cube_witness(a)) for a in combos if cube_witness(a) is not None]
        print((r,X,T),'first digits',sorted(ap),sorted(ar),aq,'survivors',survivors)
        for a,w in survivors:
            print('  rank witnesses',ap[a[0]],ar[a[1]])
