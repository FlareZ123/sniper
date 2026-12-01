#!/usr/bin/env python3
"""Exact certificate checker for the Q11 upper bound 920.

Python 3.10+; scipy/numpy are used ONLY to SEARCH for a separating vector.
All exclusions are verified using integer arithmetic, with explicit upper bounds
on every nonnegative variable; an inaccurate floating-point solution cannot
certify anything. Use --write FILE to save the resulting sparse integer
certificates, --read FILE to replay them without scipy or numpy.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import comb
import argparse, json

n, N = 11, 1024
TYPES = [(0, 0)] + [(r, k) for r in range(2, 12)
                   for k in range(0, r+1, 2) if r != 2 or k == 2]
# F(s): maximum possible sum of extra pair counts with total slack <= s.
ROWS = [(2*r+k-6, comb(r,2)+comb(k,2)-r) for r,k in TYPES if r]
assert all(d >= 0 and (d or f == 0) for d,f in ROWS)
F = [0]*501
for s in range(1,len(F)):
    F[s] = max([F[s-1]] + [f+F[s-d] for d,f in ROWS if 0<d<=s])

@lru_cache(None)
def profiles(D):
    """Necessary (m,a,p) profiles. Includes D=103 for its separate exclusion."""
    out = set()
    pmax = 10*(10*D-N)//18
    for a in range(pmax+1):
      for p in range(a,min(5*a,pmax)+1):
       for m in range(max(0,N-9*D-a+2*p),D+1):
        z=D-a; q=p+5*(z-m); e=11*m-(N-D)-a-2*p
        if z<0 or q<0 or (m-z)%2 or e<0 or e>10*m or e>10*z: continue
        delta=3*(9*D+m+a-2*p-N)
        assert 0<=delta<len(F)
        LZ=11*z-N+m+q
        T=LZ+F[delta]+a*(a-1)
        if 3*(m+z)**2<=640*(m+z)-256*e+128*T:
            out.add((m,a,p))
    return tuple(sorted(out))

@lru_cache(None)
def pfor(m,lo,hi):
    return tuple((D,a,p) for D in range(lo,hi+1)
                 for mm,a,p in profiles(D) if mm==m)

def neighbors(x): return [x^(1<<i) for i in range(n)]

def harper():
    seen=set(); a=0
    for k in range(n):
      for I in combinations(range(n-1),k):
        x=sum(1<<i for i in I)
        seen.add(x); seen.update(x^(1<<i) for i in range(n-1)); a+=1
        yield a,len(seen)
        if a==N//2:return

def geometries(a,g):
    if g==1:
        yield (0,),tuple(1<<i for i in range(a)),((1<<a)-1,)
        return
    assert g==2
    for s in range(2,a//2+1):
      t=a-s
      for h in range(2,12,2):
        H=set(range(h)); notH=set(range(h,11)); c2=(1<<h)-1
        for i in range(max(0,s-(11-h)),min(s,h)+1):
          I=set(range(i))|set(range(h,h+s-i))
          parts=[sorted(H&I),sorted(H-I),sorted(notH&I),sorted(notH-I)]
          for counts in product(*[range(len(p)+1) for p in parts]):
            if sum(counts)!=t:continue
            J={j for p,k in zip(parts,counts) for j in p[:k]}
            L1=tuple(1<<i for i in sorted(I))
            L2=tuple(c2^(1<<j) for j in sorted(J))
            if any((x^c2).bit_count()==1 for x in L1) or any(x.bit_count()==1 for x in L2):continue
            if len(set(L1+L2))!=a:continue
            yield (0,c2),L1+L2,((1<<s)-1,((1<<t)-1)<<s)

def signature(C,L):
    excluded={x for c in C for x in neighbors(c)}
    groups=Counter()
    for y in range(1<<n):
      if y.bit_count()%2:continue
      neigh=neighbors(y)
      mask=sum(1<<i for i,x in enumerate(L) if x in neigh)
      kmax=n-sum(x in excluded for x in neigh)
      groups[mask,kmax]+=1
    return tuple(sorted((mask,kmax,count) for (mask,kmax),count in groups.items()))

def distinct(d,a,g):
    seen=set()
    for C,L,B in geometries(a,g):
        sig=signature(C,L); w=sum(v for mask,k,v in sig if mask)
        if 24*d<2048+11*(w-a)-2*a:continue
        key=(sig,B)
        if key in seen:continue
        seen.add(key)
        yield key

class System:
    def __init__(self): self.ub=[]; self.rows=[]; self.rhs=[]
    def var(self,ub):
        i=len(self.ub); self.ub.append(int(ub));return {i:1}
    @staticmethod
    def add(*terms):
        out=defaultdict(int)
        for t in terms:
            for i,v in t.items():out[i]+=v
        return {i:v for i,v in out.items() if v}
    @staticmethod
    def mul(c,t):return {i:c*v for i,v in t.items() if c*v}
    def eq(self,t,b=0):
        self.rows.append({i:int(v) for i,v in t.items() if v});self.rhs.append(int(b))
    def le(self,t,b=0):
        U=max(0,int(b)+sum(-v*self.ub[i] for i,v in t.items() if v<0))
        self.eq(self.add(t,self.var(U)),b)
    def verify(self,y):
        assert len(y)==len(self.rows) and all(type(v) is int for v in y)
        z=[0]*len(self.ub)
        for yi,row in zip(y,self.rows):
            if yi:
                for j,v in row.items():z[j]+=yi*v
        gap=sum(yi*b for yi,b in zip(y,self.rhs))-sum(U*max(0,v) for U,v in zip(self.ub,z))
        assert gap>0,('invalid separating vector',gap)
        return gap
    def search(self):
        import numpy as np
        from scipy.sparse import coo_matrix,hstack,eye
        from scipy.optimize import linprog
        I=[];J=[];V=[]
        for i,row in enumerate(self.rows):
            for j,v in row.items():I.append(i);J.append(j);V.append(v)
        nr,nc=len(self.rows),len(self.ub)
        mat=coo_matrix((np.array(V,dtype=np.int64),(I,J)),shape=(nr,nc)).tocsr()
        ext=hstack([mat,eye(nr),-eye(nr)],format='csr')
        res=linprog(np.r_[np.zeros(nc),np.ones(2*nr)],A_eq=ext,b_eq=self.rhs,bounds=(0,None),method='highs')
        assert res.success
        if res.fun<=1e-8:return None
        for scale in (10**7,10**8,10**9,10**10):
            y=[round(float(v)*scale) for v in res.eqlin.marginals]
            try:self.verify(y);return y
            except AssertionError:pass
        raise AssertionError('no exact separating vector recovered')


def add_side(S,H,m,lo,hi,full):
    add,mul=S.add,S.mul
    P=pfor(m,lo,hi)
    if not P:return False
    W=[S.var(1) for _ in P]
    expr=lambda f:add(*(mul(f(D,a,p),v) for (D,a,p),v in zip(P,W)))
    S.eq(add(*W),1)
    S.eq(add(*(H[k] for k in range(12) if k!=1),mul(-1,expr(lambda D,a,p:D))))
    S.eq(add(*(H[k] for k in range(3,12,2)),mul(-1,expr(lambda D,a,p:a))))
    S.eq(add(*(mul((k-1)//2,H[k]) for k in range(3,12,2)),mul(-1,expr(lambda D,a,p:p))))
    if not full:return True
    G=[S.var(N) for _ in range(12)]
    R={rk:S.var(N) for rk in TYPES}; Q={rk:S.var(N) for rk in TYPES}
    z=add(*(H[k] for k in range(0,12,2)))
    aa=add(*(H[k] for k in range(3,12,2)))
    pp=add(*(mul((k-1)//2,H[k]) for k in range(3,12,2)))
    b=add(*(G[k] for k in range(3,12,2)))
    q=add(*(mul((k-1)//2,G[k]) for k in range(3,12,2)))
    e=add(*(mul(k,H[k]) for k in range(0,12,2)))
    S.eq(add(*G),N)
    S.eq(add(*(G[k] for k in range(0,12,2))),m)
    S.eq(add(*(mul(k,G[k]) for k in range(12)),mul(-11,z)))
    S.eq(add(*(mul(k,G[k]) for k in range(0,12,2)),mul(-1,e)))
    for k in range(0,12,2):
        S.eq(add(*(v for (r,kk),v in R.items() if kk==k),mul(-1,H[k])))
        S.eq(add(*(v for (r,kk),v in Q.items() if kk==k),mul(-1,G[k])))
    S.eq(add(*(mul(r,v) for (r,k),v in R.items()),*(mul(-h,G[h]) for h in range(2,12))))
    S.eq(add(*(mul(r,v) for (r,k),v in Q.items()),*(mul(-h,H[h]) for h in range(2,12))))
    S.le(add(R[0,0],mul(-5,aa),pp))
    S.le(add(Q[0,0],mul(-5,b),q))
    for rows,opp in [(R,G),(Q,H)]:
        for j in range(3,12,2):
            S.le(add(*(mul(k,opp[k]) for k in range(j,12,2)),*(mul(-(r-k),v) for (r,k),v in rows.items() if r>=j)))
        for j in range(2,12,2):
            S.le(add(*(mul(k,opp[k]) for k in range(j,12,2)),*(mul(-k,v) for (r,k),v in rows.items() if r>=j)))
    return True


def build(d,a,m,sig,blocks,full=False):
    S=System();groups=list(sig);M=d+a;b=N-M;X={}
    for idx,(mask,kmax,count) in enumerate(groups):
        for k in range(kmax+1):X[idx,k]=S.var(count)
        S.eq(S.add(*(X[idx,k] for k in range(kmax+1))),count)
    S.eq(S.add(*(S.mul(k,v) for (idx,k),v in X.items())),11*m)
    S.le(S.mul(-1,S.add(*(v for (idx,k),v in X.items() if groups[idx][0]==0 and k==1))),-b)
    for T in range(1<<a):
        H=[S.add(*(v for (idx,k),v in X.items() if k+(groups[idx][0]&T).bit_count()==h)) for h in range(12)]
        if not add_side(S,H,m+T.bit_count(),104,M-sum((T&B).bit_count()==1 for B in blocks),full):return None
    return S


def check_fourier_polynomial():
    # Six times the polynomial used in the proof, with coefficients on K_0..K_11.
    coeff=[6,4,2,1,0,0,0,1,2,4,6,9]
    def K(j,i):return sum((-1)**l*comb(i,l)*comb(n-i,j-l) for l in range(max(0,j-n+i),min(i,j)+1))
    assert [sum(c*K(j,i) for j,c in enumerate(coeff)) for i in range(12)]==[1280,-256,256,0,0,0,0,0,0,0,0,-256]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--read');ap.add_argument('--write');args=ap.parse_args()
    read=json.load(open(args.read)) if args.read else None
    written={};counts=Counter();min_gap=None
    check_fourier_polynomial()
    assert profiles(103)==((97,0,0),)
    # For this profile delta=0, e=146: 73 square-type dual centers must pair.
    assert (11*97-(N-103))//2==73
    triples=[(d,a,g) for d in range(104) for a,w in harper() if a>=2 and 24*d>=2048+11*(w-a)-2*a for g in range(1,a//2+1) if d+a-g>=104]
    assert triples==[(101,4,1),(102,3,1),(102,4,1),(102,4,2),(102,5,1),(102,5,2),(103,2,1),(103,3,1),(103,4,1),(103,4,2),(103,5,1),(103,5,2)]
    for d,a,g in triples:
        C=Counter();ng=0
        for i,(sig,blocks) in enumerate(distinct(d,a,g)):
            ng+=1
            for m in range((N-d-a+10)//11,d+1):
                # the only basic relaxation not excluded is this case; use full row capacities.
                full=(d,a,g,m)==(103,3,1,92)
                S=build(d,a,m,sig,blocks,full)
                if S is None:C['empty']+=1;continue
                key=f'{d},{a},{g},{i},{m}'
                if read is None:y=S.search();assert y is not None,('unexcluded',key)
                else:
                    y=[0]*len(S.rows)
                    for j,v in read[key]:y[j]=v
                gap=S.verify(y);min_gap=gap if min_gap is None else min(min_gap,gap)
                written[key]=[(j,v) for j,v in enumerate(y) if v]
                C['full' if full else 'basic']+=1
        counts.update(C);print((d,a,g),'geometries',ng,dict(C),flush=True)
    if read is not None:assert set(read)==set(written)
    if args.write:
        with open(args.write,'w') as f:json.dump(written,f,separators=(',',':'),sort_keys=True)
    print('PASS',dict(counts),'minimum integer certificate gap',min_gap)
if __name__=='__main__':main()
