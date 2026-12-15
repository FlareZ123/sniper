"""Mass-p Fourier count-grid affine certificates (Agent21).
Run --help. Exact rational duals with explicit exceptional primes; finite-field
replay. A failed tree is NOT an exclusion. Standard library only.
"""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations, permutations
from math import comb, gcd, lcm, prod
import time

TYPES = tuple(range(4,16))
SHAPES = ((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
def parity(x): return x.bit_count()%2

@lru_cache(None)
def symmetries(E):
    out=set()
    for a,b in permutations(range(1,4),2):
        for c,d in permutations(TYPES,2):
            if c//4==d//4: continue
            images=(a,b,c,d)
            def f(g):
                r=0
                for i,u in enumerate(images):
                    if (g>>i)&1:r^=u
                return r
            assert len({f(g) for g in range(16)})==16
            assert {f(g) for g in TYPES}==set(TYPES)
            if {f(g) for g in E}==set(E):
                out.add(tuple(E.index(f(g)) for g in E))
    return sorted(out)

def transform(P,p):
    mm,g,e,s=P;nn=[0]*4
    for i,j in enumerate(p):nn[j]=mm[i]
    return tuple(nn),p[g],p[e],s

def patterns(E,p=0):
    """-1 marks majority; g split type, e possible exception, s max splits."""
    G=symmetries(E);seen=set()
    if not p:
        for k in range(1,5):
            for B in combinations(range(4),k):
                ids=[i for i in range(4) if i not in B]
                for xs in product(range(6),repeat=len(ids)):
                    if sum(xs)>5:continue
                    mm=tuple(-1 if i in B else xs[ids.index(i)] for i in range(4))
                    for g in B:
                        for e in range(4):
                            if mm[e]==0:continue
                            P=(mm,g,e,2)
                            seen.add(min(transform(P,h) for h in G))
    else:
        assert p in (7,11)
        for m0 in product(range(p+1),repeat=3):
            r=p-sum(m0)
            if r<0:continue
            m=m0+(r,)
            for k in range(1,5):
                for B in combinations(range(4),k):
                    maj=sum(m[i] for i in B)
                    if 4*maj<p:continue
                    mm=tuple(-1 if i in B else m[i] for i in range(4))
                    for e in range(4):
                        if not m[e]:continue
                        gs=[i for i in B if m[i] and (i!=e or m[i]>=2)]
                        if not gs:continue
                        s=max(min(2,m[i],maj-1) for i in gs)
                        assert s>=1
                        choices=[(mm,g,e,s) for g in gs if min(2,m[g],maj-1)==s]
                        seen.add(min(transform(P,h) for P in choices for h in G))
    return sorted(seen,key=lambda P:(sum(max(0,x) for x in P[0]),P))

@lru_cache(None)
def profiles(E):
    U=tuple(g for g in TYPES if g not in E)
    out=[]
    for Q in combinations(U,2):
        G=tuple(sum((1-2*(g in Q))*parity(g&w) for g in U) for w in range(16))
        if min(G)>=0:out.append((Q,G))
    assert out
    return out

def choose(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def K(n,j,k):return sum((-1)**h*choose(k,h)*choose(n-k,j-h) for h in range(j+1))
@lru_cache(None)
def colopts(E,types,sizes):
    opts=[];seen=set()
    for Q,G in profiles(E):
        degs=[]
        for j in product(*(range(n+1) for n in sizes)):
            if sum(j)%2:continue
            if any(G[w]+sum(n-v if parity(w&t) else v for n,v,t in zip(sizes,j,types))<=2 for w in range(16)):
                degs.append(j)
        key=tuple(degs)
        if key in seen:continue
        seen.add(key);opts.append((len(degs),Q,key))
    return sorted(opts)

@lru_cache(maxsize=200000)
def rowvec(sizes,degs,x):return tuple(prod(K(n,j,k) for n,j,k in zip(sizes,j,x)) for j in degs)

def prime_factors(n):
    n=abs(int(n));out=set();d=2
    while d*d<=n:
        if n%d==0:
            out.add(d)
            while n%d==0:n//=d
        d+=1
    if n>1:out.add(n)
    return out

def dual(mat,order,p=0):
    """Find and check a row-combination killing all columns, not origin RHS."""
    d=len(mat[0]);piv={}
    for i in order:
        row=list(mat[i])+[int(i==0)]
        row=[x%p for x in row] if p else list(map(F,row))
        v={i:1 if p else F(1)}
        for j in range(d):
            a=row[j]
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p) if p else 1/a
                piv[j]=([x*inv%p if p else x*inv for x in row],
                        {k:x*inv%p if p else x*inv for k,x in v.items() if x})
                break
            b,u=piv[j];row=[(x-a*y)%p if p else x-a*y for x,y in zip(row,b)]
            for k,x in u.items():
                z=v.get(k,0)-a*x;z=z%p if p else z
                if z:v[k]=z
                elif k in v:del v[k]
        else:
            if row[-1]:
                assert v.get(0,0)
                assert all((sum(v.get(i,0)*mat[i][j] for i in v)%p if p else sum(v.get(i,0)*mat[i][j] for i in v))==0 for j in range(d))
                return v
    return None

class Field:
    def __init__(self,p,forbid):self.p=p;self.nums=set();self.forbid=forbid
    def num(self,x):return x%self.p if self.p else F(x)
    def bad(self,x):
        if not self.p:
            x=F(x)
            if x.numerator:self.nums.add(abs(x.numerator))
            self.nums.add(x.denominator)
    def den(self,x):
        if not self.p:self.nums.add(F(x).denominator)
    def div(self,x,y):
        assert y
        if self.p:return x*pow(int(y),-1,self.p)%self.p
        self.bad(y);v=F(x)/F(y);self.den(v);return v
    def norm(self,x):
        v=self.num(x)
        if not self.p:self.den(v)
        return v
    def scratch(self):return Field(self.p,self.forbid)
    def primes(self):return set().union(*(prime_factors(n) for n in self.nums))

def allowed(T,f):
    return all(any(v[1:]) or v[0] not in forb for v,forb in zip(T,f.forbid))

def combine(v,T,f):
    return tuple(f.norm((v[0] if j==0 else 0)+sum(x*t[j] for x,t in zip(v[1:],T))) for j in range(len(T[0])))

def restrict(T,L,f):
    i=next((i for i in range(1,len(L)) if L[i]),None)
    if i is None:
        if L[0]:f.bad(L[0]);return None
        return T
    k=tuple(f.div(-L[j],L[i]) for j in range(len(L)) if j!=i)
    U=tuple(tuple(f.norm(t[j]+t[i]*v) for j,v in zip((j for j in range(len(L)) if j!=i),k)) for t in T)
    assert len(U[0])==len(T[0])-1
    return U

def hyperplanes(T,f,forms,C):
    """All restrictions where at least one doubled sum hits 2,...,2(C-1).
    Return None if one equality holds identically (no new constraint).
    """
    out=set()
    for v in forms:
        L=combine(v,T,f)
        for h in range(1,C):
            V=restrict(T,(f.norm(L[0]-2*h),*L[1:]),f)
            if V==T:return None
            if V is not None and allowed(V,f):out.add(V)
    return out

class Pattern:
    def __init__(self,E,P):
        mm,g,e,smax=P
        self.E=E;self.P=P;self.g=E[g];self.e=E[e];self.smax=smax
        self.B=tuple(E[i] for i,m in enumerate(mm) if m<0)
        self.minor=tuple(E[i] for i,m in enumerate(mm) if m>=0)
        self.mm=tuple(m for m in mm if m>=0);self.c=sum(self.mm)
        self.cache={};self.options=None
        # First use degree-2 constraints on every triple of minority pairs.
        self.triples=[];n=len(self.mm)
        for k in product(*(range(m+1) for m in self.mm)):
            if sum(k)!=3:continue
            self.triples.append(tuple((0,*[2*a for a in b],0) for b in product(*(range(a+1) for a in k)) if any(b)))
    def build(self):
        if self.options is not None:return
        self.options=[];E=self.E;B=self.B;g=self.g;e=self.e;n=len(self.mm)
        for s in range(1,self.smax+1):
            types=[0]*n;sizes=list(self.mm)
            vals=[(0,*[2*int(i==j) for j in range(n)],0) for i in range(n)]
            for h in E:
                if h==e:
                    types.append(h);sizes.append(1);vals.append((0,*[0]*n,1))
                    if h==g:types.append(h);sizes.append(2*s);vals.append((1,*[0]*n,0))
                else:
                    types.append(h);sizes.append(1+2*s*(h==g))
                    vals.append((1,*[0]*n,0) if h in B else (0,*[int(h==a) for a in self.minor],0))
            types,sizes=tuple(types),tuple(sizes);C=self.c+s
            assert sum(sizes)==self.c+4+2*s
            xs=tuple(x for x in product(*(range(m+1) for m in sizes)) if x<=tuple(m-k for m,k in zip(sizes,x)))
            assert not any(xs[0])
            forms=tuple(tuple(sum(k*v[j] for k,v in zip(x,vals)) for j in range(n+2)) for x in xs)
            for d,Q,degs in colopts(E,types,sizes):
                mat=tuple(rowvec(sizes,degs,x) for x in xs)
                self.options.append((s,Q,C,forms,mat,xs))
        self.options.sort(key=lambda o:(len(o[4][0]),o[0],o[1]))
    def order(self,T,f,C,forms):
        key=(T,C,id(forms),f.p)
        if key in self.cache:return self.cache[key]
        rows=[]
        for i,v in enumerate(forms):
            U=hyperplanes(T,f.scratch(),(v,),C)
            if U is not None:rows.append((len(U),i))
        out=[i for _,i in sorted(rows)]
        assert 0 in out
        self.cache[key]=out
        return out
    def visit(self,T,f,seen,stats,failures):
        if not allowed(T,f):return True
        if T in seen:return seen[T]
        stats[len(T[0])-1]+=1
        # Necessary hyperplane union from degree-2 delta on any triple.
        # Pair pool is p-c, without splitting.
        best=None
        for forms in self.triples:
            scratch=f.scratch();U=hyperplanes(T,scratch,forms,self.c)
            if U is not None and (best is None or len(U)<len(best[0])):
                best=(U,scratch.nums)
                if not U:break
        if best is not None:
            U,nums=best;f.nums|=nums;stats['triple']+=1
        else:
            self.build();chosen=None;minb=10**9
            for s,Q,C,forms,mat,xs in self.options:
                order=self.order(T,f,C,forms);order=[0]+[i for i in order if i!=0]
                if f.p:v=dual(mat,order,f.p)
                else:
                    v0=dual(mat,order,65537)
                    v=dual(mat,[i for i in order if i in v0],0) if v0 else None
                    if not v and v0:v=dual(mat,order,0)
                if not v:continue
                scratch=f.scratch();U=hyperplanes(T,scratch,tuple(forms[i] for i in v),C)
                assert U is not None
                if len(U)<minb:
                    chosen=(mat,v,U,scratch.nums);minb=len(U)
                    if not minb:break
                if len(T[0])==1 or (chosen and (minb<=3 or s==2)):break
            if chosen is None:
                failures.append(T);seen[T]=False;return False
            mat,v,U,nums=chosen;f.nums|=nums
            if not f.p:
                den=lcm(*(x.denominator for x in v.values()))
                w={i:int(x*den) for i,x in v.items()};d=gcd(*w.values());w={i:x//d for i,x in w.items()}
                assert w[0] and all(sum(x*mat[i][j] for i,x in w.items())==0 for j in range(len(mat[0])))
                f.bad(w[0])
            stats['dual']+=1
        stats['branches']+=len(U);seen[T]=True
        for V in sorted(U):
            assert len(V[0])<len(T[0])
            if not self.visit(V,f,seen,stats,failures):seen[T]=False
        return seen[T]
    def run(self,p=0):
        self.cache.clear();n=len(self.minor)
        # Choose a nonzero exceptional pair if necessary; all pair values nonzero.
        f=Field(p,((0,1),)*n+((),))
        T=tuple(tuple(f.num(x) for x in [0]+[int(i==j) for j in range(n)]) for i in range(n))
        rho=tuple(f.num(x) for x in [2*self.c-len(self.B)+int(self.e in self.B)]+[-2*m-int(h!=self.e) for h,m in zip(self.minor,self.mm)])
        T=T+(rho,)
        stats=Counter();fail=[];ok=self.visit(T,f,{},stats,fail)
        return ok,stats,(f.primes() if not p else set()),fail

def execute(E,P,p):
    a=Pattern(E,P);t=time.monotonic();ok,stats,exc,fail=a.run(p)
    bad=[]
    if not ok:bad.append((p,fail))
    # Even on rational failures, no all-prime inference is made.
    if not p and ok:
        for q in sorted(exc):
            if q<13:continue
            yes,st,_,fs=a.run(q)
            if not yes:bad.append((q,fs))
            stats['modular_nodes']+=sum(v for k,v in st.items() if isinstance(k,int))
            stats['exceptional_fields']+=1
    print('case',E,P,'field',p or 'Q','PASS' if not bad else 'FAIL','stats',dict(stats),'exceptions',sorted(exc),'failures',bad,'secs',round(time.monotonic()-t,3),flush=True)
    return not bad

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int,choices=range(4),required=True)
    ap.add_argument('--prime',type=int,choices=(0,7,11),default=0)
    ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--case',type=int);ap.add_argument('--list',action='store_true')
    args=ap.parse_args();E=SHAPES[args.shape];cases=patterns(E,args.prime)
    assert args.shards>0 and 0<=args.shard<args.shards
    assert len(cases)=={0:(341,245,940,490),7:(346,248,950,496),11:(827,600,2324,1200)}[args.prime][args.shape]
    if args.list:
        for i,P in enumerate(cases):print(i,P)
        return
    ids=[args.case] if args.case is not None else list(range(args.shard,len(cases),args.shards))
    assert ids and all(0<=i<len(cases) for i in ids)
    failed=[]
    for i in ids:
        print('index',i,'of',len(cases),flush=True)
        if not execute(E,cases[i],args.prime):failed.append(i)
    print('SUMMARY',E,args.prime,'shard',args.shard,'/',args.shards,'cases',len(ids),'failures',failed,flush=True)
    if failed:raise SystemExit(1)

if __name__=='__main__':main()
