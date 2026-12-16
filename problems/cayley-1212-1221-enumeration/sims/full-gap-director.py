#!/usr/bin/env python3
"""Maximal-span signature DP for the full 1221 fixed-maximum OGF.
Python integers are exact.  A state is a word over '+', '-', 'o' representing
maximal nondegenerate endpoints and all other retained events.
"""
from collections import defaultdict, Counter
from itertools import product
from math import comb
import sys

def coverage(s):
    f=[];l=[];a=0;closed=0;active=[0];ids=[]
    for h,c in enumerate(s,1):
        if c=='+':
            b=len(f);f.append(h);l.append(-1);a|=1<<b;ids.append(b)
        elif c=='-':
            l[closed]=h;a&=~(1<<closed);ids.append(closed);closed+=1
        else:ids.append(-1)
        active.append(a)
    assert a==0 and closed==len(f)
    return f,l,active,ids

def transitions(s):
    f,l,a,ids=coverage(s);L=len(s);r=len(f)
    # Singleton (its one endpoint is constrained iff the gap is covered).
    for i in range(L+1):
        yield s[:i]+'o'+s[i:],int(bool(a[i])),1
    for i in range(L+1):
        for j in range(i,L+1):
            if a[i]&a[j]:continue
            swallowed=sum(1<<b for b in range(r) if i<f[b] and l[b]<=j)
            eligible=[h for h in range(i+1,j) if a[h] and not (a[h]&~swallowed)]
            # Skip/take recurrence for pairwise-disjoint active sets.
            dp={j:[1]}
            eligible_set=set(eligible)
            for h in range(j-1,i,-1):
                p=dp[h+1][:]
                if h in eligible_set:
                    end=max(l[b] for b in range(r) if a[h]>>b&1)
                    q=dp[end]
                    if len(p)<len(q)+1:p.extend([0]*(len(q)+1-len(p)))
                    for d,v in enumerate(q):p[d+1]+=v
                dp[h]=p
            ways=dp[i+1] if i<j else [1]
            # Swallowed endpoints no longer maximal; all marker locations
            # are in the same new k-only run of gaps.  Insert q copies of o
            # at a canonical gap in the signature, not in the actual word.
            t=''.join('o' if b>=0 and swallowed>>b&1 else c for c,b in zip(s,ids))
            d=int(bool(a[i]))+int(bool(a[j]))
            for q,v in enumerate(ways):
                if not v:continue
                if q:
                    h=eligible[0];u=t[:i]+'+'+t[i:h]+'o'*q+t[h:j]+'-'+t[j:]
                else:u=t[:i]+'+'+t[i:j]+'-'+t[j:]
                yield u,d,v

def solve(K,full_poly=False):
    states={'':[1]}
    for k in range(1,K+1):
        nxt={}
        for s,p in states.items():
            for u,d,w in transitions(s):
                if not full_poly:d=0
                q=nxt.get(u)
                if q is None:q=nxt[u]=[0]*(len(p)+d)
                if len(q)<len(p)+d:q.extend([0]*(len(p)+d-len(q)))
                for i,v in enumerate(p):q[i+d]+=w*v
        states=nxt
        terms=Counter()
        for s,p in states.items():
            g=sum(bool(x) for x in coverage(s)[2])
            terms[len(s),g]+=sum(p)
        target='+'+'o'*(3*k-3)+'-'
        lead=states[target]
        print(k,'states',len(states),'events',sum(terms.values()),'lead',lead,'rational terms',len(terms),flush=True)
        # Direct literal full-word census independently checks every length <=7 for k<=4.
        if k<=4:
            for n in range(k,8):
                expected=sum(c*(comb(n-L+g-1,g-1) if g>0 and n>=L else int(g==0 and n==L)) for (L,g),c in terms.items())
                found=0
                for w in product(range(k),repeat=n):
                    if len(set(w))<k:continue
                    if any(sum(w[i]>x and w[i]==y for i in range(w.index(x)+1,n-1-w[::-1].index(x)))>1 for x in range(k) for y in range(x+1,k)):continue
                    found+=1
                assert found==expected,(k,n,found,expected)
            print('literal PASS',k,flush=True)
        yield k,states,terms

if __name__=='__main__':
    for _ in solve(int(sys.argv[1]) if len(sys.argv)>1 else 5,True):pass
