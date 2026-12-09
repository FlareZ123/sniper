#!/usr/bin/env python3
"""Exact unrestricted 1221 signature diagnostic and dense saturated constructor.

Python 3 standard library only.  The finite computations are not premises
of the all-k state-growth theorem.  Run with optional max stage (default 7).
"""
from bisect import bisect_left
from collections import defaultdict
from functools import lru_cache
from math import comb
import random
import sys


def intervals(sig):
    return list(zip((i for i,c in enumerate(sig) if c=='+'),
                    (i for i,c in enumerate(sig) if c=='-')))


def next_sigs(sig):
    """Independent set-only replay of maximum insertion; no labelled weights."""
    n=len(sig); iv=intervals(sig)
    active=[frozenset(a for a,(f,l) in enumerate(iv) if f<i<=l)
            for i in range(n+1)]
    for i in range(n+1):
        yield sig[:i]+'o'+sig[i:]
        for j in range(i,n+1):
            if active[i]&active[j]:
                continue
            swallowed={a for a,(f,l) in enumerate(iv) if i<=f and l<j}
            eligible=[h for h in range(i+1,j) if active[h] and active[h]<=swallowed]
            # Greedy earliest finish: FIFO implies latest closing endpoint
            # of the active set is nondecreasing. All cardinalities 0..q occur.
            q=0; finish=0
            for h in eligible:
                if h<finish:
                    continue
                q+=1; finish=max(iv[a][1]+1 for a in active[h])
            old=list(sig)
            for a in swallowed:
                f,l=iv[a]; old[f]=old[l]='o'
            for k in range(q+1):
                v=old[:i]+['+']+old[i:j]+['-']+old[j:]
                if k:
                    h=eligible[0]; v[h+1:h+1]=['o']*k
                yield ''.join(v)


def literal(w):
    """Return signature, singleton count, marker count; assert literal avoidance."""
    pos=defaultdict(list)
    for i,a in enumerate(w): pos[a].append(i)
    assert sorted(pos)==list(range(1,len(pos)+1))
    iv={a:(p[0],p[-1]) for a,p in pos.items()}
    roots=[a for a,(f,l) in iv.items() if f<l and
           not any(g<f<l<h for g,h in iv.values())]
    out=['o']*len(w)
    for a in roots:
        f,l=iv[a];out[f]='+';out[l]='-'
    markers=0
    for a,(f,l) in iv.items():
        seen=set()
        for b in w[f+1:l]:
            if b>a:
                assert b not in seen, ('1221',a,b,w)
                seen.add(b)
        for p in pos[a][1:-1]:
            assert any(b<a and g<p<h for b,(g,h) in iv.items())
            markers+=1
    return ''.join(out),sum(len(p)==1 for p in pos.values()),markers


def make_sig(signs, gaps):
    assert len(gaps)==len(signs)-1
    return ''.join(s+'o'*g for s,g in zip(signs,gaps))+signs[-1]


def selected_indices(r,d):
    n,rem=divmod(r-1,d)
    assert n>=rem and n>=1
    out=[0]
    for i in range(n): out.append(out[-1]+d+(i<rem))
    assert out[-1]==r-1
    return out


