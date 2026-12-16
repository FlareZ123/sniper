#!/usr/bin/env python3
"""Exact small-diagram skeleton multiplicities and unary-chain transfer checks."""
from collections import Counter
from fractions import Fraction as Q
from math import comb, prod


def triples(n):
    p = [[] for _ in range(n)]
    def visit(i):
        if i == 3*n:
            yield tuple(tuple(x) for x in p)
            return
        for x in p:
            if len(x) < 3:
                x.append(i)
                yield from visit(i+1)
                x.pop()
    yield from visit(0)


def analyze(p):
    # Index n is the exterior root, with no assigned marker.
    n = len(p)
    f = [x[0] for x in p] + [-1]
    l = [x[2] for x in p] + [3*n]
    def contains(a,b):
        return f[a] < f[b] < l[b] < l[a]
    def inside(t,a):
        return f[a] < t < l[a]
    def crosses(a,b):
        return f[a] < f[b] < l[a] < l[b] or f[b] < f[a] < l[b] < l[a]
    par = []
    for a in range(n):
        containers = [b for b in range(n+1) if contains(b,a)]
        if min(containers) < a:
            return
        par.append(min(containers))
    for a in range(n):
        for b in range(n):
            if crosses(a,b) and a < par[b] and inside(p[b][1],a):
                return
    flags = {(b,i) for b in range(n) for i in (0,2)
             if any(inside(p[b][i],a) for a in range(b))}
    E = set(b for b,_ in flags)
    O = set(range(n+1))-E
    parent = {a:min(b for b in O if contains(b,a)) for a in O if a != n}
    children = {a:tuple(sorted((b for b in O if parent.get(b)==a),key=f.__getitem__))
                for a in O}
    def host(t):
        return min(a for a in O if inside(t,a))
    D = set()
    for b in E:
        C = min(a for a in O if contains(a,b))
        for i in (0,2):
            a = host(p[b][i])
            if a != C:
                while parent[a] != C:
                    a = parent[a]
                assert crosses(a,b)
                D.add(a)
        for a in O:
            if a != n and crosses(a,b):
                assert a < b and not inside(p[b][1],a)
                if parent[a] == C:
                    assert a in D
                else:
                    assert crosses(parent[a],b) and parent[a] < b
    assert len(D) <= 2*len(E)
    S = [(p[a][i],a,i) for a in E for i in range(3)]
    S += [(p[a][1],a,1) for a in D]
    S.sort()
    hosts = []
    for t,a,i in S:
        h = host(t)
        gap = sum(l[b] < t for b in children[h])
        hosts.append((a,i,h,gap))
    # Fix full ordinary plane tree and the special tokens/hosts/gaps. Every
    # other assigned marker is freely inserted in an internal gap.
    key = (tuple(sorted(E)),tuple(sorted(children.items())),tuple(sorted(D)),tuple(hosts))
    factors=[]
    for a in O-{n}-D:
        s = 1+sum(contains(a,b) for b in O)
        q = sum(inside(t,a) for t,_,_ in S)
        r = sum(b==a or contains(a,b) for b in D)
        factors.append(3*s-2+q-r)
    return key,prod(factors),len(flags)


def check_diagrams(maxk=5):
    total=0
    for k in range(1,maxk+1):
        observed,expected,strata=Counter(),{},Counter()
        for p in triples(k-1):
            a=analyze(p)
            if a is None:
                continue
            key,w,c=a
            observed[key]+=1
            strata[c]+=1
            assert expected.setdefault(key,w)==w
        assert dict(observed)==expected
        total+=len(observed)
        print('k',k,'valid',sum(observed.values()),'keys',len(observed),'strata',sorted(strata.items()))
    return total


def conv(a,b,N):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(N+1)]


def powseries(a,p,N):
    out=[Q(1)]+[Q(0)]*N
    if p<0:
        b=[1/a[0]]+[Q(0)]*N
        for j in range(1,N+1):
            b[j]=-sum(a[i]*b[j-i] for i in range(1,j+1))/a[0]
        a,p=b,-p
    for _ in range(p):
        out=conv(out,a,N)
    return out


def addpoly(a,b):
    c=a.copy()
    for j,x in b.items():
        c[j]=c.get(j,Q(0))+x
    return c


def intpoly(a,lo):
    b={j+1:x/Q(j+1) for j,x in a.items()}
    b[0]=-sum(x*lo**j for j,x in b.items())
    return b


def chain_test(N=8):
    h=[Q(comb(3*j,j),2*j+1) for j in range(N+1)]
    h2=conv(h,h,N)
    checks=0
    for u in range(6):
      for d in range(1,4):
       for j in range(3):
        for lo,x in ((Q(0),Q(1)),(Q(1,5),Q(2,3))):
            # r(z,x)=z^d x^j, W_x=r+z(3theta+u+1)(H(zx)^2 W)
            w=[{} for _ in range(N+1)]
            for n in range(1,N+1):
                f={j:Q(1)} if n==d else {}
                for i in range(n):
                    factor=(3*(n-1)+u+1)*h2[i]
                    f=addpoly(f,{a+i:v*factor for a,v in w[n-1-i].items()})
                w[n]=intpoly(f,lo)
            lhs=[sum(v*x**a for a,v in f.items()) for f in w]
            # H_x=H(zx), z_y=z H_x^3/(1+z H_x^3 y)^3.
            # Exact characteristic integral, expanded by binomial theorem.
            hx=[h[i]*x**i for i in range(N+1)]
            invd=powseries([3-2*hx[0]]+[-2*t for t in hx[1:]],-1,N)
            p=u-1+3*d
            rhs=[Q(0)]*(N+1)
            for a in range(N-d+1):
                cc=(-1)**a*comb(p+a-1,a)
                if a:
                    cc-=2*(-1)**(a-1)*comb(p+a-2,a-1)
                coeff=cc*(x**(j+a+1)-lo**(j+a+1))/Q(j+a+1)
                hs=conv(powseries(hx,p+3*a,N),invd,N)
                for b in range(N-d-a+1):
                    rhs[d+a+b]+=coeff*hs[b]
            assert lhs==rhs,(u,d,j,lo,x,lhs,rhs)
            checks+=N+1
    return checks


if __name__=='__main__':
    print('skeleton keys PASS',check_diagrams())
    print('chain coefficient comparisons PASS',chain_test())
