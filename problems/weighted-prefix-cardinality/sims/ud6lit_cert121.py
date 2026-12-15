#!/usr/bin/env python3
"""Exhaustive literal exclusion of the rank-six scalar witness's prefix."""
from itertools import product,combinations

def ud(C):
    todo=list({v[len(u):] for u in C for v in C if u!=v and v.startswith(u)})
    seen=set(todo)
    for r in todo:
        for w in C:
            if w.startswith(r): s=w[len(r):]
            elif r.startswith(w): s=r[len(w):]
            else: continue
            if not s: return False
            if s not in seen:
                seen.add(s);todo.append(s)
    return True

def words(a,b):
    for pos in combinations(range(a+b),a):
        p=set(pos)
        yield ''.join('a' if i in p else 'b' for i in range(a+b))

# The witness contains bbbb and one ab/ba. Global reversal is exact.
states=[]
for ws in product(*(list(words(1,b)) for b in (2,4,5))):
    C=('bbbb','ab')+ws
    if ud(C): states.append(C)
assert len(states)==14
print('A1',len(states))
# Ignore the last two rows entirely and omit later types not needed.
for a,b,c,n in [(2,1,1,27),(2,2,1,52),(2,4,1,195),
                (3,1,2,149),(3,2,1,138),(4,1,2,0)]:
    states=[C+w for C in states for w in combinations(list(words(a,b)),c)
            if ud(C+w)]
    print(a,b,c,len(states))
    assert len(states)==n
assert not states
print('PASS: no literal UD realization even through length six (in fact a subprofile)')
