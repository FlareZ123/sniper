"""Exact replay of truncated-shuffle cross-profile reconstruction, no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import permutations, product, combinations_with_replacement
from math import factorial, prod
import random

@lru_cache(None)
def shwords(u, v):
    if not u: return Counter({v: 1})
    if not v: return Counter({u: 1})
    z = Counter()
    for w,c in shwords(u[1:],v).items(): z[(u[0],)+w] += c
    for w,c in shwords(u,v[1:]).items(): z[(v[0],)+w] += c
    return z

def clean(x): return {k:v for k,v in x.items() if v}
def add(x,y,c=1):
    z=Counter(x)
    for k,v in y.items(): z[k] += c*v
    return clean(z)
def mul(x,y,D):
    z=Counter()
    for u,a in x.items():
        for v,b in y.items():
            if len(u)+len(v)<=D:
                for w,c in shwords(u,v).items(): z[w]+=a*b*c
    return clean(z)
def inv(x,D):
    assert x.get((),0)==1
    p={k:-v for k,v in x.items() if k}; z={():1}; h=z
    for _ in range(D): h=mul(h,p,D); z=add(z,h)
    return z

def fall(m,k): return prod(m-i for i in range(k))
def rise(m,k): return prod(m+i for i in range(k))
def fd(vals):
    out=[]
    while vals:
        out.append(vals[0]); vals=[b-a for a,b in zip(vals,vals[1:])]
    return out

def multivariate(deck, funcs):
    """Sum polynomial in multiplicities against a weighted binomial deck."""
    keys=sorted(funcs)
    ans=0
    for ks in product(*(range(len(funcs[p])) for p in keys)):
        word=tuple(p for p,k in zip(keys,ks) for _ in range(k))
        ans+=deck.get(word,0)*prod(funcs[p][k] for p,k in zip(keys,ks))
    return ans

def inside_inverse(deck,v,u):
    h,k=Counter(v),Counter(u)
    funcs={p:fd([fall(m,h[p])*(-1)**k[p]*rise(m,k[p])
                for m in range(h[p]+k[p]+1)]) for p in h.keys()|k.keys()}
    return multivariate(deck,funcs)

def decode_diagonal(z,s,a,alphabet):
    """Recover ordinary binomial deck from sum of inverse squares."""
    deck={}
    for j in range(a):
        for u in combinations_with_replacement(alphabet,j):
            k=Counter(u)
            funcs={p:fd([(-1)**h*rise(2*m,h) for m in range(h+1)])
                   for p,h in k.items()}
            assert all(f[-1] for f in funcs.values())
            deck[u]=Fraction(z.get(u,0)-multivariate(deck,funcs),
                             prod(f[-1] for f in funcs.values()))
            assert deck[u]>=0 and deck[u].denominator==1
    out=Counter()
    for u,c in deck.items():
        if len(u)==a-1 and c:
            p=s-sum(u); assert p in alphabet
            out[tuple(sorted(u+(p,)))]+=Fraction(c,a)
    assert all(v.denominator==1 for v in out.values())
    return clean(out)

class Tree:
    def __init__(self, branches, free):
        self.p=[]; self.B=[]
        for ps,w in branches:
            U=sum(1<<i for i in range(len(self.p),len(self.p)+len(ps)))
            self.p.extend(ps); self.B.append((U,w,sum(ps)))
        self.p.extend(free); self.n=len(self.p); self.all=(1<<self.n)-1
        self.sides=[(1<<i,p) for i,p in enumerate(self.p)]+[(U,w) for U,w,s in self.B]
        self.M=sum(w for U,w in self.sides)
        self.sides+= [(self.all^U,w) for U,w in self.sides]
    @lru_cache(None)
    def L(self,U): return sum(w for S,w in self.sides if S&U==S)
    def prefix(self,U,D):
        """Decoded cumulative profiles: growth +1; divide transition by L increment."""
        yield (),U
        if D:
            x=self.all^U
            while x:
                b=x&-x; x-=b; V=U|b; p=self.L(V)-self.L(U)
                assert p>0
                for word,Z in self.prefix(V,D-1): yield (p,)+word,Z
    def data(self,a):
        D=a-1; n=self.n; M=self.M; F=Counter(); A=defaultdict(Counter)
        Br=defaultdict(Counter); Xr=defaultdict(Counter); decks=defaultdict(Counter)
        def jump(U,word,out,weight):
            for T,w in self.sides:
                V=U|T
                if V.bit_count()==n-a: out[M-self.L(V)][word]+=weight*w
        for word,U in self.prefix(0,D):
            F[word]+=1; jump(U,word,Br,1)
        for U,w,s in self.B:
            b=U.bit_count()
            if b==a:
                t=s+w
                for word,V in self.prefix(U,D):
                    A[t][word]+=w
                    for T,z in self.sides:
                        H=V|T
                        if H.bit_count()==n-a: Xr[t,M-self.L(H)][word]+=w*z
            elif b>a:
                # Actual complement-growth loop increments produce the inside deck.
                for word,V in self.prefix(self.all^U,D):
                    if tuple(sorted(word))==word:
                        decks[b,s][word]+=Fraction(w,prod(factorial(h)
                                                         for h in Counter(word).values()))
        return F,A,Br,Xr,decks

def contaminants(base,decks,a,alphabet):
    D=a-1; out=defaultdict(Counter)
    words=[u for j in range(D+1) for u in product(alphabet,repeat=j)]
    for (b,s),deck in decks.items():
        h=b-a
        if h>D: continue
        for v in product(alphabet,repeat=h):
            r=s-sum(v)
            for u in words:
                if len(u)+h>D: continue
                c=inside_inverse(deck,v,u)
                if not c: continue
                z=mul(mul(base,{u:1},D),{v:1},D)
                for word,zv in z.items(): out[r][word]+=c*zv
    return out

def check(branches,free,a):
    T=Tree(branches,free); D=a-1; alphabet=sorted(set(T.p))
    assert len([1 for ps,w in branches if len(ps)==a])>=4
    F,A,Br,Xr,decks=T.data(a)
    cb=contaminants(F,decks,a,alphabet)
    B={s:add(Br.get(s,{}),cb.get(s,{}),-1) for s in Br.keys()|cb.keys()}
    B={s:z for s,z in B.items() if z}
    X={}
    for t,At in A.items():
        cx=contaminants(At,decks,a,alphabet)
        for s in B.keys()|cx.keys()|{s for tt,s in Xr if tt==t}:
            X[t,s]=add(Xr.get((t,s),{}),cx.get(s,{}),-1)
    Finv=inv(F,D); got=Counter()
    for t,At in A.items():
        for s,Bs in B.items():
            z=mul(add(mul(mul(At,Bs,D),Finv,D),X.get((t,s),{}),-1),Finv,D)
            if not z: continue
            assert t>s
            z={word:Fraction(c,(t-s)**2) for word,c in z.items()}
            for ps,m in decode_diagonal(z,s,a,alphabet).items(): got[ps,t-s]+=m
    want=Counter((tuple(sorted(ps)),w) for ps,w in branches if len(ps)==a)
    assert got==want,(got,want)
    return bool(cb),len(Xr)

if __name__=='__main__':
    rng=random.Random(7412); cases=0; contaminated=0; cross=0
    fixtures=[(2,[([1,4],2),([2,3],2),([1,4],2),([2,4],1),([1,2,2],3)],[]),
              (3,[([1,1,3],2),([1,2,2],2),([1,1,3],2),([2,2,2],1),([1,2,2,2],4),([1,3],5)],[2]),
              (4,[([1,1,2,3],2),([1,2,2,2],2),([1,1,2,3],2),([1,1,3,3],1),([1,1,2,2,3],2),([1,2,2,2,2,3],3),([1,2],1)],[]) ]
    for a in (2,3,4):
        for j in range(10):
            bs=[([rng.randrange(1,4) for _ in range(a)],rng.randrange(1,5)) for _ in range(4+j%2)]
            if j%3!=0: bs.append(([rng.randrange(1,4) for _ in range(a+1)],rng.randrange(1,5)))
            if j%3==2 and a>2: bs.append(([rng.randrange(1,4) for _ in range(2)],2))
            fixtures.append((a,bs,[1,3][:j%3]))
    for a,bs,free in fixtures:
        c,x=check(bs,free,a);cases+=1;contaminated+=c;cross+=x
        Tree.L.cache_clear()
    print(f'PASS: {cases} full reconstructions; {contaminated} with larger-complement contamination; {cross} raw cross endpoint pairs.')
