# Exact small-instance check for the correlated example in Section 6.
from itertools import product
from collections import Counter
import sys
def verify(p):
    assert p>2 and all(p%d for d in range(2,int(p**.5)+1))
    # A always active; B, C scalar or None (absorbed).
    Q={0:[(0,0,0,0)],1:[(x,0,None,x) for x in range(p)],
       2:[(0,y,y,None) for y in range(p)],
       3:[(x,y,None,None) for x,y in product(range(p),repeat=2)]}
    S=sum(Q.values(),[])
    def op(a,b):
        return tuple(None if x is None or y is None else ((x+y)*pow(2,-1,p))%p
                     for x,y in zip(a,b))
    ss=set(S)
    assert len(ss)==len(S) and all(op(a,b) in ss for a,b in product(S,repeat=2))
    H=[Counter(op(a,x) for x in S) for a in S]
    opt=max(sum((a&b).values()) for i,a in enumerate(H) for b in H[i+1:])
    family=[]
    for j,L in Q.items():
        for a in L:
            mask=set()
            for h in range(2):
                if j>>h&1: mask.add(('index',h))
            for h in range(2):
                if j>>h&1:
                    mask.update(('A',h,k) for k in range(1,a[h]+1))
            family.append(frozenset(mask))
    F=set(family)
    assert len(F)==len(S)
    assert all(a|b in F for a,b in product(F,repeat=2))
    freq=Counter(z for A in F for z in A)
    assert max(freq.values())<=opt
    print(p,len(S),max(freq.values()),opt)
if __name__=='__main__':
    for p in (3,5,7,11,13): verify(p)
