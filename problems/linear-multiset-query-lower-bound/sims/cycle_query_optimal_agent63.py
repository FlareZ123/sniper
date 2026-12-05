#!/usr/bin/env python3
"""Exact query complexity of each universally reconstructible cycle/alphabet."""
from functools import lru_cache
from itertools import combinations
from cycle_alphabet_agent63 import profiles,words,canonical,deck


def datasets(n):
    out=[]
    for c in profiles(n):
        if n>8 and len(c)>2:continue
        rows=[deck(w)[1:] for w in words(c) if w==canonical(w)]
        assert len(rows)==len(set(rows))
        out.append((len(c),rows))
    return out


def fixed_opt(data,r):
    for q in range(1,r+1):
        good=[]
        for S in combinations(range(r),q):
            if all(len({tuple(w[s] for s in S) for w in rows})==len(rows) for rows in data):good.append(tuple(s+1 for s in S))
        if good:return q,good
    raise AssertionError('not reconstructible')


def first_depth(rows,r,first):
    # Query costs at most r; total profile known after the first actual query.
    @lru_cache(None)
    def depth(ids,mask):
        if len(ids)<=1:return 0
        ans=r+1
        for s in range(r):
            if mask>>s&1:continue
            groups={}
            for i in ids:groups.setdefault(rows[i][s],[]).append(i)
            if len(groups)>1:
                ans=min(ans,1+max(depth(tuple(g),mask|(1<<s)) for g in groups.values()))
        return ans
    groups={}
    for i,w in enumerate(rows):groups.setdefault(w[first],[]).append(i)
    return 1+max(depth(tuple(g),1<<first) for g in groups.values())


def run():
    for n in (3,4,5,6,7,8,9,10,11,13):
        r=n//2;ds=datasets(n)
        for k in range(2,(n if n<=8 else 2)+1):
            data=[rows for a,rows in ds if a<=k]
            fq,F=fixed_opt(data,r)
            A=[max(first_depth(rows,r,s) for rows in data) for s in range(r)]
            aq=min(A)
            print('n',n,'alphabet',k,'fixed',fq,'sets',F,'adaptive',aq,'first depths',A)

if __name__=='__main__':run()
