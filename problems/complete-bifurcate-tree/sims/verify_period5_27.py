#!/usr/bin/env python3
"""Independent literal near-pattern union proof for the five-letter p=5 invariant.
No solver or discovery automaton. All equality comparisons are exact.
"""
from itertools import permutations, product
from functools import lru_cache
A=tuple(range(5))
PATTERNS=('00','0101','012012','01230123','0123401234',
          '0102010','0102030','01020130','01203020','01023010','01201301','012030120')
P=tuple(tuple(map(int,w)) for w in PATTERNS)

def canon(w):
    m={}
    return tuple(m.setdefault(a,len(m)) for a in w)

@lru_cache(maxsize=200000)
def good(w):
    return not any(canon(w[i:i+len(p)])==p
                   for p in P for i in range(len(w)-len(p)+1))

def main():
    assert good((0,)) and good(())
    checked_squares=0
    for p in range(1,6):
        for t in product(A,repeat=p):
            assert not good(t+t), t
            checked_squares+=1
    near={(canon(p[:i]+p[i+1:]),i) for p in P for i in range(len(p))
          if good(p[:i]+p[i+1:])}
    # The left-most witness is normalized; the right-most witness is renamed
    # by each of the 120 permutations, including arbitrary unused letters.
    raw=0; contexts=set(); admissible=set(); dead=[]
    for a,i in sorted(near):
        for b,j in sorted(near):
            if i<j or len(a)-i>len(b)-j:continue
            for perm in permutations(A):
                b2=tuple(perm[x] for x in b)
                overlap=len(a)-i+j
                if a[i-j:]!=b2[:overlap]:continue
                raw+=1
                w=a+b2[overlap:]
                key=(canon(w),i)
                if key in contexts:continue
                contexts.add(key)
                if not good(w):continue
                admissible.add(key)
                safe=[x for x in A if good(w[:i]+(x,)+w[i:])]
                if not safe:dead.append(key)
    print('squares',checked_squares,'patterns',len(P),'near',len(near),'compatible',raw,
          'canonical contexts',len(contexts),'admissible',len(admissible),'dead',len(dead))
    assert not dead,dead
if __name__=='__main__':main()
