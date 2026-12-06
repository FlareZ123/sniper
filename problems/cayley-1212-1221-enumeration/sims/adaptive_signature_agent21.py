#!/usr/bin/env python3
"""Variable-spacing saturated signature witness checker (standard library)."""
from bisect import bisect_left
from collections import defaultdict
from math import ceil, log
from random import Random
from full_signature_agent21 import intervals, literal, make_sig, dyck_random


def spacing(r, D, K):
    ds = [D + ceil(K * log(1 + min(i, r-1-i))) for i in range(r)]
    out = [0]
    while out[-1] < r-1:
        i = out[-1]
        if r-1-i < ds[i]:
            assert len(out) >= 2
            out[-1] = r-1
            break
        out.append(i + ds[i])
    assert all(ds[i] <= j-i <= 3*ds[i] for i,j in zip(out,out[1:]))
    return out, ds


def gap_requirements(signs, ids, ds):
    """Find deterministic subwindows guaranteed by the geometry proof."""
    iv = intervals(signs)
    windows = [(iv[0][0],ds[0])]
    assert iv[0][1] - iv[0][0] >= ds[0]
    for i,j in zip(ids,ids[1:]):
        if iv[i][1] - iv[j][0] < ds[i]:
            return None
        assert iv[j][1] - iv[i][1] >= ds[i]
        windows.extend([(iv[j][0],ds[i]),(iv[i][1],ds[i])])
    return windows


def construct(sig, ids, k=None):
    """General selected-root construction, with variable spacings."""
    r = sig.count('+')
    iv = intervals(sig)
    O = [i for i,c in enumerate(sig) if c=='o']
    total = len(O)
    core = total-total%3
    low = (total+2)//3
    chosen = set(ids)
    rank = {i:low+j+1 for j,i in enumerate(ids)}
    rank.update({i:low+len(ids)+j+1 for j,i in enumerate(i for i in range(r) if i not in chosen)})
    w = [0]*len(sig)
    for i,(f,l) in enumerate(iv): w[f]=w[l]=rank[i]
    cut=0; prev=-1; avail=core//3
    for i in ids:
        f,l=iv[i]; nxt=bisect_left(O,l); nxt-=nxt%3
        pp=O[cut:nxt]
        assert len(pp)>=3 and len(pp)%3==0 and f<pp[0]<pp[-1]<l
        fresh=[p for p in pp if p>prev]
        assert len(fresh)>=3
        mark=fresh[1]; parent=rank[i]
        while pp:
            assert mark in pp[1:-1]
            w[pp[0]]=w[pp[-1]]=avail; w[mark]=parent
            parent=avail; avail-=1
            pp=[p for p in pp[1:-1] if p!=mark]
            if pp: mark=pp[1]
        cut=nxt;prev=l
    assert cut==core and avail==0
    for p in O[core:]: w[p]=low
    assert all(w)
    assert literal(w)==(sig,int(total%3==1),core//3)
    if k is None: return w
    assert r+low<=k<=r+total
    label=r+low
    p=defaultdict(list)
    for i,a in enumerate(w): p[a].append(i)
    for a in list(p):
        for j in p[a][1:-1]:
            if label==k:break
            label+=1; w[j]=label
    for a in range(1,low+1):
        if label==k:break
        if len(p[a])>=2:
            label+=1;w[p[a][-1]]=label
    assert label==k and len(set(w))==k
    assert literal(w)[0]==sig
    return w


def main():
    rng=Random(6212122); done=0; skipped=0; widths=set(); marker_count=0; near=0
    for D,K,H in [(2,1,32),(3,2,64),(5,3,100)]:
        for rep in range(140):
            r=H+rng.randrange(20,201)
            ids,ds=spacing(r,D,K)
            signs='+'*H+dyck_random(r-H,rng)+'-'*H
            windows=gap_requirements(signs,ids,ds)
            if windows is None:
                skipped+=1;continue
            gaps=[rng.randrange(5) for _ in range(2*r-1)]
            for i,d in windows:
                lack=max(0,7-sum(gaps[i:i+d])); gaps[i+rng.randrange(d)]+=lack
            gaps[-1]+=(rep-sum(gaps))%3
            assert all(sum(gaps[i:i+d])>=7 for i,d in windows)
            sig=make_sig(signs,gaps); O=sum(gaps)
            construct(sig,ids); construct(sig,ids,r+rng.randrange((O+2)//3,O+1))
            done+=2; marker_count+=O//3; widths.update(j-i for i,j in zip(ids,ids[1:]))
            if len(set(j-i for i,j in zip(ids,ids[1:])))>1: near+=1
    assert done>=700 and near>=300 and len(widths)>8
    print('PASS',done,'adaptive realizations;',marker_count,'base markers;',near,'nonconstant selections;',len(widths),'step lengths;',skipped,'rejected candidates')

if __name__=='__main__': main()
