"""Exact finite backwards-horizon simulation for grasshopper rows.

No periodicity hypothesis and no infinite-tail extrapolation.
Only ordinary and greedy modes; keeps the file small for local research.
"""
import math
import json
import argparse

def tri(n):
    return n*(n+1)//2

def ceiltri(x):
    n=(math.isqrt(8*x+1)-1)//2
    return n+(tri(n)<x)

def fixed(rows,cap,greedy=False):
    nbase=ceiltri(cap+1)
    top=tri(nbase+rows-1)
    occupied=bytearray(top+1)
    starts=[]
    raw=[]
    for i in range(1,rows+1):
        m=nbase+rows-i
        bound=tri(m)
        old_bound=tri(m+1)
        s=0;k=1;used=set();terms=[];sums=[]
        while s<bound:
            while k in used:k+=1
            assert k<=len(terms)+1<=m+1
            if greedy and s+k<=bound and not occupied[s+k]:
                event=(k,)
            else:
                q=k+1
                while s+q<=bound:
                    # Row 1 has empty forbidden set beyond every bound too.
                    blocked1=occupied[s+q]
                    second=s+q+k
                    assert second<=old_bound
                    blocked2=occupied[second] if i>1 else False
                    if q not in used and not blocked1 and not blocked2:break
                    q+=1
                if s+q>bound:break
                event=(q,k)
            for a in event:
                s+=a;used.add(a);terms.append(a)
                if s<=bound:
                    assert not occupied[s]
                    sums.append(s)
            if s>bound:break
        # Current row is excluded from all its own membership queries.
        for x in sums:occupied[x]=1
        starts.append(sums[0] if sums else None)
        raw.append((terms,sums,bound))
        if i>1:assert starts[-1] is None or starts[-2]<starts[-1]
    return starts,raw,occupied[:cap+2]

def complete(cap,greedy=False):
    rows=1
    # Greedy starts satisfy m_i>=4i-4 for i>=2.
    # This is a proved bound on all rows, not a sampled growth estimate.
    row_limit=max(1,cap//4+1) if greedy else None
    while True:
        starts,raw,occupied=fixed(rows,cap,greedy)
        if row_limit is not None and rows>=row_limit:
            return starts,raw,occupied
        nextfirst=next((x for x in range(2,cap+1) if not occupied[x] and not occupied[x+1]),None)
        if nextfirst is None or starts[-1] is None or starts[-1]>cap:
            return starts,raw,occupied
        rows=min(2*rows,row_limit) if row_limit is not None else 2*rows

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cap',type=int,default=3000)
    p.add_argument('--greedy',action='store_true')
    a=p.parse_args()
    starts,raw,occupied=complete(a.cap,a.greedy)
    missing=[x for x in range(1,a.cap+1) if not occupied[x]]
    out={'variant':'greedy' if a.greedy else 'ordinary','cap':a.cap,
         'rows':len(starts),'starts':starts,'misses':missing,
         'term_counts':[len(q[0]) for q in raw],
         'largest_horizon':raw[0][2]}
    print(json.dumps(out))
