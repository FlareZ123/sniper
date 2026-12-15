#!/usr/bin/env python3
"""Exact rational diagnostics for singleton-b short-island pressure.
The analytic proof is in island-pressure-agent115.md. No solver or
finite enumeration is used as the proof of its unbounded assertions.
"""
from collections import Counter
from fractions import Fraction as F
import random
from axis_core_propagation115 import sp, universe, cores, realizations

p, q = F(2, 3), F(1, 3)


def matmul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(3))
             for j in range(3)] for i in range(3)]


def inverse(a):
    m = [[F(x) for x in row] + [F(i == j) for j in range(3)]
         for i, row in enumerate(a)]
    for i in range(3):
        pivot = next(j for j in range(i, 3) if m[j][i])
        m[i], m[pivot] = m[pivot], m[i]
        v = m[i][i]
        m[i] = [x/v for x in m[i]]
        for j in range(3):
            if i != j:
                v = m[j][i]
                m[j] = [x-v*y for x,y in zip(m[j],m[i])]
    return [row[3:] for row in m]


def island_matrix(C, threshold):
    w = [[F(0) for _ in range(3)] for _ in range(3)]
    for v in C:
        if v == 'b':
            continue
        core = v.strip('b')
        assert 'b'*threshold not in core
        l = len(v)-len(v.lstrip('b'))
        r = len(v)-len(v.rstrip('b'))
        w[l][r] += p**core.count('a')*q**core.count('b')
    j = [[sum((q**g for g in range(r+l,threshold)),F(0))
          for l in range(3)] for r in range(3)]
    jw=matmul(j,w)
    u=matmul(w,inverse([[F(i==j)-jw[i][j] for j in range(3)]
                        for i in range(3)]))
    assert all(v>=0 for row in u for v in row)
    return u


def full_sums(C):
    P,L,R,T = [[F(0)]*4 for _ in range(4)]
    for w in C:
        if w=='b':
            continue
        wt=p**w.count('a')
        for arr,v in zip((P,L,R,T),(w,w.lstrip('b'),w.rstrip('b'),w.strip('b'))):
            arr[v.count('b')] += wt
    ev=lambda a:sum(x*q**i for i,x in enumerate(a))
    delta=p-ev(P)
    assert delta>0
    l,r,t=map(ev,(L,R,T))
    return P,L,R,T,delta,l,r,t,t+l*r/delta


def missing_norm(P,L,R,T):
    # Coefficients in the internal-b variable x, evaluated at z=p.
    # G(x,p)=T(x)+L(x)R(x)/(1-x-P(x)); J=p(1-x)/(1-x-p).
    Q=[F(1),-1-P[1],-P[2],F(0)]
    assert P[0]==0
    G=[]
    for i in range(4):
        rhs=sum(L[j]*R[i-j] for j in range(i+1))
        G.append(rhs-sum(Q[j]*G[i-j] for j in range(1,i+1)))
    J=[p/q]+[p*p/q**(i+1) for i in range(1,4)]
    E=[j-g-t for j,g,t in zip(J,G,T)]
    assert all(x>=0 for x in E)
    return sum(x*q**i for i,x in enumerate(E))


def first_defect(C):
    d=Counter(w.count('a') for w in C if w.count('b')==1)
    v=Counter(w.count('a') for w in C if w.count('b')==2)
    H=0
    for e in range(max(map(len,C))+1):
        H+=1-d[e]
        if H!=v[e]:
            assert e>=1 and H>v[e]
            return e,H-v[e]
    raise AssertionError('no defect')


def bnd(e):
    G=2*(1-p**(e-1))
    return max(p*p,p*p*(G+F(3,4)),F(484,729) if e>=2 else 0)


