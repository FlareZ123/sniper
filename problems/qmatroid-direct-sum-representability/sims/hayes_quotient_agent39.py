"""Exact rank/Walsh certificate for quotient Hayes counting (Python 3).

Run alongside first_odd_height_five_agent39.py. No external dependencies.
"""
from first_odd_height_five_agent39 import B, ELL, FACTORS, deg, mul, rem, gcd, powp, irr, split, span
from itertools import combinations
from collections import Counter
from fractions import Fraction


def basis(cols):
    p = {}
    for x in cols:
        while x:
            j = deg(x)
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return p


def rows(cols, width):
    return [sum(((c >> j) & 1) << i for i,c in enumerate(cols)) for j in range(width)]


def kernel(R, k):
    p = basis(R)
    out = []
    for i in range(k):
        if i in p:
            continue
        x = 1 << i
        for j,r in sorted(p.items()):
            if (r & x).bit_count() % 2:
                x ^= 1 << j
        assert all(not (r & x).bit_count() % 2 for r in R)
        out.append(x)
    assert len(out) == k-len(p)
    return out


def quotient(a,b):
    q = 0
    while a and deg(a) >= deg(b):
        j = deg(a)-deg(b)
        q ^= 1 << j
        a ^= b << j
    assert a == 0
    return q


def residue(f):
    return {2:5465,31:26,501:24391}.get(f,2)


def cramer(b,c,h):
    u,v = split(b)
    w,z = split(c)
    E,O = split(h)
    return mul(z,E)^mul(w,O), mul(v,E)^mul(u,O)


def constraints():
    assert all(irr(f) and gcd(residue(f),f)==1 for f,e in FACTORS)
    S = sorted(span(B))
    assert len(S)==len(set(S))==32
    out = []
    maxes = Counter()
    for b,c in combinations(S[1:],2):
        if c >= b^c:
            continue
        u,v = split(b)
        w,z = split(c)
        D = mul(u,z)^mul(v,w)
        assert D
        delta,H = deg(D),max(deg(b),deg(c))-3
        assert H >= 0
        assert ELL >= H+2*max(deg(v),deg(z))-2*delta+1
        assert ELL >= H+2*max(deg(u),deg(w))-2*delta
        cols = [tuple(a>>delta for a in cramer(b,c,1<<(i+1))) for i in range(H+1)]
        assert all(max(a,b0)<1<<32 for a,b0 in cols)
        L = rows([a|(b0<<32) for a,b0 in cols],64)
        F = {}
        d = D
        for f,max_e in FACTORS:
            e = 0
            while rem(d,f)==0:
                d = quotient(d,f)
                e += 1
            if not e:
                continue
            assert e <= max_e
            maxes[f] = max(maxes[f],e)
            p = powp(f,e)
            rr = rem(residue(f),mul(p,p))
            cols = [tuple(rem(a,p) for a in cramer(b,c,rr<<i)) for i in range(H+1)]
            assert all(max(a,b0)<1<<32 for a,b0 in cols)
            F[f] = (e,rows([a|(b0<<32) for a,b0 in cols],64))
        assert d == 1
        assert len(basis(L+[r for _,R in F.values() for r in R]))==H+1
        out.append((b,c,H+1,L,F))
    assert len(out)==155 and sorted(maxes.items())==FACTORS
    return out


def allowed_mask(b,c,K,unique):
    # Each parameter bit j in the f-factor multiplies the local base residue
    # by 1+f(T)*T^(2*j).  Since f(T)^2=0 locally, the columns depend affinely
    # on all parameter bits.  Gray-code traversal updates one bit at a time.
    base = [0]*len(K)
    deltas = []
    offset = 0
    def cols(R,f):
        d = deg(f)
        out = []
        for h in K:
            x,y = (rem(a,f) for a in cramer(b,c,mul(R,h)))
            out.append((x|(y<<d))<<offset)
        return out
    for f in unique:
        d = deg(f)
        base = [x^y for x,y in zip(base,cols(residue(f),f))]
        for j in range(d):
            deltas.append(cols(mul(residue(f),f)<<(2*j),f))
        offset += 2*d
    N = 1<<len(deltas)
    good = [0]*N
    good[0] = int(len(basis(base))==len(K))
    for i in range(1,N):
        j = (i&-i).bit_length()-1
        base = [x^y for x,y in zip(base,deltas[j])]
        good[i^(i>>1)] = int(len(basis(base))==len(K))
    assert good[0]
    return good


def walsh(x):
    x = x.copy()
    k = 1
    while k < len(x):
        for i in range(0,len(x),2*k):
            for j in range(i,i+k):
                a,b = x[j],x[j+k]
                x[j],x[j+k] = a+b,a-b
        k *= 2
    return x


def analyze():
    C = constraints()
    freq = Counter(f for _,_,_,_,F in C for f in F)
    fixed = {f for f,k in freq.items() if k>=2}
    fixeddeg = sum(deg(f)*e for f,e in FACTORS if f in fixed)
    assert len(fixed)==31 and fixeddeg==208
    # Shared-factor quotient classes and the infinity quotient are singletons.
    ratio = Fraction(1<<(fixeddeg+(ELL+1)//2))
    density = 1/ratio
    stats = []
    for b,c,k,L,F in C:
        K = kernel(L+[r for f,(e,R) in F.items() if f in fixed for r in R],k)
        unique = [f for f,(e,R) in F.items() if f not in fixed]
        assert all(F[f][0]==1 for f in unique)
        d = sum(map(deg,unique))
        N = 1<<d
        good = allowed_mask(b,c,K,unique)
        assert len(good)==N
        A = sum(good)
        W = walsh(good)
        V = sum(map(abs,W))
        assert W[0]==A and sum(v*v for v in W)==N*A
        stats.append((d,len(K),A,V))
        ratio *= Fraction(V,A)
        density *= Fraction(A,N)
    assert fixeddeg+(ELL+1)//2+sum(d for d,k,A,V in stats)==805
    assert sum(1<<d for d,k,A,V in stats)==157472
    assert sum(A<N for d,k,A,V in stats for N in [1<<d])==58
    assert all(2*A>=1<<d for d,k,A,V in stats)
    # L1(Fourier indicator)/density, exact rational product.
    C0 = 2*sum(deg(f)*e for f,e in FACTORS)+ELL
    assert C0==1609
    bound = 2+(C0+1)*(ratio-1)
    assert bound.numerator**2 < (1<<911)*bound.denominator**2
    assert bound.numerator**2 >= (1<<909)*bound.denominator**2
    for key,count in sorted(Counter(stats).items()):
        print(key,count)
    print('ratio',ratio)
    print('density',density)
    print('PASS 155 two-spaces, 157472 local tuples, exact Walsh bound m>=911 odd (n>=455)')
    return C,fixed,ratio,density


if __name__=='__main__':
    analyze()
