#!/usr/bin/env python3
"""Exact rational and integer diagnostics for the half-radius profile theorem.
No external packages. Analytic proof, not this finite checker, establishes all R.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from random import Random

@lru_cache(None)
def configs(ws, d):
    out = []
    for c in product(*(range((d+w-1)//w+1) for w in ws)):
        v = sum(w*x for w,x in zip(ws,c))
        if v >= d and all(x == 0 or v-w < d for w,x in zip(ws,c)):
            out.append(c)
    return tuple(out)

def solve(rows):
    a = [[Q(v) for v in row] for row in rows]
    m = len(a)
    for i in range(m):
        k = next((k for k in range(i,m) if a[k][i]), None)
        if k is None: return None
        a[i],a[k] = a[k],a[i]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for k in range(m):
            if k != i and a[k][i]:
                v = a[k][i]
                a[k] = [x-v*y for x,y in zip(a[k],a[i])]
    return tuple(row[-1] for row in a)

@lru_cache(None)
def vertices(ws,d):
    m = len(ws)
    cs = configs(ws,d)
    rows = [(*c,1) for c in cs]
    for j in range(m):
        e = tuple(int(i==j) for i in range(m))
        rows += [(*e,0),(*e,1)]
    vs = set()
    for rs in combinations(rows,m):
        y = solve(rs)
        if y is not None and all(0 <= z <= 1 for z in y) and all(sum(x*z for x,z in zip(c,y)) >= 1 for c in cs):
            vs.add(y)
    assert vs
    return tuple(sorted(vs))

def H(ws,b,d):
    return min(sum(x*y for x,y in zip(b,v)) for v in vertices(ws,d))

@lru_cache(None)
def homogeneous(ws,b,d):
    return max([0]+[1+homogeneous(ws,tuple(x-y for x,y in zip(b,c)),d) for c in configs(ws,d) if all(x>=y for x,y in zip(b,c))])

@lru_cache(None)
def pack(ws,b,tails):
    if not tails: return True
    if sum(w*x for w,x in zip(ws,b)) < sum(tails): return False
    d,*rest = tails
    return any(pack(ws,tuple(x-y for x,y in zip(b,c)),tuple(rest)) for c in configs(ws,d) if all(x>=y for x,y in zip(b,c)))

def head_cover(R, a, ws, b, arms):
    for j,h in enumerate((R,)+tuple((w-1)//2 for w in ws)):
        if (a,)+b and ((a,)+b)[j] == 0: continue
        A = a-int(j==0)
        rem = tuple(x-int(j==i+1) for i,x in enumerate(b))
        for arm,z in [(-1,0)]+[(i,z) for i,L in enumerate(arms) for z in range(1,min(h,L)+1) if i==0 or arms[i]!=arms[i-1]]:
            tails = sorted((max(0,L-h+z-(2*z if i==arm else 0)) for i,L in enumerate(arms)),reverse=True)
            if pack(ws,rem,tuple(x for x in tails[A:] if x)):
                return True
    return False

def deficits(R,a,ws,b):
    W = sum(w*x for w,x in zip(ws,b))
    return [(R+d)*H(ws,b,d)-a*(R+1-d)-W for d in range(1,R+1)]

def parts_at_most(n,maxpart):
    if n==0: yield ()
    else:
        for p in range(min(n,maxpart),1-1,-1):
            for rest in parts_at_most(n-p,p): yield (p,)+rest

def pprice(w,d,t):
    q,r=divmod(d,w)
    return q*t+min(t,r)

def three_threshold(R,a,w,b):
    out=[Q(0)]
    for d in range(1,R+1):
        q=(d+w-1)//w; r=d-(q-1)*w
        out.append(Q(a*d*(R+1-d),R)-w*b)
        out.append(Q(r*q*a*(R+1-d)-r*(R+d-q*w)*b,R+d-r*q))
    return max(out)

def min_singles(w,b,tails):
    return max(sum(pprice(w,d,t) for d in tails)-t*b for t in range(w+1))

def run():
    rng=Random(6606)
    homogeneous_n=coeff_n=balanced_n=three_n=packing_n=hub_n=exact_n=0
    for R in range(1,8):
        ws=tuple(range(1,2*(R//2)+2,2))
        for d in range(1,R+1):
            for y in vertices(ws,d):
                for w,z in zip(ws,y):
                    assert (R+d)*z-w >= (1 if w<=R else d-1)
                    coeff_n+=1
            for b in product(range(4),repeat=len(ws)):
                h=H(ws,b,d); i=homogeneous(ws,b,d)
                assert i<=h<i+len(ws)
                homogeneous_n+=1
        for _ in range(70):
            a=rng.randrange(2,7); b=tuple(rng.randrange(0,6) for _ in ws)
            C=a*(2*R+1)+sum(w*x for w,x in zip(ws,b))
            for d in range(1,R+1):
                n=(C-1)//(R+d)
                if homogeneous(ws,b,d)<n-a:
                    assert not head_cover(R,a,ws,b,(R+d,)*n),(R,a,ws,b,d,n)
                    balanced_n+=1
        # Sample nontrivial exact universal profiles in the sufficient band.
        for _ in range(20):
            a=rng.randrange(2,5); b=[rng.randrange(0,6) for _ in ws]
            K=2*R*(len(ws)+1)-1
            b[0]+=max(0,int(-min(deficits(R,a,ws,tuple(b))))+K+2)
            b=tuple(b); assert min(deficits(R,a,ws,b))>=K
            C=a*(2*R+1)+sum(w*x for w,x in zip(ws,b))
            for _ in range(15):
                arms=[]; n=rng.randrange(C)
                while n:
                    L=rng.randrange(1,min(n,2*R)+1); arms.append(L); n-=L
                tails=tuple(x-R for x in sorted(arms,reverse=True)[a-1:] if x>R)
                assert pack(ws,b,tails)
                hub_n+=1
        if R<=3:
            for a in range(2,4):
                for b in product(range(3),repeat=len(ws)):
                    C=a*(2*R+1)+sum(w*x for w,x in zip(ws,b))
                    if C>25: continue
                    # Exact capped oracle at all orders, no monotonicity assumption.
                    u=all(head_cover(R,a,ws,b,arms) for n in range(C) for arms in parts_at_most(n,2*R))
                    if u:
                        assert all(z>=-(R+d) for d,z in enumerate(deficits(R,a,ws,b),1))
                    exact_n+=1
        for w in ws[1:]:
            for d in range(1,R+1):
                q=(d+w-1)//w; r=d-(q-1)*w
                for b,c in product(range(8),repeat=2):
                    assert H((1,w),(c,b),d)==min(Q(w*b+c,d),Q(r*b+c,r*q))
                    three_n+=1
            for _ in range(60):
                tails=tuple(sorted((rng.randrange(1,2*R+1) for _ in range(rng.randrange(0,9))),reverse=True)); b=rng.randrange(0,10)
                c=min_singles(w,b,tails)
                assert pack((1,w),(c,b),tails)
                if c: assert not pack((1,w),(c-1,b),tails)
                packing_n+=1
    print('PASS',dict(homogeneous=homogeneous_n,dual_coefficients=coeff_n,balanced_obstructions=balanced_n,three_level_dual=three_n,integer_mixed_packing=packing_n,sufficient_hub=hub_n,exact_capped_profiles=exact_n))

if __name__=='__main__': run()
