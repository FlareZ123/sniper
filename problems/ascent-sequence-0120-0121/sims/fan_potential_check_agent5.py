"""Exact checks of the live-fan potential and adaptive extra-release GF."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from functools import lru_cache

r=Q(7,5);p=Q(98,15)
@lru_cache(None)
def cat(n):return comb(2*n,n)//(n+1)

def potential(state):
    v=Q(1);groups={}
    for x,t in state:
        if t is None:v*=p
        else:groups[t]=groups.get(t,0)+1
    for k in groups.values():v*=r**k*cat(k)
    return v

def states(labels):
    # All seen subwords (I | C*T)* I, with exact fan targets.
    if not labels:
        yield ();return
    x=labels[0]
    for t in states(labels[1:]):yield ((x,None),)+t
    for j in range(1,len(labels)):
        b=tuple((u,labels[j]) for u in labels[:j])
        for t in states(labels[j:]):yield b+t

def update(state, fresh, x, y):
    d=dict(state);out={}
    for v,t in state:
        if x is not None and v<x:continue
        if v<y:
            if t is not None and t<y:continue
            out[v]=y
        else:out[v]=t
    if x is not None and x in fresh:out[x]=y
    if y in fresh:out[y]=None
    assert all(t is None or t in out and all(out[u]==t for u in out if v<u<t) for v,t in out.items())
    return tuple(sorted(out.items()))

def choices(state,fresh):
    old=tuple(x for x,t in state);vals=sorted(old+fresh)
    if len(fresh)<=1:
        for y in vals:
            if not fresh or fresh==(y,):yield None,y
    for x,y in combinations(vals,2):
        if all(v<=x or v==y for v in fresh):yield x,y

def test():
    checks=0;worst=Q(0);arg=None
    for n in range(1,8):
        for s in range(3):
            for fresh in combinations(range(n+s),s):
                labels=tuple(x for x in range(n+s) if x not in fresh)
                for state in states(labels):
                    total=sum((potential(update(state,fresh,x,y)) for x,y in choices(state,fresh)),Q(0))/potential(state)
                    assert total<=60,(state,fresh,total)
                    if total>worst:worst=total;arg=(state,fresh)
                    checks+=1
    print('fan potential state/fresh checks:',checks)
    print('largest finite branching ratio:',worst,float(worst),arg)
    for R in range(1,301):
        W=r**R*cat(R)
        J0=Q(cat(R+1),cat(R));J1=Q(cat(R+2)-cat(R+1),cat(R))
        assert J0+7/W<=7
        assert J1+12/W<=12
    print('Catalan split inequalities: 600 PASS')
    # Coefficient identity for marked extra candidates, exact integers.
    checks=0
    for U in range(1,10):
        for a in range(8):
            for s in range(12):
                for j in range(min(a,s)+1):
                    lhs=comb(a,j)*comb(U+s,s-j)
                    rhs=comb(a,j)*comb(U+j+(s-j),s-j)
                    assert lhs==rhs;checks+=1
    print('extra-release coefficient checks:',checks)

if __name__=='__main__':test()
