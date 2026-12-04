from fractions import Fraction as F
from random import Random
from math import lcm, gcd
from collections import defaultdict

rng = Random(20261204)

def ceil(x):
    return -(-x.numerator // x.denominator)

def cyclic_check(word, min_gap):
    pos = defaultdict(list)
    for i, a in enumerate(word):
        pos[a].append(i)
    for locations in pos.values():
        gaps = [b-a for a,b in zip(locations, locations[1:]+[locations[0]+len(word)])]
        assert min(gaps) >= min_gap

for _ in range(2500):
    q = rng.randrange(1,151)
    eps = F(rng.randrange(1,21), 40)
    m = ceil((1+eps)*q)
    H = ceil((1+eps)*q/eps)+rng.randrange(100)
    r = (H+m-1)//m
    assert r*q <= H <= r*m
    excess = H-r*q
    word = []
    for _ in range(r):
        extra = min(excess,m-q)
        word.extend(range(q+extra))
        excess -= extra
    assert excess == 0 and len(word) == H
    cyclic_check(word,q)

for _ in range(2000):
    k = rng.randrange(1,8)
    delta = F(rng.randrange(1,13),12)
    eps = delta/8
    L = ceil(4*k/delta)
    pmin = ceil(L*(2+eps)/eps)
    ps = sorted(rng.sample(range(pmin, pmin+5000),k))
    xs = [rng.randrange(p+1) for p in ps]
    D = sum((F(x,p) for x,p in zip(xs,ps)),F(0))
    if D < 1+delta:
        xs[-1] += ceil((1+delta-D)*ps[-1])
    D = sum((F(x,p) for x,p in zip(xs,ps)),F(0))
    qs = [ceil(F(p,L)) for p in ps]
    ms = [ceil((1+eps)*q) for q in qs]
    assert D >= 1+delta
    assert all(m <= (1+2*eps)*F(p,L) for m,p in zip(ms,ps))
    assert sum(x//m for x,m in zip(xs,ms)) >= L

for _ in range(1000):
    K = rng.randrange(2,12)
    M = K*rng.randrange(10,30)
    ps = [rng.randrange(3,256*M) for _ in range(200)]
    d0 = sum(map(lambda p:F(1,p),ps),F(0))
    rounded = F(0)
    low = F(0)
    counts = defaultdict(lambda:defaultdict(int))
    for p in ps:
        if p <= 2*M:
            low += F(1,p)
            rounded += F(1,p)
            continue
        j=1
        while p > 2*M*(1<<j):
            j += 1
        assert M*(1<<j) < p <= 2*M*(1<<j)
        i=ceil(F(p-M*(1<<j),(M//K)*(1<<j)))
        q=M+i*(M//K)
        assert 1 <= i <= K
        pnew=q*(1<<j)
        assert p <= pnew <= (1+F(1,K))*p
        counts[q][j]+=1
        rounded += F(1,pnew)
    discard = F(0)
    for q,cs in counts.items():
        for j in range(max(cs),0,-1):
            n,r = divmod(cs[j],2)
            cs[j-1] += n
            discard += F(r,q*(1<<j))
        low += F(cs[0],q)
    assert rounded >= d0/(1+F(1,K))
    assert rounded-low == discard <= F(K,M)

t8=F(17597971,14002560)
T=F(31419,25000)
K=10**6; M=10**12
assert t8/(1+F(1,K))-F(K,M) > T
for n in range(1,101):
    a,b=2*n,2*(n+1)
    assert F(n,a)+F(n+1,b)==1
    H=lcm(a,b)
    assert H==2*n*(n+1)
    if n<=30:
        pos=defaultdict(list)
        for t in range(H):
            i=t//2
            agent=(t%2,i%(n if t%2==0 else n+1))
            pos[agent].append(t)
        for (typ,_),pp in pos.items():
            assert all(y-x==(a if typ==0 else b) for x,y in zip(pp,pp[1:]+[pp[0]+H]))
print('PASS: 2500 cyclic lane words; 2000 lane-capacity inequalities; 1000 dyadic-grid instances; exact t8 slack; 100 two-team lower-bound instances.')
print('t8 - T =',t8-T)
print('retained slack =', t8/(1+F(1,K))-F(K,M)-T)

cases=0
for b in range(2,151):
    bound=max(b,(b-2)*(b//2))
    for a in range(1,b):
        for x in range(1,a):
            y=(b*(a-x)+a-1)//a
            if x+y>=b:
                L=b
            else:
                q=(a*(b-y)+b-1)//b
                assert 1<=q<=x
                L=min(a*y//gcd(a-x,y),b*q//gcd(b-y,q))
            assert L<=bound,(a,b,x,y,L,bound)
            cases+=1
            if b<=25:
                L1=a*y//gcd(a-x,y)
                word=[]; ia=ib=0
                for t in range(L1):
                    if (t+1)*x//a>t*x//a:
                        word.append(('a',ia%x)); ia+=1
                    else:
                        word.append(('b',ib%y)); ib+=1
                assert ia%x==ib%y==0
                pos=defaultdict(list)
                for t,agent in enumerate(word): pos[agent].append(t)
                for agent,pp in pos.items():
                    assert all(v-u >= (a if agent[0]=='a' else b) for u,v in zip(pp,pp[1:]+[pp[0]+L1]))
for n in range(2,101):
    a,b=2*n-1,2*n+1
    assert F(n,a)+F(n,b)==1+F(1,a*b)
    H=n*a
    assert a*n//gcd(a-n,n)==H
    assert n*(H//a)+n*(H//b)>=H
    assert all(n*(L//a)+n*(L//b)<L for L in range(1,H))
print('PASS:',cases,'two-team upper-bound cases through P=150; direct cyclic lifts through P=25; 99 odd-P exact capacity lower bounds.')
