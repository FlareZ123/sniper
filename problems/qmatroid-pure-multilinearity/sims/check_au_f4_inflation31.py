#!/usr/bin/env python3
"""Deterministic certificates for the F4-symmetric binary AU inflation.
No random search or third-party dependency. Low-first bit polynomial encoding.
"""
import argparse

# r, irreducible modulus, omega, u, a, c
WITNESSES = [
 (10,1033,237,680,380,907),
 (12,4105,72,3842,3791,1571),
 (14,16417,5107,9916,8800,536),
 (16,65579,1843,23682,45784,21089),
 (18,262153,37385,124422,183089,906),
 (20,1048585,810475,191614,248777,536170),
]
# width, inverse subspace dimension, modulus, basis (target product 1)
INVERSE = [
 (13,9,8219,[4244,2193,1169,645,277,84,48,12,3]),
 (15,10,32771,[16396,8230,4142,2063,1057,520,295,164,104,20]),
 (17,11,131081,[65695,32779,16389,8208,4122,2185,1048,533,404,82,53]),
 (19,12,524327,[262346,131076,65681,32899,16532,8335,4188,2065,1168,537,466,57]),
 (21,13,2097157,[1049823,525527,262165,131159,65604,32916,17492,9358,4100,3086,640,478,44]),
 (23,14,8388641,[4196461,2099398,1050781,524324,264368,133239,67832,34931,18446,8425,6285,1219,748,446]),
 (25,15,33554441,[16778018,8388664,4195188,2097844,1048596,525132,262576,131378,65606,33372,16862,8399,4538,2178,2022]),
]

def bitrem(a,b):
    assert b
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def bitgcd(a,b):
    while b: a,b=b,bitrem(a,b)
    return a

class Field:
    def __init__(self,r,p):
        self.r,self.p,self.Q=r,p,1<<r
        assert p.bit_length()==r+1 and p&1
        x=2
        for i in range(1,r+1):
            x=self.mul(x,x)
            if i<=r//2: assert bitgcd(x^2,p)==1
        assert x==2
    def mul(self,a,b):
        t=0
        while b:
            if b&1: t^=a
            b>>=1; a<<=1
            if a&self.Q: a^=self.p
        return t
    def inv(self,x):
        assert x
        a,b=x,self.p; v,w=1,0
        while a!=1:
            if a.bit_length()<b.bit_length(): a,b,v,w=b,a,w,v
            k=a.bit_length()-b.bit_length(); a^=b<<k; v^=w<<k
        return bitrem(v,self.p)
    def trace(self,x):
        t=0
        for _ in range(self.r): t^=x; x=self.mul(x,x)
        assert t in (0,1)
        return t
    def div(self,x,y): return self.mul(x,self.inv(y))
    def peval(self,p,x):
        y=0
        for c in reversed(p): y=self.mul(y,x)^c
        return y
    @staticmethod
    def trim(p):
        while p and not p[-1]: p.pop()
        return p
    def padd(self,p,q):
        out=list(p)+[0]*max(0,len(q)-len(p))
        for i,c in enumerate(q): out[i]^=c
        return self.trim(out)
    def pmul(self,p,q):
        if not p or not q: return []
        out=[0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q): out[i+j]^=self.mul(a,b)
        return self.trim(out)
    def prem(self,p,q):
        p=self.trim(list(p)); assert q and q[-1]
        qi=self.inv(q[-1])
        while len(p)>=len(q):
            d=len(p)-len(q); a=self.mul(p[-1],qi)
            for i,b in enumerate(q): p[d+i]^=self.mul(a,b)
            self.trim(p)
        return p
    def pgcd(self,p,q):
        while q: p,q=q,self.prem(p,q)
        return p
    def rootfree(self,p):
        x=[0,1]
        for _ in range(self.r): x=self.prem(self.pmul(x,x),p)
        return len(self.pgcd(p,self.padd(x,[0,1])))==1

def quintic(F,u,a,c,h,k):
    # independently assemble polynomial from displayed formula, not coefficient shortcuts
    B=[a^h,u]; K=F.mul(k,k)
    return F.padd(F.pmul([0,0,0,1], F.padd(F.pmul(B,B),F.pmul([k],B))), F.pmul([K],[k,c,1]))

def sextic(F,u,D,c):
    B=[F.mul(u,c),D,u]
    return F.padd(F.pmul(F.pmul(B,B),B),F.padd(F.pmul([1,1],[c,0,1]),[D]))

def literal_slopes(F,w,u,a,c):
    H=(0,1,w,w^1); used=set()
    for t in H:
        t2=F.mul(t,t); A=F.mul(a,t2); C=F.mul(c,t2)
        for x in range(F.Q):
            if not (x or t): continue
            x2=F.mul(x,x); B=x2^C
            norm=x2^F.mul(t,x)^F.mul(u,t2)
            assert norm; ni=F.inv(norm)
            for h in H:
                R=A^h
                low=F.mul(ni,F.mul(R,x^t)^F.mul(u,F.mul(B,t)))
                high=F.mul(ni,F.mul(R,t)^F.mul(B,x))
                pair=low|(high<<F.r)
                assert pair not in used, (F.r,t,x,h,pair)
                used.add(pair)
    assert len(used)==16*F.Q-4
    return len(used)

def check_inflate(row,direct_max):
    r,p,w,u,a,c=row; F=Field(r,p); H=(0,1,w,w^1)
    assert r%2==0 and len(set(H))==4 and F.mul(w,w)==w^1
    assert a not in H and F.trace(u)==1
    for h in H:
        v=F.div(u,a^h)
        assert F.trace(v)==0 and F.trace(F.mul(c,F.mul(v,v)))==1
    # all twelve cross polynomials and all four sextics (including duplicates)
    ps=[quintic(F,u,a,c,h,k) for h in H for k in H if k]
    rs=[sextic(F,u,a^h,c) for h in H]
    assert len({tuple(p) for p in ps})==6 and len({tuple(p) for p in rs})==4
    for p0 in ps+rs: assert F.rootfree(p0)
    if r<=direct_max:
        for p0 in ps+rs:
            assert all(F.peval(p0,x)!=0 for x in range(F.Q))
        count=literal_slopes(F,w,u,a,c)
    else: count='not enumerated'
    print('inflation PASS',r,'12 quintic + 4 sextic root tests; direct slopes',count,flush=True)

def check_inverse(row):
    m,d,p,basis=row; F=Field(m,p); U={0}
    for b in basis:
        assert b not in U and 0<b<F.Q
        U |= {b^x for x in U}
    assert len(U)==1<<d
    pairs=[(x,F.inv(x)) for x in U if x and x<F.inv(x) and F.inv(x) in U]
    assert len(pairs)==1
    assert F.mul(*pairs[0])==1
    print('inverse PASS',m,d,pairs[0],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--direct-max',type=int,default=14); args=ap.parse_args()
    for row in WITNESSES: check_inflate(row,args.direct_max)
    for row in INVERSE: check_inverse(row)
