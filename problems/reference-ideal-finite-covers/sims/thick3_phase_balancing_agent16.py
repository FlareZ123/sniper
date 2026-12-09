#!/usr/bin/env python3
"""Exact polynomial diagnostics for thickness-three two-group phase balancing."""
from functools import lru_cache
from itertools import accumulate, product


def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))


def sub(a,b):
    return add(a,tuple(-v for v in b))


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)


@lru_cache(None)
def power(a,n):
    if n==0:return (1,)
    if n%2:return mul(a,power(a,n-1))
    p=power(a,n//2)
    return mul(p,p)


def div1(a):
    b=tuple(accumulate(a))
    assert b[-1]==0
    return b[:-1]


P=(1,1,1);L=(1,2);U=(1,0,2)


@lru_cache(None)
def F(m,a):
    return add(mul(power(P,a),power(L,m-a)),mul(power(P,m-a),power(L,a)))

def difference(m,c,d,e):
    a=e+c;b=e+d
    one=sub(add(F(m,a),F(m,b)),mul((2,),F(m,m//2)))
    mix=mul(power(P,m-c-d),add(mul(power(U,c),power(L,d)),mul(power(U,d),power(L,c))))
    return add(mul((0,1,2),one),mul((0,0,1),sub(mul((2,),power(P,m)),mix)))


def direct_phase_spheres(m,types,R):
    """Independent full-residue enumerator, including the two anchor phases."""
    @lru_cache(None)
    def counts(A):
        A=sorted(a for a in A if a);p=len(A);out=[0]*(R+1)
        for u in range(-R-1,p+R+2):
            if u<=0:cost=sum(3-b for b in A)-3*u
            elif u>=p:cost=sum(A)+3*(u-p)
            else:cost=sum(A[:u])+sum(3-b for b in A[u:])
            if cost<=R:out[cost]+=1
        return tuple(out)
    total=[0]*(R+1)
    for a in product(range(3),repeat=m+2):
        groups=[[a[0]],[a[1]]]
        for pair,b in zip(types,a[2:]):
            if b:groups[pair[b-1]].append(b)
        f=mul(counts(tuple(sorted(groups[0]))),counts(tuple(sorted(groups[1]))))
        for i in range(R+1):total[i]+=f[i]
    return total


def check():
    profiles=0
    for m in range(1,21):
        for c in range(m+1):
            for d in range(c+1):
                for e in range(m-c-d+1):
                    q=div1(div1(difference(m,c,d,e)))
                    sphere=mul((1,2,1),q)
                    assert all(v>=0 for v in accumulate(sphere)),(m,c,d,e)
                    profiles+=1
    tails=0
    for delta in range(2,101):
        d=delta//2
        Z=lambda j:(1,)*j if j else (0,)
        if delta%2:
            a=mul((2,),mul(Z(d),Z(d+1)))
            nexta=add(mul(Z(d+1),Z(d+1)),mul((0,1),mul(Z(d),Z(d))))
        else:
            a=mul((2,),mul(Z(d),Z(d)))
            nexta=add(mul(Z(d),Z(d+1)),mul((0,1),mul(Z(d-1),Z(d))))
        B=tuple(range(delta-1,0,-1))
        for v in (a,nexta):
            q=sub(v,B)
            assert all(x>=0 for x in accumulate(reversed(q)))
            tails+=len(q)
    m=3;R=12
    sb=direct_phase_spheres(m,[(0,0),(1,1),(1,1)],R)
    sf=direct_phase_spheres(m,[(0,1)]*m,R)
    diff=tuple(a-b for a,b in zip(sb,sf))
    p=mul((1,2,1),div1(div1(difference(3,3,0,0))))
    assert diff==p+(0,)*(R+1-len(p))
    assert diff[8]==-2
    print('sphere counterexample: R=8 balanced',sb[8],'phase-dependent',sf[8])
    print('sphere difference',diff,'cumulative difference',tuple(accumulate(diff)))
    print('PASS:',profiles,'type-count profiles,',tails,'tail-sum inequalities and independent full-residue replay')

if __name__=='__main__':check()
