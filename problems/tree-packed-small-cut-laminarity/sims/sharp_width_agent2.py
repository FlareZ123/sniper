"""Exact sanity checks for the sharp local-width and disjoint-neighbor examples."""
from itertools import combinations
from fractions import Fraction

def cross(a,b):
    return bool(a & b and a-b and b-a)

def load(T,a):
    return sum((u in a)!=(v in a) for u,v in T)

def tree(n,T):
    assert len(T)==n-1
    p=list(range(n))
    def root(a):
        while p[a]!=a: a=p[a]
        return a
    for u,v in T:
        a,b=root(u),root(v); assert a!=b; p[a]=b
    assert len({root(v) for v in range(n)})==1

def check(n,Ts,S,As,eps):
    assert 0 not in S and all(0 not in a for a in As)
    assert all(cross(S,a) for a in As)
    assert all(a-b and b-a for a,b in combinations(As,2))
    for T in Ts: tree(n,T)
    t=len(Ts)
    for a in [S]+As:
        assert Fraction(sum(load(T,a) for T in Ts),t)==2-eps
    for T in Ts:
        fund=[a for a in As if load(T,a)==1]
        for x in S:
            assert sum(x in a for a in fund)<=int(load(T,S)>1)
            assert sum(x not in a for a in fund)<=load(T,S)-1

def cyclic(m):
    n=3*m+2
    S=set(range(m+1,2*m+2))
    As=[set(range(i,m+i+1)) for i in range(1,m+1)]
    As += [set(range(m+i+1,2*m+i+2)) for i in range(1,m+1)]
    es=[(i,(i+1)%n) for i in range(n)]
    Ts=[[e for j,e in enumerate(es) if j!=z] for z in range(m,2*m+1)]
    check(n,Ts,S,As,Fraction(1,m+1))

def private(h):
    n=2*h+2; z=1
    ins=[2+2*i for i in range(h)]; outs=[3+2*i for i in range(h)]
    S={z,*ins}; As=[{a,b} for a,b in zip(ins,outs)]
    base=[(0,z)]+[(z,a) for a in ins]+[(0,b) for b in outs]
    Ts=[base]
    for a,b in zip(ins,outs):
        Ts.append([e for e in base if e!=(z,a)]+[(a,b)])
    check(n,Ts,S,As,Fraction(1,h+1))

def no_private(h):
    n=2*h+1; ins=list(range(1,h+1)); outs=list(range(h+1,2*h+1))
    S=set(ins); As=[{a,b} for a,b in zip(ins,outs)]
    base=[(0,b) for b in outs]
    allfund=base+list(zip(ins,outs))
    if h==2:
        Ts=[allfund,base+[(ins[0],outs[0]),(ins[0],ins[1])]]
    else:
        Ts=[allfund,allfund]+[base+[(ins[0],outs[0])]+[(c,a) for a in ins if a!=c] for c in ins]
    check(n,Ts,S,As,Fraction(4-h,h+2))

if __name__=='__main__':
    for m in range(1,51): cyclic(m); private(m)
    for h in (2,3): no_private(h)
    print('PASS: 50 cyclic width witnesses; 50 private disjoint-neighbor witnesses; 2 no-private sharp witnesses')
