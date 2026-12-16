#!/usr/bin/env python3
"""Finite independent integer replay of A39's pivot/coalescence theorem.
No external libraries; run with Python 3. The accompanying proof is all-parameter.
"""
from itertools import product
import random


def ceil(a, d):
    return -((-a) // d)


def make(j, mode):
    m = 13*j+9
    A, B, C = 4*j+3, 6*j+4, 8*j+6
    U = [t for t in range(1, m) if t not in (1, A, C, m-1)] + [m, m]
    V = [t for t in range(1, m) if t not in (1, B, m-1)] + [m, m]
    rng = random.Random(3912+j)
    rows = []
    for col, Ts in enumerate((U, V)):
        rem = set(t for t in Ts if t <= m-3)
        opts = [(w, t) for w in range(2, m+1) if m % w == 0
                for t in range(1, m//w-2)
                if all(t+i*(m//w) in rem for i in range(w))]
        if mode == 'pair':
            opts = [(w, t) for w, t in opts if w == 2]
        elif mode == 'random':
            rng.shuffle(opts)
        elif mode == 'large':
            opts.sort(reverse=True)
        else:
            opts = []
        for w, t in opts:
            members = tuple(t+i*(m//w) for i in range(w))
            if not set(members) <= rem:
                continue
            if mode == 'random' and rng.randrange(3) == 0:
                continue
            rem.difference_update(members)
            rows.append((col, w, t, 2*w, members))
            for s in range(-2*m, 2*m+1):
                assert sum(ceil(2*s-2*z+1, 2*m) for z in members) == ceil(2*w*s-2*w*t+1, 2*m)
                assert ((2*w*(t-s)-1) % (2*m) == 2*m-1) == any((2*(z-s)-1) % (2*m) == 2*m-1 for z in members)
        for t in sorted(rem) + [m-2, m, m]:
            rows.append((col, 1, t, 2 if t <= m-3 else 1, (t,)))
    u = tuple(2*w if col == 0 else 0 for col,w,t,q,mem in rows) + (1,5)
    v = tuple(2*w if col == 1 else 0 for col,w,t,q,mem in rows) + (3,1)
    r = tuple(2*w*t-1 for col,w,t,q,mem in rows) + (m-1,m)
    q = tuple(q for col,w,t,q,mem in rows) + (3,5)
    assert sum(u) == sum(v) == 2*m and sum(q) == 4*m-8
    delta = [0]*len(u)
    for col in (0,1):
        i = next(i for i,row in enumerate(rows) if row[:3] == (col,1,m))
        delta[i] = 2
    for i, row in enumerate(rows):
        if row[:3] == (0,1,A-1):
            delta[i] = 2
    return m, u, v, r, q, tuple(delta), rows


def literal_socle(d, u, v, x, k, no_descent=False):
    """Exhaustive mixed-count bounds from divisibility, independent of gain table.
    Count lengths exactly. Track all generators usable at each length-k augmentation.
    """
    n = len(x)
    smax = min((a+1)//w for a,w in zip(x,u) if w)
    tmax = min((a+1)//w for a,w in zip(x,v) if w)
    ordinary = -1
    aug = [-1]*n
    uses = [0]*n
    for s,t in product(range(smax+1),range(tmax+1)):
        z = [a-s*b-t*c for a,b,c in zip(x,u,v)]
        bad = [i for i,a in enumerate(z) if a < 0]
        if len(bad)>1 or (bad and z[bad[0]] != -1):
            continue
        floors = [a//d for a in z]
        cap = s+t+sum(floors)
        if not bad:
            ordinary=max(ordinary,cap)
        for i in (bad if bad else range(n)):
            hit = z[i] % d == d-1
            acap=cap+int(hit)
            aug[i]=max(aug[i],acap)
            if no_descent and acap >= k:
                # In a socle acap = k, so every available factor must be used.
                assert acap == k
                mask = ((int(s>0)<<n) | (int(t>0)<<(n+1)))
                for h,f in enumerate(floors):
                    if f+int(h==i and hit)>0:
                        mask |= 1<<h
                uses[i] |= mask
    assert ordinary == k-1 and all(a == k for a in aug), (ordinary,k,min(aug),max(aug))
    if no_descent:
        common=(1<<(n+2))-1
        for mask in uses:
            common &= mask
        assert common == 0, ('descent',common)
    return (smax+1)*(tmax+1)


def check(j, mode):
    m,u,v,r,q,delta,rows = make(j,mode)
    d=2*m; n=len(r)
    e=sum(w-1 for col,w,t,qq,mem in rows)
    E=2*m*m-4*m-36*j-21-e*(m-1)
    y=tuple((a-(2*m-1)*b-(m-1)*c)%d for a,b,c in zip(r,u,v))
    assert y[-1]==6 and sum(y)==E-1
    b=list(y); b[-1]=d-1
    b=tuple(a+h for a,h in zip(b,delta))
    assert max(b)<d and min(b)>=0
    assert sum(b)-d+1 == E-7+sum(delta) < E
    hits=[False]*n
    oldmin=[]
    orbit=set()
    for p,s,t in product(range(2),range(m),range(m)):
        z=tuple((a-(s+p*m)*x-t*z)%d for a,x,z in zip(r,u,v))
        assert z not in orbit
        orbit.add(z)
        assert sum(z)>=sum(y)
        if sum(z)==sum(y): oldmin.append((p,s,t))
        # The new orbit is a translate of the old one; test every class.
        z=list(z); z[-1]=(z[-1]-7)%d
        z=tuple((a+h)%d for a,h in zip(z,delta))
        assert sum(z)>=sum(b), ('nonleader',j,mode,p,s,t)
        if sum(z)==sum(b) and p==1:
            hits=[h or a==d-1 for h,a in zip(hits,z)]
    assert oldmin==[(1,m-1,m-1)] and all(hits)
    assert len(orbit)==2*m*m
    old=tuple(d*a+b for a,b in zip(q,r))
    early=tuple((m-1)*(a+c)+h for a,c,h in zip(u,v,b))
    ncounts=literal_socle(d,u,v,old,4*m-5,True)
    ncounts+=literal_socle(d,u,v,early,2*m-1)
    # Independently replay the persistence for one ray and one next power.
    X=list(early); X[-1]+=d
    ncounts+=literal_socle(d,u,v,X,2*m)
    print(f'PASS j={j} mode={mode} n={n} excess={e} old={E} early={sum(b)-d+1} orbit={len(orbit)} count-tests={ncounts}',flush=True)


if __name__=='__main__':
    for j in (2,3,5,7):
        for mode in ('none','pair','large','random'):
            check(j,mode)
