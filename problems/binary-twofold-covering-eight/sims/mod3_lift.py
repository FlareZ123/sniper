#!/usr/bin/env python3
"""Exact lift of signed modular patterns to binary double coverings of Q8.
Uses single- and pair-character congruences, row-permutation canonicalization,
then exact parity inverse and all 256 neighborhood equations. No numerical solver.
"""
import itertools,re,sys
from collections import Counter

N=256
ext=[x|((x.bit_count()&1)<<8) for x in range(N)]
ball=[[x]+[x^(1<<i) for i in range(8)] for x in range(N)]

def check_lift(h,M):
    m,rem=divmod(9*M-512-sum(h.values()),3)
    if rem or not 0<=m<=N:return (0,0,0,0,None)
    if m>20:raise ValueError('unexpectedly large lift')
    H=M-58 # g cap, from existing max-center theorem
    allowed=[x for x in range(N) if h.get(x,0)+3<=H]
    allowed_ext={ext[x] for x in allowed}
    # Single and pair characters of parity-extended Q8 have abs eigenvalues 7,5.
    a=[sum(v*(-1)**((ext[x]>>i)&1) for x,v in h.items()) for i in range(9)]
    W=[tuple(w for w in range(m+1) if (a[i]+3*(m-2*w))%7==0) for i in range(9)]
    D=[[None]*9 for _ in range(9)]
    for i in range(9):
        for j in range(i):
            b=sum(v*(-1)**(((ext[x]>>i)^(ext[x]>>j))&1) for x,v in h.items())
            D[i][j]=D[j][i]=tuple(d for d in range(m+1) if (b+3*(m-2*d))%5==0)
    # Choose column order based on weight and pair feasibility; last bit is forced.
    # All choices equivalent mathematically; enumeration remains complete.
    from math import comb
    order=sorted(range(9),key=lambda i:(sum(comb(m,w) for w in W[i]),i))
    # At every step, a row class consists of equal assigned bit prefixes.
    # Place the ones first in each class, unique up to permutations fixing prior columns.
    nodes=0; congr=0; tested=0; valid=0; witness=None
    def recurse(cols,groups,k):
        nonlocal nodes,congr,tested,valid,witness
        nodes+=1
        i=order[k]
        if k==8:
            # Even parity, so last column is XOR of previous columns.
            c=0
            for u in cols:c^=u
            if c.bit_count() not in W[i] or any((c^v).bit_count() not in D[i][j] for j,v in zip(order,cols)):return
            full=cols+[c]
            rows=[sum(((v>>r)&1)<<j for j,v in zip(order,full)) for r in range(m)]
            if len(set(rows))!=m or any(r not in allowed_ext for r in rows):return
            congr+=1
            Z={r&255 for r in rows}
            assert all(ext[x] in rows for x in Z)
            g=[h.get(x,0)+3*(x in Z) for x in range(N)]
            assert sum(g)==9*M-512 and all(0<=v<=H for v in g)
            f=[sum(g[y]&1 for y in ball[x])&1 for x in range(N)]
            tested+=1
            if sum(f)==M and all(sum(f[y] for y in ball[x])==g[x]+2 for x in range(N)):
                valid+=1;witness=[x for x,v in enumerate(f) if v]
            return
        cap=1<<(7-k) # after choosing column, at most 2^(remaining-1) extensions
        for w in W[i]:
            # Recursion over prefix classes; preserve exact total ones.
            def choose(t,rem,mask,newgroups):
                if t==len(groups):
                    if rem:return
                    if any((mask^v).bit_count() not in D[i][j] for j,v in zip(order,cols)):return
                    recurse(cols+[mask],newgroups,k+1)
                    return
                start,n=groups[t]
                later=m-start-n
                lo=max(0,n-cap,rem-later);hi=min(n,cap,rem)
                for z in range(lo,hi+1):
                    nxt=newgroups+([(start,z)] if z else [])+([(start+z,n-z)] if n-z else [])
                    choose(t+1,rem-z,mask|(((1<<z)-1)<<start),nxt)
            choose(0,w,0,[])
    recurse([],[(0,m)] if m else [],0)
    return nodes,congr,tested,valid,witness

def main():
    hist=Counter();seen=set()
    for filename in sys.argv[1:]:
        for line in open(filename):
            if not line.startswith('solution '):continue
            pairs=tuple(sorted((int(x),1 if s=='1' else 2) for x,s in re.findall(r'(\d+):(-?1)',line)))
            if pairs in seen:continue
            seen.add(pairs);h=dict(pairs);s=len(h);neg=sum(v==2 for v in h.values())
            # Minimum support 16 already excluded in prior theorem.
            if s==16:continue
            assert all(sum(v for y,v in h.items() if (x^y).bit_count()<=2)%3==1 for x in range(N))
            for M in (62,63):
                nodes,c,t,v,w=check_lift(h,M)
                hist[(s,neg,M,'patterns')]+=1;hist[(s,neg,M,'nodes')]+=nodes;hist[(s,neg,M,'congr')]+=c;hist[(s,neg,M,'valid')]+=v
                print('s',s,'neg',neg,'M',M,'nodes',nodes,'congr',c,'valid',v,'pattern',pairs,flush=True)
                if w:print('COVER',w,flush=True)
    print('TOTALS')
    for k,v in sorted(hist.items()):print(k,v)
if __name__=='__main__':main()
