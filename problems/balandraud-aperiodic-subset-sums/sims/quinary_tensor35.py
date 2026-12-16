from itertools import product, combinations
from random import Random

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&16: a ^= 19
    return z

def power(a,n):
    z=1
    for _ in range(n): z=mul(z,a)
    return z
zeta=power(2,3)
assert power(zeta,5)==1 and zeta!=1
z=[power(zeta,i) for i in range(5)]

def fval(f,x):
    x%=5
    return 0 if x==0 else ((f>>(min(x,5-x)-1))&1)

def parity(f,a):
    return sum(fval(fi,ai) for fi,ai in zip(f,a))%2

def hat(f,r):
    s=0
    for c in range(5):
        if fval(f,c): s ^= z[(-r*c)%5]
    return s

def form(f,args):
    s=0
    for i,fi in enumerate(f):
        for r in range(1,5):
            v=hat(fi,r)
            for a in args: v=mul(v,z[(a[i]*r)%5]^1)
            s^=v
    return s

def add(a,b,sgn=1): return tuple((x+sgn*y)%5 for x,y in zip(a,b))
def neg(a): return tuple(-x%5 for x in a)
def good(f,seq):
    for r in (2,3):
        for J in combinations(seq,r):
            t=sum(parity(f,a) for a in J)%2
            for s in product((1,-1),repeat=r-1):
                v=J[0]
                for a,e in zip(J[1:],s): v=add(v,a,e)
                if parity(f,v)!=t: return False
    return True

for f in product(range(4),repeat=2):
    for a in product(range(5),repeat=2):
        t=parity(f,a); d=parity(f,add(a,a))
        assert form(f,[a,a])==d
        assert form(f,[a,neg(a)])==0
        assert form(f,[a,a,a])==t
        assert form(f,[a,a,neg(a)])==d
        assert form(f,[a,neg(a),neg(a)])==d
        for b in product(range(5),repeat=2):
            for e in (1,-1):
                b1=b if e==1 else neg(b)
                assert form(f,[a,b1])==parity(f,add(a,b1))^parity(f,a)^parity(f,b1)
print('scalar Fourier identities: PASS')

# Enumerate all maximal admissible lists (indices may repeat) in dimensions 1,2.
# Retain only relevant (t,d) != (0,0), since deleting extras preserves identities.
for dim in (1,2):
    nodes=0; best=0
    for f in product(range(4),repeat=dim):
        k=sum(bool(x) for x in f)
        V=[a for a in product(range(5),repeat=dim) if parity(f,a) or parity(f,add(a,a))]
        # signs of a may be normalized because all sign tests are made
        V=[a for a in V if a<=neg(a)]
        def visit(seq,j):
            global nodes,best
            nodes+=1; best=max(best,len(seq))
            assert len(seq)<=2*k,(f,seq)
            for i in range(j,len(V)):
                a=V[i]
                if good(f,seq+[a]): visit(seq+[a],i)
        visit([],0)
    print('exhaustive relevant indexed lists',dim,nodes,best)

rng=Random(3504851)
for dim in (3,4,5,6):
    for _ in range(1000):
        f=tuple(rng.randrange(4) for _ in range(dim)); seq=[]
        for i in range(25):
            a=tuple(rng.randrange(5) for _ in f)
            if (parity(f,a) or parity(f,add(a,a))) and good(f,seq+[a]): seq.append(a)
        assert len(seq)<=2*sum(bool(x) for x in f)
print('random compatible-list diagnostics: PASS')

# Minimum-counterexample arithmetic: all m in ranges, maximal admissible d.
def F(m): return 1+(m+1)**2//4
def budget(m):
    from math import isqrt
    return m-(1+isqrt(2*F(m)-1))
def mind_active(m): return m-max(a for a in range(m) if 2*F(a)<F(m))
def rankmax(m):
    d=0
    while 5**(d+1)<F(m): d+=1
    return d
for m in list(range(40,49))+list(range(54,201)):
    d=rankmax(m); b=budget(m)
    assert b>=2*d+3 and mind_active(m)>4*d,(m,d,b,mind_active(m))
print('cutoff arithmetic 40..48,54..200: PASS')
print('m,d,b,minactive',[(m,rankmax(m),budget(m),mind_active(m)) for m in range(40,61)])
