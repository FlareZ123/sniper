"""Exact diagnostics for mixed-radix and weighted missing-set shadows."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import prod, comb

def powers(caps):
    p=[1]
    for b in caps:
        p.append(p[-1]*b)
    return p

def projection_check():
    count=0
    for r in range(1,5):
        sets=[T for j in range(r+1) for T in combinations(range(r),j)]
        for caps in product((1,2,3),repeat=r):
            P=powers(caps)
            tuples=[tuple((v//P[j])%caps[j] for j in range(r))
                    for v in range(P[-1])]
            for T in sets:
                remain=[j for j in range(r) if j not in T]
                denom=prod(caps[j] for j in T)
                extra=sum((caps[j]-1)*P[j] for j in T)
                seen=set()
                for L in range(P[-1]+1):
                    if L:
                        v=tuple(tuples[L-1][j] for j in remain)
                        seen.add(v)
                        rank=0
                        p=1
                        for z,j in zip(v,remain):
                            rank+=z*p
                            p*=caps[j]
                        assert rank<len(seen)
                    assert L<=len(seen)*denom<=L+extra
                    count+=1
                assert len(seen)==P[-1]//denom
    return count

def elems(vals):
    e=[Q(1)]
    for v in vals:
        e.append(Q(0))
        for j in range(len(e)-1,0,-1):
            e[j]+=v*e[j-1]
    return e

def E(e,j):
    return e[j] if 0<=j<len(e) else Q(0)

def weighted_check():
    count=0
    for r in range(2,10):
        for s in range(r+1):
            weights=[Q(1)]*(r-s)+[Q(1,2)]*s
            H=elems(weights)
            for k in range(2,r+1):
                for t in range(r-s+1):
                    W=elems(weights[t:])
                    p=E(W,k-1)/H[k-1]
                    pp=E(W,k)/H[k]
                    assert p<=Q(comb(r-t,k-1),comb(r,k-1))
                    assert p-pp<=Q(r,2*k*(r-k+1))+Q(s,2*(r-k+1))
                    if t:
                        Wprev=elems(weights[t-1:])
                        assert (E(Wprev,k-1)-E(W,k-1))/H[k-1]<=Q(2*(k-1),r-k+2)
                    count+=1
                assert E(elems([Q(1,2)]*s),k-1)/H[k-1]<=Q(s,r)
    return count

def constants():
    a=Q(1001,1000)
    t0=Q(7,5)
    assert t0*t0<2
    assert 1+Q(2,3000)/t0<a
    assert Q(3,2)/(3000*t0)<Q(1,1000)
    assert 1+a+a/1000<Q(201,100)
    assert Q(201,100)+a+2<6
    assert Q(54)/t0**3+189/t0<200
    assert 42+114/t0+86/t0**2+(24+Q(14,9)+Q(8,3)/t0)/t0**3<200
    assert (6*t0+1)/(3000*t0)<Q(1,11)
    assert Q(2)/(3*(6*t0+1))<Q(1,10)
    assert a*(1+t0/3000+t0)<3*t0-Q(1,10)
    assert a*(1+Q(1,3000))<3
    assert Q(13,10)-Q(3,8)*Q(7,5)**3>Q(1,10)
    # e^(5/2)>17/2, proving log(77/10)<5/2.
    x=Q(5,2)
    term=Q(1)
    total=term
    for j in range(1,6):
        term=term*x/j
        total+=term
    assert total>Q(17,2)>Q(77,10)
    assert Q(5,2)>1/t0
    assert Q(3,4)+a<2
    assert 6000*2*t0>120**2
    assert Q(9,120)+Q(1,1000)<Q(1,8)

if __name__=="__main__":
    p=projection_check()
    w=weighted_check()
    assert p==24174 and w==1266
    constants()
    print("PASS projection cases",p,"weighted cases",w,"rational constants")
