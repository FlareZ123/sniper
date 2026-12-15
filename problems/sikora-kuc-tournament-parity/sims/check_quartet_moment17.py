#!/usr/bin/env python3
"""Independent exact orientation-system replay for A17's four-sample law."""
from fractions import Fraction
from itertools import combinations
from math import comb, factorial
from random import Random

def falling(n, u):
    return factorial(n)//factorial(n-u) if 0 <= u <= n else 0

def rank_weight(n, sets):
    m = len(sets[0])
    c = ((m-1)//2) & 1
    edge = {e:i for i,e in enumerate(combinations(range(n),2))}
    width = len(edge)
    aug = 1 << width
    piv = {}
    bad = False
    for s in sets:
        for v in s:
            row = (c ^ (sum(u>v for u in s)&1))*aug
            for u in s:
                if u != v:
                    row ^= 1 << edge[tuple(sorted((u,v)))]
            while row & (aug-1):
                k = (row & (aug-1)).bit_length()-1
                if k not in piv:
                    piv[k] = row
                    break
                row ^= piv[k]
            else:
                bad |= bool(row & aug)
    rank = len(piv)
    exponent = len(sets)*(m-1)-rank
    assert exponent >= 0
    return 0 if bad else 1 << exponent

def members(n, sets):
    return [sum((1<<i) for i,s in enumerate(sets) if v in s) for v in range(n)]

def quartet_formula(n, sets):
    xs = members(n, sets)
    value = 1
    for tri in (7,11,13,14):
        if not any((x&tri).bit_count()==1 for x in xs):
            pair = tri & (tri-1)
            t = sum((x&tri)==pair for x in xs)
            value += (-1)**t
    for opp in ((3,12),(5,10),(9,6)):
        if all(x.bit_count() in (0,3,4) or x in opp for x in xs):
            value += 1
    if all(x.bit_count()%2==0 for x in xs):
        value += (1<<xs.count(15))-1
    assert value >= 0
    return value

def third_correction(n,m):
    return sum(Fraction((-1)**t*falling(n,m+t),
                        6*factorial(t)**3*factorial(m-2*t))
               for t in range(1,(m-1)//2+1))

def cycle_count(n,m):
    z=Fraction(0)
    for x in range(1,m+1):
        for y in range(1,m+1):
            for d in range(m+1):
                a=m-x-2*y-d
                b=m-2*x-y-d
                if min(a,b)<0:
                    continue
                u=a+b+2*x+2*y+d
                z += Fraction(falling(n,u),
                              8*factorial(a)*factorial(b)*
                              factorial(x)**2*factorial(y)**2*factorial(d))
    return z

def even_count(n,m):
    z=Fraction(0)
    for d in range(m+1):
        for a in range(m-d+1):
            for b in range(m-d-a+1):
                c=m-d-a-b
                if sum(t>0 for t in (a,b,c))<2:
                    continue
                z += Fraction(((1<<d)-1)*falling(n,2*m-d),
                              24*factorial(a)**2*factorial(b)**2*
                              factorial(c)**2*factorial(d))
    return z

def check_exhaustive():
    total=0
    for n in range(4,8):
        for m in range(3,n+1,2):
            allsets=[frozenset(s) for s in combinations(range(n),m)]
            N=len(allsets)
            sums=0
            c3=third_correction(n,m)
            c4=cycle_count(n,m)
            e4=even_count(n,m)
            assert all(x.denominator==1 for x in (c3,c4,e4))
            for q in combinations(allsets,4):
                literal=rank_weight(n,q)
                formula=quartet_formula(n,q)
                assert literal==formula,(n,m,q,literal,formula)
                sums += literal
                total += 1
            assert sums==comb(N,4)+(N-3)*c3+c4+e4,(n,m,sums,c3,c4,e4)
            print("exhaustive",n,m,"quartets",comb(N,4),"weight",sums,
                  "S3",c3,"C4",c4,"E4",e4,flush=True)
    return total

def check_random():
    rng=Random(17042026)
    count=0
    for _ in range(8000):
        n=rng.randrange(5,19)
        m=rng.randrange(3,n,2)
        if comb(n,m)<4:
            continue
        q=set()
        while len(q)<4:
            q.add(frozenset(rng.sample(range(n),m)))
        q=tuple(q)
        assert rank_weight(n,q)==quartet_formula(n,q),(n,m,q)
        count+=1
    # Deliberately cover the rank-deficient and four-cycle-only families,
    # whose large-m frequency in independent sampling is very small.
    for m in range(3,14,2):
        for d in range(m+1):
            for a in range(m-d+1):
                for b in range(m-d-a+1):
                    c=m-d-a-b
                    if sum(t>0 for t in (a,b,c))<2: continue
                    atoms=[(3,a),(12,a),(5,b),(10,b),(9,c),(6,c),(15,d)]
                    xs=[x for x,t in atoms for _ in range(t)]
                    q=tuple(frozenset(v for v,x in enumerate(xs) if x>>i&1)
                            for i in range(4))
                    assert rank_weight(len(xs),q)==1<<d
                    assert quartet_formula(len(xs),q)==1<<d
                    count+=1
        for x in range(1,m+1):
            for y in range(1,m+1):
                for d in range(m+1):
                    a=m-x-2*y-d; b=m-2*x-y-d
                    if min(a,b)<0: continue
                    atoms=[(5,a),(10,b),(14,x),(11,x),(13,y),(7,y),(15,d)]
                    xs=[u for u,t in atoms for _ in range(t)]
                    q=tuple(frozenset(v for v,u in enumerate(xs) if u>>i&1)
                            for i in range(4))
                    assert len(set(q))==4 and all(len(s)==m for s in q)
                    literal=rank_weight(len(xs),q)
                    assert literal==quartet_formula(len(xs),q)
                    if a>0 and b>0: assert literal==2
                    count+=1
    return count

def check_hosts():
    # Entire tournament enumeration, independent of the dual rank solver.
    n=5
    es=list(combinations(range(n),2))
    host_count=1<<len(es)
    for m in (3,5):
        sets=list(combinations(range(n),m))
        N=len(sets); p=Fraction(1,1<<(m-1))
        c=((m-1)//2)&1
        s3=third_correction(n,m); c4=cycle_count(n,m); e4=even_count(n,m)
        numer=[0]*5
        for z in range(host_count):
            out=[0]*n
            for k,(i,j) in enumerate(es):
                if z>>k&1: out[j]|=1<<i
                else: out[i]|=1<<j
            X=0
            for s in sets:
                mask=sum(1<<v for v in s)
                X += all(((out[v]&mask).bit_count()&1)==c for v in s)
            for k in range(5): numer[k]+=comb(X,k)
        expected=[Fraction(1),N*p,comb(N,2)*p**2,
                  (comb(N,3)+s3)*p**3,
                  (comb(N,4)+(N-3)*s3+c4+e4)*p**4]
        assert [Fraction(v,host_count) for v in numer]==expected
    return host_count

if __name__=="__main__":
    e=check_exhaustive(); r=check_random(); h=check_hosts()
    print(f"PASS exhaustive_quartets={e} targeted_and_random={r} hosts={h}")
