#!/usr/bin/env python3
"""Exhaustive corroboration for the exact path two-moment theorem."""
from itertools import product

def moments(w):
    m=len(w)
    s=[0]
    for x in w: s.append(s[-1]+x)
    return tuple((sum(s[i+l]-s[i] for i in range(m-l+1)),
                  sum((s[i+l]-s[i])**2 for i in range(m-l+1)))
                 for l in range(1,m+1))

if __name__=='__main__':
    for m,k in [(3,3),(4,3),(5,3),(6,3),(7,3),(9,2),(10,2),(13,2),(16,2)]:
        seen={}; n=0
        for w in product(range(k),repeat=m):
            key=moments(w); canon=min(w,w[::-1])
            assert seen.setdefault(key,canon)==canon,(w,seen[key],m)
            n+=1
        print('m',m,'alphabet',k,'checked',n,'distinct',len(seen),flush=True)
