#!/usr/bin/env python3
"""Exact prime-field diagnostic for the variable-anchor proof (not a proof premise)."""
from itertools import combinations
from random import Random


def run(n, q, sig, trials, rng):
    m = 1 << n
    U = [0] * m
    V = [0] * n
    S = [(0,) * 0] + [s for k in range(1, n + 1) for s in combinations(range(n), k)]
    def add(a,b): return ([(x+y)%q for x,y in zip(a[0],b[0])], [(x+y)%q for x,y in zip(a[1],b[1])])
    def mul(c,a): return ([(c*x)%q for x in a[0]], [(c*x)%q for x in a[1]])
    def sub(a,b): return add(a,mul(-1,b))
    def C(j,u):
        bit=1<<j; out=[0]*m
        for k in range(m):
            if k&bit: out[k^bit] = (-1 if (k&(bit-1)).bit_count()%2 else 1)*u[k]%q
        return out
    def contr(z,u):
        out=[0]*m
        for j,c in enumerate(z):
            if c:
                for i,x in enumerate(C(j,u)): out[i]=(out[i]+c*x)%q
        return out
    def product(a,b):
        u,z=a; w,t=b
        return ([(x+sig*y)%q for x,y in zip(contr(t,u),contr(z,w))],[(w[0]*x+sig*u[0]*y)%q for x,y in zip(z,t)])
    def coord(j): return [int(i==j) for i in range(n)]
    def wordC(s,u):
        for j in reversed(s): u=C(j,u)
        return u[0]
    checks=0
    for _ in range(trials):
        h=[rng.randrange(q) if not k&1 and k.bit_count()>=2 else 0 for k in range(m)]
        bs=[[rng.randrange(q) for k in range(m)] for i in range(1,n)]
        while not any(b[1<<j] for b in bs for j in range(1,n)):
            bs[rng.randrange(n-1)][1<<rng.randrange(1,n)]=rng.randrange(1,q)
        a=(h.copy(),coord(0)); a[0][0]=1
        def E(y): return product(a,product(a,y))
        def Q(y): return sub(y,E(y))
        xs=[a]
        for j,b in enumerate(bs,1):
            u=[(x+sig*y)%q for x,y in zip(b,C(j,h))]
            z=coord(j); z[0]=(-sig*(u[0]+u[1]))%q
            xs.append((u,z))
        P=[a]+[E(x) for x in xs[1:]]
        for j in range(1,n):
            assert P[j]==(mul(sig,(C(j,h),V))[0],coord(j))
            assert Q(xs[j])[0]==bs[j-1]
        def D(j,y): return mul(sig,Q(product(P[j],y)))
        def wordD(s,y):
            for j in reversed(s): y=D(j,y)
            return y[0][0]
        def K(T,p): return mul(sig,E(product(T,p)))
        # All scalar gates are real evaluations, not symbolic assumptions.
        for j in range(1,n):
            p=P[1]
            for k in range(n):
                T=D(k,Q(xs[j]))
                p=K(T,p)
                assert p[0][0]==0 and E(p)==p
            expected=1
            for k in range(n): expected=expected*bs[j-1][1<<k]%q
            assert p[1][1]==expected
            checks+=n
        i,r=next((i,r) for i,b in enumerate(bs,1) for r in range(1,n) if b[1<<r])
        y=Q(xs[i]); c=[wordD((j,),y) for j in range(n)]; inv=pow(c[r],-1,q)
        yr=mul(-inv,D(r,D(r,y))); ys={r:yr}
        assert yr[0]==C(r,h)
        for j in range(1,n):
            if j==r: continue
            yy=sub(mul(-inv,add(D(j,D(r,y)),D(r,D(j,y)))),mul(c[j]*inv,yr))
            assert yy[0]==C(j,h); ys[j]=yy; checks+=1
        hc={s:0 for s in S if len(s)<2 or 0 in s}
        def reconstruct(s,y):
            return (wordD(s,y)+sum(hc[s[:k]]*wordD(s[k:],y) for k in range(1,len(s)+1)))%q
        for s in S:
            if s in hc: continue
            hc[s]=reconstruct(s[:-1],ys[s[-1]])
            assert hc[s]==wordC(s,h); checks+=1
        for j,b in enumerate(bs,1):
            for s in S:
                assert reconstruct(s,Q(xs[j]))==wordC(s,b); checks+=1
    return checks

if __name__=='__main__':
    rng=Random(5706); total=0; tuples=0
    for q in (2,3,5,7):
        for n,t in ((2,30),(3,50),(4,30),(5,12),(6,3)):
            for sig in (1,-1):
                total+=run(n,q,sig,t,rng); tuples+=t
    print(f'PASS {tuples} tuples, {total} exact gate/recovery checks')
