"""Exact wrapping-polynomial census and degree-40 cube certificate (stdlib).
Run without arguments for the e=40 certificate, or --parameters M H R for
the factor-degree census over GF(2^R) at fixed unequal Frobenius exponents.
"""
import math
import argparse
from itertools import permutations, combinations
from functools import lru_cache
from collections import Counter

POLYS = {1:0x3,2:0x7,3:0xb,4:0x13,5:0x25,6:0x43,7:0x83,8:0x11b,
         9:0x211,10:0x409,11:0x805,12:0x1053,13:0x201b,15:0x8003,17:0x20009}
SPREAD = tuple(sum(((i>>j)&1)<<(2*j) for j in range(8)).to_bytes(2,'little')
               for i in range(256))

def spread(n):
    return int.from_bytes(b''.join(SPREAD[b] for b in n.to_bytes(
        (n.bit_length()+7)//8,'little')),'little')

class Ring:
    # Polynomials over GF(2^r), represented by r binary coefficient bitplanes.
    def __init__(self,r):
        self.r=r; self.q=1<<r; self.p=POLYS[r]
        self.zero=(0,)*r; self.one=self.monomial(1,0); self.x=self.monomial(1,1)
        self.mats=[tuple(tuple(i for i in range(r) if self.fm(a,1<<i)>>j&1)
                         for j in range(r)) for a in range(self.q)]
        self.sqmat=tuple(tuple(i for i in range(r) if self.fm(1<<i,1<<i)>>j&1)
                         for j in range(r))
    def fm(self,a,b):
        z=0
        while b:
            if b&1: z^=a
            b>>=1; a<<=1
            if a>=self.q: a^=self.p
        return z
    def fp(self,a,k):
        z=1
        while k:
            if k&1: z=self.fm(z,a)
            a=self.fm(a,a); k>>=1
        return z
    def monomial(self,a,i):
        return tuple(((a>>j)&1)<<i for j in range(self.r))
    def const(self,a):
        return self.monomial(a,0)
    def array(self,cs):
        return self.add(*(self.monomial(c,i) for i,c in enumerate(cs)))
    def add(self,*ps):
        if len(ps)==2: return tuple(a^b for a,b in zip(*ps))
        out=self.zero
        for p in ps: out=self.add(out,p)
        return out
    def degree(self,p):
        return max(map(int.bit_length,p))-1
    def coeff(self,p,i):
        return sum(((x>>i)&1)<<j for j,x in enumerate(p))
    def coeffs(self,p):
        bits=0
        for v in p: bits|=v
        while bits:
            m=bits&-bits; i=m.bit_length()-1
            yield i,self.coeff(p,i); bits^=m
    def scalar(self,p,a):
        if a==0: return self.zero
        if a==1: return p
        out=[]
        for inds in self.mats[a]:
            x=0
            for i in inds: x^=p[i]
            out.append(x)
        return tuple(out)
    def shift(self,p,i):
        return tuple(x<<i for x in p)
    def sq(self,p):
        sp=tuple(spread(x) for x in p); out=[]
        for inds in self.sqmat:
            x=0
            for i in inds: x^=sp[i]
            out.append(x)
        return tuple(out)
    def frob(self,p,h):
        for _ in range(h): p=self.sq(p)
        return p
    def mul(self,p,q):
        if self.degree(p)>self.degree(q): p,q=q,p
        out=self.zero; cache={}
        for i,a in self.coeffs(p):
            if a not in cache: cache[a]=self.scalar(q,a)
            out=self.add(out,self.shift(cache[a],i))
        return out
    def pow(self,p,k):
        z=self.one
        while k:
            if k&1: z=self.mul(z,p)
            p=self.sq(p); k>>=1
        return z
    def monic(self,p):
        d=self.degree(p)
        return p if d<0 else self.scalar(p,self.fp(self.coeff(p,d),self.q-2))
    def divmod(self,p,q,needquot=True):
        d=self.degree(q); assert d>=0
        inv=self.fp(self.coeff(q,d),self.q-2); cache={}; z=self.zero
        while (j:=self.degree(p))>=d:
            a=self.fm(self.coeff(p,j),inv)
            if a not in cache: cache[a]=self.scalar(q,a)
            p=self.add(p,self.shift(cache[a],j-d))
            if needquot: z=self.add(z,self.monomial(a,j-d))
        return z,p
    def rem(self,p,q):
        return self.divmod(p,q,False)[1]
    def quot(self,p,q):
        z,r=self.divmod(p,q); assert r==self.zero; return z
    def gcd(self,p,q):
        while q!=self.zero: p,q=q,self.rem(p,q)
        return self.monic(p)
    def remove(self,p,q):
        while self.degree(g:=self.gcd(p,q))>0: p=self.quot(p,g)
        return p
    def frobmod(self,p,h,mod):
        for _ in range(h): p=self.rem(self.sq(p),mod)
        return p
    def derivative(self,p):
        d=self.degree(p); mask=int.from_bytes(b'\xaa'*((d+8)//8),'little')
        return tuple((x&mask)>>1 for x in p)
    def sqrt(self,p):
        assert self.derivative(p)==self.zero
        out=self.zero
        for i,a in self.coeffs(p):
            assert not i%2
            out=self.add(out,self.monomial(self.fp(a,self.q//2),i//2))
        return out
    def radical(self,p):
        d=self.derivative(p)
        if d==self.zero:
            return self.radical(self.sqrt(p)) if self.degree(p)>0 else self.one
        g=self.gcd(p,d); v=self.quot(p,g)
        if self.degree(g)<=0: return self.monic(v)
        u=self.radical(g)
        return self.monic(self.mul(v,self.quot(u,self.gcd(u,v))))
    def ddf(self,p):
        p=self.radical(self.monic(p)); x=self.x; v=x; d=1; out=[]
        while self.degree(p)>=2*d:
            v=self.frobmod(v,self.r,p)
            g=self.gcd(p,self.add(v,x)); n=self.degree(g)
            if n>0:
                assert n%d==0
                out.append((d,n//d)); p=self.quot(p,g)
                if self.degree(p)<=0: break
                v=self.rem(v,p)
            d+=1
        if self.degree(p)>0: out.append((self.degree(p),1))
        return out

def poly(R,m,h,c):
    b=(1<<m)-1; Rval=c^1
    A=R.pow(R.add(R.one,R.monomial(c,1)),b); z=R.fp(Rval,b)
    U=R.add(A,R.monomial(z,b)); V=R.shift(R.add(A,R.const(z)),b)
    common=R.gcd(U,V); U=R.quot(U,common); V=R.quot(V,common)
    P=R.add(R.mul(R.frob(U,h),V),R.shift(R.mul(U,R.frob(V,h)),b))
    for bad in [U,V,R.add(U,V),R.add(R.scalar(U,c),V),R.x,
                R.add(R.x,R.one),R.add(R.monomial(c,1),R.one)]:
        if R.degree(bad)>=0: P=R.remove(P,bad)
    return P

def orbits(R):
    seen=set()
    for c in range(2,R.q):
        if c in seen: continue
        orb=[]; a=c
        while a not in orb: orb.append(a); a=R.fm(a,a)
        seen.update(orb)
        yield c,len(orb)

def factor_census(m,h,r):
    assert r>1 and m!=h and (m-h)%r==0 and math.gcd(m*h,r)==1
    R=Ring(r)
    for c,sz in orbits(R):
        P=poly(R,m,h,c); dd=R.ddf(P)
        eligible=[(d,k) for d,k in dd if d>1 and
                  math.gcd(d,m*h*abs(m-h)//r)==1]
        print('m,h,r,c',m,h,r,c,'orbit',sz,'degree',R.degree(P),
              'factor degrees',dd,'eligible extra',eligible,flush=True)

def modpow(R,a,k,p):
    z=R.one
    while k:
        if k&1: z=R.rem(R.mul(z,a),p)
        a=R.rem(R.sq(a),p); k>>=1
    return z

def degree40():
    R=Ring(4); q=1<<40; m=3; h=7
    # Certify all c representatives, not just the explicit witness.
    table=[]
    for c,sz in orbits(R):
        P=poly(R,m,h,c)
        gd=R.degree(R.gcd(P,R.add(R.frobmod(R.x,40,P),R.x)))
        table.append((c,sz,R.degree(P),gd))
    assert table==[(2,4,1646,21),(6,2,1646,1),(8,4,1646,21),(9,4,1646,21)]
    total=sum(sz*gd for c,sz,deg,gd in table)
    assert total==254
    print('closure polynomial gcd census',table,'total',total,flush=True)
    p=R.array([2,9,11,8,14,3,15,6,0,12,1])
    assert R.frobmod(R.x,40,p)==R.x
    for j in (8,20):
        assert R.degree(R.gcd(p,R.add(R.frobmod(R.x,j,p),R.x)))==0
    t=R.array([2,9,14,13,8,10,7,6,13,2])
    d=R.array([5,4,11,12,3,11,13,7,5,6])
    one=R.one; zero=R.zero; A=R.add
    M=lambda a,b:R.rem(R.mul(a,b),p)
    D=lambda a,b:M(a,modpow(R,b,q-2,p))
    k=((1<<h)-1)*pow((1<<m)-1,-1,q-1)%(q-1)
    assert k==942438538111
    @lru_cache(None)
    def F(a): return modpow(R,a,k,p)
    @lru_cache(None)
    def FI(a): return modpow(R,a,pow(k,-1,q-1),p)
    def Fr(a,j): return R.frobmod(a,j,p)
    assert F(t)==R.x and F(d)==A(one,R.x)
    assert F(A(one,t))==R.array([8,2,14,9,12,7,7,5,10,2])
    assert F(A(one,d))==A(one,F(A(one,t)))
    assert Fr(t,4)!=t and d!=A(one,t)
    print('explicit irreducible degree-10 witness: PASS',flush=True)
    C=set()
    for i,j,l in permutations([zero,one,t,d],3):
        b=D(A(i,l),A(i,j))
        for _ in range(40):
            C.add(b); b=Fr(b,1)
    assert len(C)==240 and all(Fr(b,4)!=b for b in C)
    C.update(R.const(i) for i in range(2,16))
    assert len(C)==total
    for b in C:
        v=FI(A(one,F(b)))
        assert F(A(one,v))==A(one,F(A(one,b)))
    print('complete normalized closure orbit',len(C),flush=True)

    @lru_cache(None)
    def L(s,x): return A(M(Fr(x,m),s),M(Fr(s,h),x))
    @lru_cache(None)
    def inter(s,t):
        x=F(A(s,t)); return x,L(s,x)
    def addp(a,b): return A(a[0],b[0]),A(a[1],b[1])
    def adj(P,B): return A(P[1],L(B[0],P[0]))==B[1]
    def cube(slopes):
        n=len(slopes); V={0:(zero,zero)}; used=[{V[0]},set()]
        for i,u in enumerate(slopes):
            V[1<<i]=(u,zero)
            if V[1<<i] in used[1]: return None
            used[1].add(V[1<<i])
        for w in range(2,n+1):
            for inds in combinations(range(n),w):
                S=sum(1<<i for i in inds); i,j=inds[:2]
                P,Q=V[S^(1<<i)],V[S^(1<<j)]
                C0=V[S^(1<<i)^(1<<j)]
                if P[0]==Q[0]: return None
                if w%2==0:
                    X=addp(C0,inter(P[0],Q[0]))
                    ok=all(adj(X,V[S^(1<<i)]) for i in inds)
                else:
                    a=A(C0[0],FI(A(P[0],Q[0])))
                    X=(a,A(P[1],L(a,P[0])))
                    ok=all(adj(V[S^(1<<i)],X) for i in inds)
                if X in used[w%2] or not ok: return None
                V[S]=X; used[w%2].add(X)
        return V
    S0=(zero,one,t)
    extensions=[u for u in sorted(C) if u!=t and cube(S0+(u,)) is not None]
    assert len(extensions)==9
    assert not any(cube(S0+(a,b)) for a,b in combinations(extensions,2))
    def nonaffine_faces(V,n):
        count=0
        for fixed in range(n):
            dirs=[i for i in range(n) if i!=fixed]
            for b in (0,1):
                S=0 if b==0 else (1<<fixed)^(1<<dirs[0])
                a,b0,c0=[V[S^(1<<j)][0] for j in dirs]
                ratio=D(A(a,c0),A(a,b0))
                count+=Fr(ratio,4)!=ratio
        return count
    counts=Counter(nonaffine_faces(cube(S0+(u,)),4) for u in extensions)
    assert counts=={7:7,8:2}
    print('Q4 extensions',len(extensions),'Q5 extensions 0; nonaffine-face counts',dict(counts))
    G=[1|(x<<1)|(R.fp(x,9)<<5) for x in range(16)]
    def rank(xs):
        b={}
        for x in xs:
            while x:
                i=x.bit_length()-1
                if i in b: x^=b[i]
                else: b[i]=x; break
        return len(b)
    assert rank(G)==9
    ranks=[sum(rank(g)==d for g in combinations(G,d)) for d in range(3,10)]
    assert ranks==[560,1820,4368,7960,10960,10680,5760]
    print('subfield independent generator counts A_3..A_9',ranks,'PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--parameters',nargs=3,type=int,metavar=('M','H','R'))
    a=ap.parse_args()
    if a.parameters: factor_census(*a.parameters)
    else: degree40()
