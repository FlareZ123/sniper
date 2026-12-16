from collections import Counter
from fractions import Fraction as F
from itertools import permutations

def add(*ps):
    z=Counter()
    for p in ps:
        for w,a in p.items(): z[w]+=a
    return {w:a for w,a in z.items() if a}
def scale(p,a): return {w:a*c for w,c in p.items() if a*c}
def mul(*ps):
    z={():F(1)}
    for p in ps:
        n=Counter()
        for u,a in z.items():
            for v,b in p.items(): n[u+v]+=a*b
        z={w:a for w,a in n.items() if a}
    return z
def star(p):return {w[::-1]:a for w,a in p.items()}
def sub(p,q):return add(p,scale(q,-1))
def sq(p):return mul(star(p),p)
def canon(w):return min(t[i:]+t[:i] for t in (w,w[::-1]) for i in range(len(w)))
def trace(p):
    c=Counter()
    for w,a in p.items(): c[canon(w)]+=a
    return {w:a for w,a in c.items() if a}
A,B,C=({(i,):F(1)} for i in range(3))
cycles=[(A,B,C),(B,C,A),(C,A,B)]
lhs=add(*(mul(a,a,sub(a,b),sub(a,c)) for a,b,c in cycles))
T=[sub(mul(a,a),scale(add(mul(a,add(b,c)),mul(add(b,c),a)),F(1,2))) for a,b,c in cycles]
X=[sub(mul(a,b),mul(b,a)) for a,b,c in cycles]
rhs=add(scale(add(*(sq(sub(T[i],T[(i+1)%3])) for i in range(3))),F(1,2)),scale(add(*(sq(x) for x in X),sq(add(*X))),F(1,8)))
assert trace(lhs)==trace(rhs)
print('PASS: independent cyclic/reversal quartic expansion,',len(trace(lhs)),'nonzero classes')
