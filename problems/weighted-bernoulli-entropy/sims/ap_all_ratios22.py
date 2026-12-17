#!/usr/bin/env python3
"""Exact all-ratio AP weighted Bernoulli entropy certificates. Integer only."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb, lcm, prod as iprod
import argparse, time

# Fixed-point natural logarithms. All operations are integer and outward rounded.
L=1<<40
BITS=12
BASE=1<<BITS

def mul_lo(a,b): return a*b//L
def mul_hi(a,b): return (a*b+L-1)//L

def log_unit(a,b):
    # 1<=a/b<=2, z=(a-b)/(a+b)<=1/3.
    assert b<=a<=2*b
    z0=L*(a-b)//(a+b); z1=(L*(a-b)+(a+b)-1)//(a+b)
    t0,t1=z0,z1; r0,r1=mul_lo(z0,z0),mul_hi(z1,z1)
    lo=hi=0
    for k in range(16):
        d=2*k+1
        lo+=t0//d; hi+=(t1+d-1)//d
        t0=mul_lo(t0,r0);t1=mul_hi(t1,r1)
    # tail <= 2/(33*3^33*(1-1/9)) < 1/L
    assert 18*L < 8*33*3**33
    return 2*lo,2*hi+1

LOG2=log_unit(2,1)
LOGTABLE=[log_unit(a,BASE) for a in range(BASE,2*BASE+1)]

def ilog(n):
    # bounds L*ln(n), from top BITS+1 bits
    assert n>0
    e=n.bit_length()-1
    k=(n>>(e-BITS)) if e>=BITS else n<<(BITS-e)
    a=LOGTABLE[k-BASE][0]+e*LOG2[0]
    b=LOGTABLE[k-BASE+1][1]+e*LOG2[1]
    return a,b

def logprob(n,exp):
    a,b=ilog(n)
    return a-exp*LOG2[1],b-exp*LOG2[0]

def counts(n):
    # DP on selected cardinality and index sum, independently of mask enumeration
    c=[Counter() for _ in range(n+1)];c[0][0]=1
    for i in range(n):
        for j in range(i+1,0,-1):
            for s,m in c[j-1].items(): c[j][s+i]+=m
    for j,row in enumerate(c):
        assert sum(row.values())==comb(n,j)
        assert sorted(row)==list(range(j*(j-1)//2,j*(2*n-j-1)//2+1))
    return c

@lru_cache(maxsize=200000)
def ilog_precise(n):
    e=n.bit_length()-1
    a,b=log_unit(n,1<<e)
    return a+e*LOG2[0],b+e*LOG2[1]

def generic(c):
    # K_j = ln C_j - (sum c ln c)/C_j. Use exact log bounds.
    n=len(c)-1
    kval=[]
    for j,row in enumerate(c):
        C=comb(n,j); a,b=ilog_precise(C)
        lo=sum(m*ilog_precise(m)[0] for m in row.values())
        hi=sum(m*ilog_precise(m)[1] for m in row.values())
        kval.append((C*a-hi,C*b-lo,C))
    for j in range(1,n):
        a,_,A=kval[j];_,b,B=kval[j-1];_,d,D=kval[j+1]
        if 2*a*B*D<=A*(b*D+d*B): return False,j
    return True,None

def exceptional(c):
    n=len(c)-1
    # Full interval of possible index sums in each cardinality layer.
    return sorted({Fraction(d,j-k) for j in range(1,n+1) for k in range(j)
                    for d in range(1,max(c[k])-min(c[j])+1)})

def profile(c,r):
    f=defaultdict(list)
    a,b=r.numerator,r.denominator
    for j,row in enumerate(c):
        for s,m in row.items():f[a*j+b*s].append((j,m))
    # Coefficient vectors have at most one entry per j (since b>0).
    # Reflection sends j to n-j and p to 1-p, but we retain every atom.
    return Counter(tuple(poly) for poly in f.values())

def prod(x,y):
    a,b=x;c,d=y
    return min(a*c,a*d,b*c,b*d),max(a*c,a*d,b*c,b*d)

class Cert:
    def __init__(self,n): self.n=n; self.cells={}
    def initcell(self,a,b,k):
        n=self.n;D=1<<k;den=D**n;W=[];F=[];G=[]
        for j in range(n+1):
            wl=a**j*(D-a)**(n-j);wr=b**j*(D-b)**(n-j)
            l=min(wl,wr);u=max(wl,wr)
            if a*n<j*D<b*n:
                h=den*j**j*(n-j)**(n-j); m=n**n
                u=max(u,(h+m-1)//m)
            W.append((l,u));F.append(prod((l,u),(j*D-n*b,j*D-n*a)))
            v=lambda x:j*(j-1)*D*D-2*j*(n-1)*D*x+n*(n-1)*x*x
            lo,hi=sorted((v(a),v(b)))
            if a*n<j*D<b*n: lo=min(lo,(-j*(n-j)*D*D)//n)
            G.append(prod((l,u),(lo,hi)))
        return W,F,G,{},den,k*n
    def atom(self,cell,poly):
        W,F,G,cache,den,exp=cell
        if poly in cache:return cache[poly]
        ml=sum(c*W[j][0] for j,c in poly);mu=min(den,sum(c*W[j][1] for j,c in poly))
        fl=sum(c*F[j][0] for j,c in poly);fu=sum(c*F[j][1] for j,c in poly)
        gl=sum(c*G[j][0] for j,c in poly);gu=sum(c*G[j][1] for j,c in poly)
        ll=logprob(ml,exp)[0];lu=min(0,logprob(mu,exp)[1]);
        assert ml>0 and ml<=mu and fl<=fu and gl<=gu and ll<=lu<=0
        z=0 if fl<=0<=fu else min(abs(fl),abs(fu))
        ans=min(gl*ll,gl*lu,gu*ll,gu*lu)+L*z*z//mu
        cache[poly]=ans
        return ans
    def check(self,prof):
        # endpoint theorem applies p<=1/(2n); overlap starts at dyadic <= it.
        start=(2*self.n-1).bit_length(); stack=[(1,1<<(start-1),start)]
        nodes=leaves=depth=0;worst=None
        while stack:
            a,b,k=stack.pop();nodes+=1
            key=(a,b,k)
            if key not in self.cells:self.cells[key]=self.initcell(*key)
            cell=self.cells[key]
            lo=sum(m*self.atom(cell,p) for p,m in prof.items())
            if lo>0:
                leaves+=1;depth=max(depth,k)
                scaled=Fraction(lo,L*(1<<(k*(self.n+2))))
                worst=scaled if worst is None else min(worst,scaled)
            else:
                assert k<25,('unresolved',a,b,k)
                stack.extend([(2*a,a+b,k+1),(a+b,2*b,k+1)])
        return nodes,leaves,depth,worst

def run(n,all_ratios):
    c=counts(n);ok,j=generic(c);assert ok,(n,j)
    if n==8:
        for j in range(7):
            A,B,D=(comb(8,h) for h in (j,j+1,j+2));E=lcm(A,B,D)
            m=lambda h,C:iprod(x**(E*x//C) for x in c[h].values())
            assert (A*D)**E*m(j+1,B)**2 < B**(2*E)*m(j,A)*m(j+2,D)
        print('AP8 multiplicities:',[sorted(Counter(row.values()).items()) for row in c],flush=True)
    if not all_ratios:return
    cert=Cert(n);rs=exceptional(c);nodes=leaves=depth=0;worst=None
    for r in rs:
        a,b,d,w=cert.check(profile(c,r));nodes+=a;leaves+=b;depth=max(depth,d);worst=w if worst is None else min(worst,w)
    print(f'n={n}: generic PASS, {len(rs)} exceptional ratios, {nodes} nodes, {leaves} strict cells, max dyadic depth {depth}, min scaled lower {float(worst) if worst else None:.8g}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=8);ap.add_argument('--hi',type=int,default=12);ap.add_argument('--generic-only',action='store_true');args=ap.parse_args()
    t=time.monotonic()
    for n in range(args.lo,args.hi+1):run(n,not args.generic_only)
    print('PASS',args.lo,args.hi,'seconds',round(time.monotonic()-t,2),flush=True)