def pressure(C):
    C=tuple(sorted(C)); assert sp(C) and 'b' in C
    P,L,R,T,delta,l,r,t,G=full_sums(C)
    e,h=first_defect(C)
    z=bnd(e)
    assert l*r+18*delta+delta*t>=z
    first=[u for b in range(4) for u in cores(e,b) if realizations(C,u)==0]
    assert len(first)==h
    h3=sum('bbb' in u for u in first)
    assert h3<=1
    for threshold in (3,2):
        if any('b'*threshold in v.strip('b') for v in C):
            continue
        U=island_matrix(C,threshold)
        cols=[sum(U[i][j] for i in range(3)) for j in range(3)]
        rows=list(map(sum,U)); u=sum(rows)
        g=q**threshold/p; I=1/g; M=I-u
        D=I/(1+g*G)
        assert M>0 and D>0
        assert delta==g*g*D*(l*r+delta/g+delta*t)
        V=sum(cols[r0]*rows[l0]*q**max(threshold,r0+l0)/p
              for r0 in range(3) for l0 in range(3))
        B=g*u*u-V
        assert B>=0
        assert D>=M+B/(1+g*u)>=M+B/2
        short=sum(p**e*q**w.count('b') for w in first if 'b'*threshold not in w)
        long=sum(p**e*q**w.count('b') for w in first if 'b'*threshold in w)
        assert M>=short and B>=long
        if threshold==3:
            x=q**3*U[2][2]
            assert D==M+q**3*cols[2]*rows[2]/(1+x)
            assert delta>=g*g*z*D
            norm=missing_norm(P,L,R,T)
            assert norm<=F(36450,41)*delta
            assert norm<=max(F(31,27),1+x)*D
            denom=1+q**3*p**(e//2)
            assert D>=short+long/denom
            assert delta>=z*g*g*(short+long/denom)
            ell=18 if e==1 else 25 if e==2 else 24 if e<9 else 23
            assert delta>=p**(e+ell-1)
        else:
            assert l*r+6*delta+delta*t>=z
            assert delta>=g*g*z*(short+long/2)
            ell=12 if e==1 else 21 if e<=3 else 20
            assert delta>=p**(e+ell-1)
            if all(len(w)-len(w.lstrip('b'))<=1 and
                   len(w)-len(w.rstrip('b'))<=1 for w in C if w!='b'):
                assert B==0 and D==M and not long
                ell=12 if e==1 else 19 if e<=4 else 18
                assert delta>=p**(e+ell-1)
    return e,h,h3,not any('bb' in v.strip('b') for v in C)


def prefix_rectangles(pairs):
    if len(pairs)==1:
        return [pairs[0][0]+pairs[0][1]]
    assert pairs
    side=0 if all(a for a,b in pairs) else 1
    assert all(pair[side] for pair in pairs)
    out=[]
    for c in 'ab':
        sub=[]
        for pair in pairs:
            if pair[side][0]==c:
                v=list(pair);v[side]=v[side][1:];sub.append(tuple(v))
        if sub:
            out.extend(c+w for w in prefix_rectangles(sub))
    return out


def canonical_near_head(C):
    e,h=first_defect(C)
    C0={w for w in C if w.count('a')<e}
    if any(w!='b' and w[0]!='a' for w in C0):
        return False
    assert all(not v.startswith(w) for w in C0 for v in C0 if v!=w)
    proper={w[:i] for w in C0 for i in range(len(w))}
    holes={u+c for u in proper for c in 'ab' if u+c not in proper|C0}
    assert all(w.count('a')==e for w in holes)
    leaves=C0|holes
    groups={h:[] for h in holes}
    for w in C:
        if not e<=w.count('a')<2*e:
            continue
        rest=w; left=[]; hit=None
        while rest:
            token=next((v for v in leaves if rest.startswith(v)),None)
            if token is None:break
            rest=rest[len(token):]
            if token in holes:
                hit=token;break
            left.append(token)
        assert hit is not None
        groups[hit].append((''.join(reversed(left)),rest))
    result=list(C0)
    for hole,pairs in groups.items():
        if not pairs:continue
        assert all(not ((a.startswith(c) or c.startswith(a)) and
                        (b.startswith(d) or d.startswith(b)))
                   for i,(a,b) in enumerate(pairs) for c,d in pairs[i+1:])
        result.extend(hole+w for w in prefix_rectangles(pairs))
    assert len(set(result))==len(result)
    assert all(not v.startswith(w) for w in result for v in result if w!=v)
    hist=lambda ws:Counter((w.count('a'),w.count('b')) for w in ws)
    assert hist(result)==hist(w for w in C if w.count('a')<2*e)
    return True


def fixtures():
    U=[w for w in universe(4) if w!='bba']
    def walk(i,C):
        if i==len(U):
            yield C; return
        yield from walk(i+1,C)
        if sp(C+[U[i]]):yield from walk(i+1,C+[U[i]])
    yield from walk(0,['b','bba'])
    rng=random.Random(1152026)
    for j in range(500):
        K=5+j%6
        anchor=('bba','abb','ba','ab','bab',None)[j%6]
        U=[w for w in universe(K) if w!=anchor];rng.shuffle(U)
        C=['b']+([anchor] if anchor else [])
        for w in U[:rng.randrange(1,min(35,len(U))+1)]:
            if sp(C+[w]):C.append(w)
        yield C
    for e in range(2,24):
        C=['b']+['a'*i+'b'+'a'*(s-i)+'b' for s in range(1,e) for i in range(1,s+1)]
        yield C
        yield [w[::-1] for w in C]
        C=C+['b'+'a'*e]
        assert sp(C)
        yield C
    yield ['b']


def main():
    assert F(1,729)>=p**17
    assert bnd(2)/8964>=p**24
    assert bnd(3)/8964>=p**23
    assert bnd(9)/8812>=p**22
    assert F(1,81)>=p**11
    assert bnd(2)/1944>=p**20
    assert bnd(4)/1944>=p**19
    assert bnd(2)/972>=p**18
    assert bnd(5)/972>=p**17
    count=canon=nobb=long=0; maxe=0
    for C in fixtures():
        e,h,j,no=pressure(C)
        count+=1; maxe=max(maxe,e); long+=j;nobb+=no
        canon+=canonical_near_head(C)
    print('PASS: exact island identities, pressure, norm, and rational cutoffs')
    print('UD fixtures',count,'max first deficit',maxe,'no internal bb',nobb,
          'first long defect',long,'canonical-head rectangle packings',canon)

if __name__=='__main__':main()
