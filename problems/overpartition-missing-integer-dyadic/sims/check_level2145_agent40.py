#!/usr/bin/env python3
"""Exact rational Manin symbols + bounded int64 recurrence certificate.
Dependencies: numpy, scipy; no cached matrices, precomputed traces, databases or network.
The ordinary Deuring/modular-curve and class-number facts are proved/cited in the manuscript.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from math import gcd, prod, isqrt
import heapq
import numpy as np
import scipy.sparse as sparse
import check_level165_agent40 as base

PRIMES=(3,5,11,13)
SECTORS=tuple(product((1,-1),repeat=4))
PERIODS={1:1,3:1,5:1,11:1,13:1,15:8,33:8,39:8,55:8,65:4,
         143:40,165:16,195:4,429:80,715:20,2145:280}
START=12

class Symbols(base.Symbols):
    """Full relative homology: no plus-space/conjugation relation."""
    def __init__(self,N):
        self.N=N
        self.ps=[p for p in PRIMES if N%p==0]
        assert prod(self.ps)==N
        self.reps=[]; self.ids={}
        # CRT canonical primitive bottom rows for every projective point.
        basis=[N//p*pow(N//p,-1,p) for p in self.ps]
        for k in product(*(range(p+1) for p in self.ps)):
            c=sum((a if a<p else 1)*b for a,p,b in zip(k,self.ps,basis))%N
            d=sum(int(a<p)*b for a,p,b in zip(k,self.ps,basis))%N
            self.ids[k]=len(self.reps);self.reps.append((c,d))
            assert self.key(c,d)==k
        assert len(self.reps)==prod(p+1 for p in self.ps)
        self.rels=[]
        for c,d in self.reps:
            self.rels.extend([
                self.vec(((c,d,1),(-d,c,1))),
                self.vec(((c,d,1),(d,-c-d,1),(-c-d,c,1))),
            ])
        self.pivots={}
        for rel in self.rels:
            v=self.reduce(rel)
            if v:
                i=min(v);f=v[i]
                self.pivots[i]={j:Q(a,f) for j,a in v.items()}
        self.free=[i for i in range(len(self.reps)) if i not in self.pivots]
        self.normal={i:{i:1} for i in self.free}
        for i in sorted(self.pivots,reverse=True):
            v={}
            for j,a in self.pivots[i].items():
                if j!=i:base.axpy(v,self.normal[j],-a)
            self.normal[i]=v
        # All Manin relations reduce to zero and their Hecke images do too.
        self.images=[self.hecke(c,d) for c,d in self.reps]
        for rel in self.rels:
            assert not self.fast_reduce(rel)
            v={}
            for i,a in rel.items():base.axpy(v,self.images[i],a)
            assert not self.fast_reduce(v),(N,rel,v)
        cols=[self.fast_reduce(self.images[j]) for j in self.free]
        n=len(cols);idx={i:j for j,i in enumerate(self.free)}
        row=[];col=[];data=[]
        for j,v in enumerate(cols):
            for i,a in v.items():
                row.append(idx[i]);col.append(j);data.append(Q(a))
        # This basis is integral for the sixteen certified levels. If exact
        # diagonal rescaling is needed, preserve similarity and verify it.
        for p in (2,3,5):
            if not any(a.denominator%p==0 for a in data):continue
            def val(a):
                x,y=abs(a.numerator),a.denominator;k=0
                while x%p==0:x//=p;k+=1
                while y%p==0:y//=p;k-=1
                return k
            vs=list(map(val,data));d=[0]*n
            for _ in range(n):
                ok=True
                for i,j,v in zip(row,col,vs):
                    if d[i]>d[j]+v:d[i]=d[j]+v;ok=False
                if ok:break
            else:raise ValueError(('no diagonal scaling',N,p))
            data=[a*Q(p)**(d[j]-d[i]) for i,j,a in zip(row,col,data)]
        assert all(a.denominator==1 for a in data),(N,'nonintegral')
        # Before converting, bound every row sum in Python exact integers.
        bound=[0]*n
        for i,a in zip(row,data):bound[i]+=abs(int(a))
        assert (max(bound,default=0)+2)*63 < 2**63
        self.matrix=sparse.csr_matrix((list(map(int,data)),(row,col)),shape=(n,n),dtype=np.int64)
        c=2**len(self.ps)
        e2=prod(1+(-1 if p%4==3 else 1) for p in self.ps)
        e3=prod(1+(0 if p==3 else (1 if p%3==1 else -1)) for p in self.ps)
        self.genus=1+Q(len(self.reps),12)-Q(e2,4)-Q(e3,3)-Q(c,2)
        assert n==2*self.genus+c-1,(N,n,self.genus,c)
        self.cusps=c
    def reduce(self,v):
        v={i:Q(a) for i,a in v.items()}
        h=[i for i in v if i in self.pivots];heapq.heapify(h)
        while h:
            i=heapq.heappop(h)
            if i not in v:continue
            a=v.pop(i)
            for j,b in self.pivots[i].items():
                if j==i:continue
                if j not in v and j in self.pivots:heapq.heappush(h,j)
                base.add(v,j,-a*b)
        return v
    def fast_reduce(self,v):
        out={}
        for i,a in v.items():base.axpy(out,self.normal[i],a)
        return out


def certify(N,period):
    s=Symbols(N);H=s.matrix;c=s.cusps;n=H.shape[0]
    need=START+period+max(2*n,1)
    if n==0:
        return [0]*(START+period)
    assert 63*n < 2**63
    x=2*np.eye(n,dtype=np.int64)%64;y=H.toarray()%64
    trace=[]
    for t in range(need):
        v=(int(x.trace())-(c-1)*(pow(2,t,64)+1))%64
        assert v%2==0,(N,t,v)
        trace.append(v//2)
        x,y=y,(H@y-2*x)%64
    # Not a sampled-period heuristic. Cayley-Hamilton of the 2n by 2n
    # block companion [[H,-2I],[I,0]] gives a monic recurrence of order 2n
    # for the full trace; cusp term is constant mod64 for t>=START.
    # 2n consecutive equalities imply all subsequent equalities by induction.
    assert trace[START:START+2*n]==trace[START+period:START+period+2*n],N
    print('certified exact level',N,'relative dimension',n,'genus',s.genus,'period',period,flush=True)
    return trace[:START+period]


def marginal_bits(t,seqs):
    def tr(N,j):
        s=seqs[N];p=PERIODS[N]
        return s[j] if j<len(s) else s[START+(j-START)%p]
    m=[]
    for mask in range(16):
        ss=[p for i,p in enumerate(PRIMES) if mask>>i&1]
        N=prod(ss);k=2**len(ss)
        v=(pow(2,t,32)-2+tr(N,1)-tr(N,t)+k*int(set(ss)<={11}))%32
        assert v%k==0,(t,ss,v)
        m.append(v//k%2)
    out=0
    for i,e in enumerate(SECTORS):
        mask=sum(1<<j for j,s in enumerate(e) if s==1)
        out|=(sum(v for j,v in enumerate(m) if j&mask==mask)%2)<<i
    return out


def formula(t):
    assert t>0 and t%2
    if t==1:return 0x2000
    a=int(t%8 in (3,7));b=int(t%8 in (5,7))
    f5=(0,0,0x000f,0x00ff,0x000f)[t%5]
    f7=0xffff if t%7 in (0,4,6) else 0
    return 0x24d5 ^ (a*0x0c6a) ^ (b*0x5555) ^ f5 ^ f7


def difference(t,ps):
    out=0
    for mask in range(1<<len(ps)):
        d=prod(p for j,p in enumerate(ps) if mask>>j&1)
        out^=formula(t//d)
    return out


def direct_prime_power_parity(t,primes):
    N=1<<(t+2);seen=set();out=0
    for u in range(1,isqrt(N-1)+1,2):
        m=N-u*u;x=m;odd=[]
        for p in primes:
            if p*p>x:break
            if x%p==0:
                a=0
                while x%p==0:x//=p;a+=1
                if a%2:odd.append((p,a))
        if x>1:odd.append((x,1))
        if len(odd)!=1:continue
        D,a=odd[0]
        for j in range(1,a+1,2):
            d=D**j;v=isqrt(m//d)
            assert d*v*v==m and d not in seen;seen.add(d)
            e=tuple(1 if pow(-d%p,(p-1)//2,p)==1 else -1 for p in PRIMES)
            assert all(d%p and v%p for p in PRIMES)
            out^=1<<SECTORS.index(e)
    return out,len(seen)


def main():
    seqs={N:certify(N,p) for N,p in PERIODS.items()}
    # All sixteen trace periods divide 560, and formula period is 280.
    assert all(560%p==0 for p in PERIODS.values())
    for t in range(1,12+560,2):
        assert marginal_bits(t,seqs)==formula(t),(t,hex(marginal_bits(t,seqs)),hex(formula(t)))
    primes=[p for p in range(2,isqrt(1<<23)+1) if all(p%d for d in range(2,isqrt(p)+1))]
    count=0
    for t in range(1,22,2):
        actual,n=direct_prime_power_parity(t,primes);count+=n
        assert actual==formula(t),(t,actual,formula(t))
    # Exhaustive residue checks for the two specific infinite mixed grids.
    for a,b in product(range(2,14),range(2,14)):
        assert difference(3**a*13**b,(3,13)).bit_count()>=4
    for a in range(2,8):
        weights=[difference(3**a*5**b,(3,5)) for b in range(2,8)]
        assert all(w in (0,0xffff) for w in weights) and weights.count(0xffff)==4
    # Pure prime powers p=1 mod8, p not 1 mod280: all unit residues.
    for p in range(1,280,8):
        if gcd(p,280)>1 or p==1:continue
        assert any(difference(p**k,(p,)) for k in range(2,26)),p
    print('PASS: sixteen full rational Hecke matrices, exact Cayley-Hamilton periods, 286 odd residue checks,',count,'independent cumulative prime-power rows, and mixed/pure-power residue theorems.')

if __name__=='__main__':main()
