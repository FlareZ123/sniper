"""Exact certificate for the unreduced divisor-gap lift (Agent1, issue #3209).
Python 3.9+ standard library only. Run without -O. No residual minimization.
"""
from bisect import bisect_left, bisect_right
from fractions import Fraction as F
from hashlib import sha256
from math import gcd, lcm, prod
from random import Random

B, K = 10000, 10000
L = 33312720618553145840562713089120360606823375590405920630576000
V = 2561950819218677910300450
U = 2561950819218674034996075
W = 2561950819116273385649992
C0 = (V-U-1)*(V-W-1)
C4 = 2601116902725336483092863879030757424000
C7 = F(127111887888388668497306284620065688588994559721600,32803595479)
C8 = F(17040802031801648916177095043574381231100562576000,1667188343)
C5 = 8177*C4
FA = [(2,7),(11,2),(139,1),(137,1),(127,1),(109,1),(103,1),(97,1),
      (83,1),(73,1),(67,1),(59,1),(47,1),(41,1),(31,1),(23,1),(17,1)]
FB = [(3,4),(5,3),(7,2),(131,1),(113,1),(107,1),(101,1),(89,1),
      (79,1),(71,1),(61,1),(53,1),(43,1),(37,1),(29,1),(19,1),(13,1)]

def primes(n):
    s = bytearray(b"\x01")*(n+1)
    s[:2] = b"\x00\x00"
    for p in range(2,int(n**0.5)+1):
        if s[p]:
            s[p*p::p] = b"\x00"*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if s[p]]

def divisors(fs):
    a=[1]
    for p,e in fs:
        a=[x*p**j for x in a for j in range(e+1)]
    return sorted(a)

def find(p,target,err,a,b,rng):
    lo=bisect_left(a,(target-err+b[-1]-1)//b[-1])
    hi=bisect_right(a,target-1)
    def test(x):
        if x%p==0: return None
        i=bisect_right(b,(target-1)//x)-1
        while i>=0 and b[i]%p==0: i-=1
        if i>=0 and target-x*b[i]<=err: return x*b[i]
        return None
    for _ in range(10000):
        x=test(a[rng.randrange(lo,hi)])
        if x is not None: return x
    for x0 in a[lo:hi]:
        x=test(x0)
        if x is not None: return x
    raise AssertionError((p,target,err))

def events(B):
    out=[]
    for p in primes(B):
        n,j=p,0
        while n<=B:
            if n>148: out.append((n,p,j)); j+=1
            n*=p
    return sorted(out)

def lift():
    assert L==lcm(*range(1,149))==prod(p**e for p,e in FA+FB)
    assert all(L%d==0 for d in (V,U,W))
    assert 0<U<V and 0<W<V and gcd(V-U,V-W)==1
    assert max(F(139*L,C4),F(149*L,C7))<=V-C0+1
    assert F(C8,213)<F(C5,426)
    qbound=F(213*L,C8)
    a,b=divisors(FA),divisors(FB)
    rng=Random(137149)
    rows=[]
    for cap,p,j in events(B):
        pj=p**j
        target=p*pj*V
        x=find(p,target,pj*V//K,a,b,rng)
        assert L%x==0 and gcd(x,p)==1 and 0<target-x<=pj*V//K
        rows.append((cap,p,j,x))
    assert len(rows)==1233
    # The normalized conductor increases by strictly less than V/K per event.
    assert V-C0-F(len(rows)*V,K)>qbound
    digest=sha256(("".join("\t".join(map(str,row))+"\n" for row in rows)).encode()).hexdigest()
    assert digest=="429fea636ccd29e4d00e3a7022c6794b7416051d4a7ebca5b421afcdeed48366"
    print("lift:",len(rows),"prime-power events; witness TSV SHA256",digest)

def tail():
    # Grouped CRT construction from Agent56; fixed selected parameters.
    m,D=7,420
    qs=[4,3,5,7]
    ps=[p for p in primes(B//m) if p>=457][::-1]
    u=len(qs)
    assert len(ps)==138 and ps[0]==1427 and ps[-1]==457
    assert u*sum(F(1,p) for p in ps)+F(len(ps),D)<=1
    P=prod(ps)
    h=[u*D+((-pow(P//p,-1,p)-u*D)%p) for p in ps]
    z,r=divmod(D*P-1-sum(hi*(P//p) for hi,p in zip(h,ps)),P)
    assert r==0 and z>=0
    h[0]+=ps[0]*z
    witness={}
    for hi,p in zip(h,ps):
        cs=[hi*pow(D//q,-1,q)%q for q in qs]
        a,r=divmod(hi-sum(c*(D//q) for c,q in zip(cs,qs)),D)
        assert r==0 and a>=0
        if a:witness[p]=a
        for c,q in zip(cs,qs):
            if c:witness[p*q]=c
    C=D*P
    assert max(witness)<=B and sum(F(n,x) for x,n in witness.items())==1-F(1,C)
    assert sum(witness.values())==1743 and len(str(C))==409
    print("tail:",sum(witness.values()),"terms, cap",max(witness),
          "; cutoff C/(2B); C =",C)

if __name__=="__main__":
    lift()
    tail()
