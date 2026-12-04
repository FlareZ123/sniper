"""Exact cyclic real-trace expansion, no numerical arithmetic."""
from fractions import Fraction as Q
from collections import defaultdict
def add(*ps):
    out=defaultdict(Q)
    for p in ps:
        for w,c in p.items():out[w]+=c
    return {w:c for w,c in out.items() if c}
def scale(p,c):return {w:c*v for w,v in p.items() if c*v}
def mul(*ps):
    out={"":Q(1)}
    for p in ps:
        tmp=defaultdict(Q)
        for a,x in out.items():
            for b,y in p.items():tmp[a+b]+=x*y
        out={w:c for w,c in tmp.items() if c}
    return out
def sub(a,b):return add(a,scale(b,-1))
def adj(p):return {w[::-1]:c for w,c in p.items()}
def sq(p):return mul(adj(p),p)
def jordan(a,b):return scale(add(mul(a,b),mul(b,a)),Q(1,2))
def comm(a,b):return sub(mul(a,b),mul(b,a))
def cyc(p):
    out=defaultdict(Q)
    for w,c in p.items():
        v=min(w[i:]+w[:i] for i in range(len(w)))
        vr=min(w[::-1][i:]+w[::-1][:i] for i in range(len(w)))
        out[min(v,vr)]+=c
    return {w:c for w,c in out.items() if c}
A,B,C=({"A":Q(1)},{"B":Q(1)},{"C":Q(1)})
triples=[(A,B,C),(B,C,A),(C,A,B)]
F=add(*(mul(a,a,sub(a,b),sub(a,c)) for a,b,c in triples))
T=[sub(mul(a,a),jordan(a,add(b,c))) for a,b,c in triples]
X=[comm(a,b) for a,b,c in triples]
rhs=add(scale(add(*(sq(sub(T[i],T[(i+1)%3])) for i in range(3))),Q(1,2)),
        scale(add(*(sq(x) for x in X),sq(add(*X))),Q(1,8)))
assert cyc(F)==cyc(rhs),(cyc(F),cyc(rhs))
print("Exact quartic identity PASS:", len(cyc(F)), "nonzero cyclic/reversal classes")
