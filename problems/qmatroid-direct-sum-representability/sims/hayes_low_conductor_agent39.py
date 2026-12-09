"""Exact degree-222 conductor and Fourier certificate (Python 3, stdlib only).

Bit encodings are over F_2. The exploratory search is not a proof premise.
All 155 two-spaces and all 2191 unique-factor tuples are checked.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations

B = [2181, 2400, 2673, 657, 1888]
ELL = 9
FACTORS = [(2,10),(3,8),(7,3),(11,2),(13,2),(19,1),(25,1),(31,1),
 (37,1),(41,1),(47,1),(55,1),(59,1),(61,1),(67,1),(73,1),(87,1),
 (91,1),(103,1),(109,1),(115,1),(117,1),(143,1),(171,1),(185,1),
 (203,1),(211,1),(239,1),(247,1),(253,1),(313,1),(333,1),(379,1),(415,1),(477,1)]
SPECIAL = {2:2057,13:83,87:3}
CRT = 30661201168667128545316511549490536011977794275030153772774620677232289154774500052634853811210666463210466262484487394432814731495433

def deg(a): return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        a <<= 1; b >>= 1
    return z

def divrem(a,b):
    assert b
    q=0
    while a and deg(a)>=deg(b):
        i=deg(a)-deg(b); q ^= 1<<i; a ^= b<<i
    return q,a

def rem(a,b): return divrem(a,b)[1]

def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return a

def power(a,e):
    z=1
    for _ in range(e): z=mul(z,a)
    return z

def split(a):
    return tuple(sum(((a>>(2*i+j))&1)<<i for i in range((deg(a)+2)//2)) for j in (0,1))

def span(B):
    S=[0]
    for b in B: S += [x^b for x in S]
    return S

def basis(cols):
    P={}
    for x in cols:
        while x:
            j=deg(x)
            if j in P: x ^= P[j]
            else: P[j]=x; break
    return P

def rows(cols):
    return [sum(((c>>j)&1)<<i for i,c in enumerate(cols)) for j in range(max(map(deg,cols),default=-1)+1)]

def kernel(R,k):
    P=basis(R); out=[]
    for i in range(k):
        if i in P: continue
        x=1<<i
        for j,r in sorted(P.items()):
            if (r&x).bit_count()%2: x ^= 1<<j
        assert all((r&x).bit_count()%2==0 for r in R)
        out.append(x)
    assert len(out)==k-len(P) and len(basis(out))==len(out)
    return out

def cramer(b,c,h):
    u,v=split(b); w,z=split(c); E,O=split(h)
    return mul(z,E)^mul(w,O),mul(v,E)^mul(u,O)

def localcols(b,c,f,e,R,K):
    D=power(f,e); d=deg(D)
    return [a|(a2<<d) for h in K for a,a2 in [tuple(rem(x,D) for x in cramer(b,c,mul(R,h)))]]

def residue(f): return SPECIAL.get(f,2)

def walsh(x):
    x=x.copy(); k=1
    while k<len(x):
        for i in range(0,len(x),2*k):
            for j in range(i,i+k):
                a,b=x[j],x[j+k]; x[j],x[j+k]=a+b,a-b
        k*=2
    return x

def check():
    assert len(FACTORS)==len(set(f for f,e in FACTORS))==35
    Dall=1
    for f,e in FACTORS:
        assert e>0 and deg(f)>=1
        # Independent literal monic trial division, not a probable-prime test.
        assert all(rem(f,d)!=0 for d in range(2,1<<(deg(f)//2+1)))
        Dall=mul(Dall,power(f,e))
        assert gcd(residue(f),f)==1
        assert rem(CRT,power(f,2*e))==rem(residue(f),power(f,2*e))
    M=mul(Dall,Dall)
    assert deg(Dall)==222 and deg(M)==444 and deg(CRT)<deg(M) and gcd(CRT,M)==1
    S=sorted(span(B)); assert len(S)==len(set(S))==32
    pairs=[]; maxes=Counter()
    for b,c in combinations(S[1:],2):
        if c>=b^c: continue
        u,v=split(b); w,z=split(c); D=mul(u,z)^mul(v,w)
        assert D and rem(Dall,D)==0
        delta,H=deg(D),max(deg(b),deg(c))-3
        assert H>=0
        assert ELL>=H+2*max(deg(v),deg(z))-2*delta+1
        assert ELL>=H+2*max(deg(u),deg(w))-2*delta
        lead=[a|(a2<<32) for i in range(H+1) for a,a2 in [tuple(x>>delta for x in cramer(b,c,1<<(i+1)))]]
        K=kernel(rows(lead),H+1)
        # Independent full-CRT column rank, without factoring the rank test.
        cols=[]
        for i,lc in enumerate(lead):
            a,a2=(rem(x,D) for x in cramer(b,c,CRT<<i))
            cols.append(lc|(a<<64)|(a2<<96))
        assert len(basis(cols))==H+1
        fac={}; dd=D
        for f,max_e in FACTORS:
            e=0
            while rem(dd,f)==0:
                dd,r=divrem(dd,f); assert r==0; e+=1
            if e:
                assert e<=max_e; fac[f]=e; maxes[f]=max(maxes[f],e)
        assert dd==1
        pairs.append((b,c,K,fac))
    assert len(pairs)==155 and sorted(maxes.items())==FACTORS
    fixed={f for f,k in Counter(f for *_,fac in pairs for f in fac).items() if k>=2}
    assert len(fixed)==23 and sum(deg(f)*e for f,e in FACTORS if f in fixed)==135
    L=Fraction(1<<140); rho=1/L; stats=[]
    for b,c,K,fac in pairs:
        KR=kernel([r for f,e in fac.items() if f in fixed for r in rows(localcols(b,c,f,e,residue(f),K))],len(K))
        KK=[]
        for t in KR:
            h=0
            for i,x in enumerate(K):
                if t>>i&1: h ^= x
            KK.append(h)
        unique=[f for f in fac if f not in fixed]
        d=sum(map(deg,unique)); assert all(fac[f]==1 for f in unique)
        # Exact affine local columns in dual-number quotient coordinates.
        base=[0]*len(KK); deltas=[]; offset=0
        for f in unique:
            r=residue(f); df=deg(f)
            base=[x^(y<<offset) for x,y in zip(base,localcols(b,c,f,1,r,KK))]
            for j in range(df):
                rr=mul(r,f)<<(2*j)
                deltas.append([x<<offset for x in localcols(b,c,f,1,rr,KK)])
            offset+=2*df
        good=[0]*(1<<d); good[0]=int(len(basis(base))==len(KK)); assert good[0]
        for i in range(1,1<<d):
            j=(i&-i).bit_length()-1; base=[x^y for x,y in zip(base,deltas[j])]
            good[i^(i>>1)]=int(len(basis(base))==len(KK))
        A=sum(good); W=walsh(good); V=sum(map(abs,W))
        assert W[0]==A and sum(v*v for v in W)==(1<<d)*A
        L*=Fraction(V,A); rho*=Fraction(A,1<<d); stats.append((d,len(KK),A,V))
    assert 140+sum(d for d,*_ in stats)==227 and sum(1<<d for d,*_ in stats)==2191
    assert L==Fraction(359484225456181434084845695950342205512632960014619496050639071346688,24942527983796375)
    bound=2+454*(L-1)
    assert bound.numerator**2 < (1<<365)*bound.denominator**2
    assert bound.numerator**2 >= (1<<363)*bound.denominator**2
    print('PASS: 155 full CRT ranks; 35 factors, degree 222; 2191 tuples; exact positivity at m=365 (n=182).')
    print('Walsh statistics',sorted(Counter(stats).items()))
    return L,rho

if __name__=='__main__': check()
