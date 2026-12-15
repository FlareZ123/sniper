#!/usr/bin/env python3
"""Exact rational diagnostics; analytic manuscript proves the general theorem."""
from fractions import Fraction as F
from itertools import product
from random import Random


def strata(v, p):
    n = len(v)
    active = {1} if sum(v) else set()
    d = p
    while d <= n:
        folded = [sum(v[i] for i in range(r, n, d)) for r in range(d)]
        b = d // p
        if any(folded[r+j*b] != folded[r] for r in range(b) for j in range(1,p)):
            active.add(d)
        d *= p
    assert d == p*n
    return active


def phi(d,p):
    return 1 if d == 1 else d-d//p


def rank(v,p):
    return sum(phi(d,p) for d in strata(v,p))


def mixed(u,v):
    n=len(u); z=2*u[0]*v[0]
    return z if z and all(u[i]*v[-i]+v[i]*u[-i]==0 for i in range(1,n)) else 0


def avg(v,p):
    b=len(v)//p
    return [sum(F(v[i+j*b]) for j in range(p))/p for i in range(b)]


def verify(u,v,p):
    n=len(u); z=mixed(u,v)
    assert z
    ru,rv=rank(u,p),rank(v,p)
    assert ru+rv>=n+1
    if p>2:
        for c in (1,2,4,8,16,32):
            assert ru+c*rv>=n+c
            if len(set(v))>1: assert ru+c*rv>=n+2*c-1
    if n==1: return 0
    su,sv=strata(u,p),strata(v,p)
    assert n in su or n in sv
    if n in su and n in sv:
        if p==2: assert (su|sv)-{n}
        return 0
    if n in su: u,v,ru,rv=v,u,rv,ru
    b=n//p
    assert all(u[i]==u[i%b] for i in range(n))
    w=avg(v,p)
    assert mixed(u[:b],w)==F(z)/p
    assert rank(u[:b],p)==ru and rank(w,p)==rv-(n-b)
    return 1+verify(u[:b],w,p)


def make_pair(p,k,periodic,rng):
    n=p**k; b=n//p if periodic else n
    u0=[F(rng.randint(-3,3),rng.randint(1,4)) for _ in range(b)]
    u0[0]=F(1); u=u0*(n//b)
    v=[F(0)]*n; v[0]=F(1)
    for i in range(1,(n+1)//2):
        if u[i]:
            v[i]=F(rng.randint(-5,5),rng.randint(1,4)); v[-i]=-v[i]*u[-i]/u[i]
        elif u[-i]: v[-i]=F(rng.randint(-5,5))
        else: v[i],v[-i]=F(rng.randint(-5,5)),F(rng.randint(-5,5))
    if n%2==0 and not u[n//2]: v[n//2]=F(rng.randint(-5,5))
    return u,v


def divisors_power(n,p):
    a=[1]
    while a[-1]<n: a.append(a[-1]*p)
    assert a[-1]==n
    return a


def support2(f,p):
    q,m=len(f),len(f[0]); ans=set()
    for d in divisors_power(q,2):
        for e in divisors_power(m,p):
            a=[[0]*e for _ in range(d)]
            for x,row in enumerate(f):
                for y,z in enumerate(row): a[x%d][y%e]+=z
            if d>1: a=[[a[x][y]-a[x+d//2][y] for y in range(e)] for x in range(d//2)]
            if e>1:
                b=e//p
                a=[[row[y]-row[y%b+(p-1)*b] for y in range(e-b)] for row in a]
            if any(z for row in a for z in row): ans.add((d,e))
    return ans


def rank2(f,p):
    return sum(phi(d,2)*phi(e,p) for d,e in support2(f,p))


def check_fooling(f,p):
    q,m=len(f),len(f[0]); c=q//2
    assert f[0][0]==1
    assert all(f[x][y]*f[-x][-y]==int(x==0 and y==0) for x in range(q) for y in range(m))
    r=rank2(f,p)
    u=[f[0][y]+f[c][y] for y in range(m)]
    v=[f[0][y]-f[c][y] for y in range(m)]
    assert mixed(u,v)==2 and r>=rank(u,p)+c*rank(v,p)>=m+c
    if q<=4*(p-1): assert r>=m+q-1
    if r<m+q-1:
        assert len(set(v))==1 and all(e==1 for d,e in support2(f,p) if d==q)
    return r


def main():
    exhaustive=descents=constructed=witnesses=random_fooling=budget=0
    for p,k in [(2,1),(3,1),(2,2),(5,1)]:
        n=p**k; vs=list(product((-1,0,1),repeat=n))
        for u in vs:
            if not u[0]: continue
            for v in vs:
                if mixed(u,v): descents+=verify(u,v,p); exhaustive+=1
    rng=Random(20261215)
    for p,kmax in [(2,6),(3,4),(5,3),(7,2),(11,2)]:
        for k in range(1,kmax+1):
            for periodic in [False,True]:
                for _ in range(40):
                    u,v=make_pair(p,k,periodic,rng)
                    descents+=verify(u,v,p); constructed+=1
    for p in (3,5,7,11,17):
        for k in (1,2):
            m=p**k
            for q in (2,4,8,16,32):
                f=[[int(x==0)-int(1<=y<=(m-1)//2) for y in range(m)] for x in range(q)]
                assert check_fooling(f,p)==m+q-1; witnesses+=1
                if m*q>300: continue
                for _ in range(12):
                    f=[[0]*m for _ in range(q)]; f[0][0]=1
                    for x in range(q):
                        for y in range(m):
                            z=((-x)%q,(-y)%m)
                            if (x,y)<z:
                                a,b=((x,y),z) if rng.randrange(2) else (z,(x,y))
                                f[a[0]][a[1]]=rng.randint(-2,2)
                    check_fooling(f,p); random_fooling+=1
    for c in (8,16,32,64,128,256):
        for p in (3,5,7,11,17,31,37,67,131):
            if p-1>=c//2:
                assert (c//2-1)*(p-1)>=c-1
                assert c//2-1+p-1>=c-1; budget+=1
    print(f'PASS mixed pairs {exhaustive} exhaustive, {constructed} constructed rational; {descents} quotient descents; {witnesses} CRT exact ranks, {random_fooling} random fooling matrices, {budget} budget inequalities')


if __name__=='__main__': main()