def construct(sig,d,k=None):
    """Realize the theorem's lifted-Dyck + dense-gap sufficient criterion."""
    signs=''.join(c for c in sig if c!='o')
    r=signs.count('+'); H=2*d+2
    assert r>=H and signs.startswith('+'*H) and signs.endswith('-'*H)
    h=0
    for c in signs[H:-H]:
        h+=1 if c=='+' else -1
        assert h>=0
    assert h==0
    iv=intervals(sig); ordinary=[i for i,c in enumerate(sig) if c=='o']
    O=len(ordinary); rem=O%3; core=O-rem
    ends=[i for i,c in enumerate(sig) if c!='o']
    gaps=[b-a-1 for a,b in zip(ends,ends[1:])]
    assert all(sum(gaps[j:j+d])>=7 for j in range(len(gaps)-d+1))
    ids=selected_indices(r,d); chosen=set(ids); low=core//3+bool(rem)
    rank={i:low+j+1 for j,i in enumerate(ids)}
    rank.update({i:low+len(ids)+j+1 for j,i in enumerate(i for i in range(r) if i not in chosen)})
    w=[0]*len(sig)
    for i,(f,l) in enumerate(iv): w[f]=w[l]=rank[i]
    cut=0; prev_close=-1; avail=core//3
    for i in ids:
        f,l=iv[i]; nxt=bisect_left(ordinary,l); nxt-=nxt%3
        pp=ordinary[cut:nxt]
        assert len(pp)>=3 and len(pp)%3==0 and f<pp[0]<pp[-1]<l
        fresh=[p for p in pp if p>prev_close]
        assert len(fresh)>=3
        mark=fresh[1]; parent=rank[i]
        # Outer child has endpoints at extremal chunk positions; parent
        # marker at chosen interior. Recurse on residual positions.
        while pp:
            assert len(pp)>=3 and mark in pp[1:-1]
            w[pp[0]]=w[pp[-1]]=avail; w[mark]=parent
            parent=avail; avail-=1
            pp=[p for p in pp[1:-1] if p!=mark]
            if pp: mark=pp[1]
        cut=nxt;prev_close=l
    assert cut==core and avail==0
    if rem:
        f,l=iv[ids[-1]]
        assert all(f<p<l for p in ordinary[core:])
        for p in ordinary[core:]: w[p]=low
    assert all(w)
    assert literal(w)==(sig,int(rem==1),core//3)
    # Split interior markers first, then nonmaximal pairs. Maximal
    # endpoints never change; all labels remain packed.
    if k is None:k=r+low
    assert r+low<=k<=r+O
    label=r+low
    p=defaultdict(list)
    for i,a in enumerate(w): p[a].append(i)
    for a in list(p):
        for j in p[a][1:-1]:
            if label==k:break
            label+=1;w[j]=label
    if label<k:
        for a in range(1,low+1):
            if len(p[a])<2:continue
            if label==k:break
            label+=1;w[p[a][-1]]=label
    assert label==k and len(set(w))==k
    assert literal(w)[0]==sig
    return w


def ordered_saturated_possible(sig):
    """Exact sorted-root-chunk criterion, with no mutual root markers."""
    iv=intervals(sig); O=[i for i,c in enumerate(sig) if c=='o']; n=len(O)
    @lru_cache(None)
    def go(i,j,prevend,prevm):
        if i==len(iv): return j==n
        f,l=iv[i]
        if go(i+1,j,prevend,prevm):return True
        for b in range(j+3,n+1,3):
            if O[j]<=f or O[b-1]>=l:break
            for p in O[j+1:b-1]:
                if prevm>f and p<prevend:continue
                if go(i+1,b,l,p):return True
        return False
    return go(0,0,-1,-1)


def dyck_random(n,rng):
    # Reflection at zero is not needed for a diagnostic; uniformity not claimed.
    a=b=0; out=[]
    while b<n:
        if a<n and (a==b or rng.randrange(2)):
            a+=1;out.append('+')
        else:
            b+=1;out.append('-')
    return ''.join(out)


def main():
    maxstage=int(sys.argv[1]) if len(sys.argv)>1 else 7
    expected=[1,2,8,46,321,2528,21587,195323]
    S={''}; missed={}
    for k in range(1,maxstage+1):
        S={v for s in S for v in next_sigs(s)}
        assert len(S)==expected[k] if k<len(expected) else True
        sat=[s for s in S if s.count('o')==3*(k-s.count('+'))]
        assert all(s.count('o')<=3*(k-s.count('+')) for s in S)
        if k<=6:
            missed[k]=sorted(s for s in sat if not ordered_saturated_possible(s))
        print('stage',k,'all',len(S),'saturated',len(sat),flush=True)
    if maxstage>=6:
        assert all(not missed[k] for k in range(1,6))
        assert missed[6]==['+o+ooo+o-oo-oo-', '+oo+oo+o-ooo-o-']
    w1=[6,5,6,4,2,4,3,5,6,2,1,3,4,1,3]
    w2=[3,2,4,3,2,1,6,5,3,4,1,4,6,5,6]
    for w in [w1,w2]:
        s,ss,M=literal(w); assert ss==0 and M==3
        assert not ordered_saturated_possible(s)
    rng=random.Random(21812026); tested=0; markers=0; zeros=0
    for d in range(1,9):
        H=2*d+2
        for rep in range(100):
            r=max(H,d*d+2)+rng.randrange(1,31)
            signs='+'*H+dyck_random(r-H,rng)+'-'*H
            gaps=[rng.randrange(0,7) for _ in range(2*r-1)]
            for j in range(len(gaps)-d+1):
                lack=max(0,7-sum(gaps[j:j+d]))
                gaps[j+rng.randrange(d)]+=lack
            # Exercise each ordinary-count residue and a random exact alphabet.
            gaps[-1]+=(rep-sum(gaps))%3
            sig=make_sig(signs,gaps)
            O=sum(gaps)
            construct(sig,d); construct(sig,d,r+rng.randrange((O+2)//3,O+1))
            tested+=2; markers+=O//3; zeros+=gaps.count(0)
    print('PASS',tested,'dense constructors;',markers,'markers;',zeros,'zero gaps; exact obstruction witnesses')

if __name__=='__main__':main()
