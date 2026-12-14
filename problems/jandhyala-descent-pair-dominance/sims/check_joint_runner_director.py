from functools import lru_cache
from collections import Counter
from fractions import Fraction
from math import factorial, comb, prod

@lru_cache(None)
def partitions(n, lo=1):
    if n == 0: return ((),)
    return tuple((j,)+r for j in range(lo,n+1) for r in partitions(n-j,j))

@lru_cache(None)
def ribbon_char(comp, nu):
    # Signed inclusion-exclusion over all coarsenings. The induced character
    # is the number of assignments of distinctly labelled cycles to blocks.
    if not comp: return int(not nu)
    out=0
    for mask in range(1<<(len(comp)-1)):
        blocks=[]; total=comp[0]
        for i,k in enumerate(comp[1:]):
            if mask>>i&1: blocks.append(total); total=k
            else: total+=k
        blocks.append(total)
        out+=(-1)**(len(comp)-len(blocks))*assign(tuple(blocks),nu)
    return out

@lru_cache(None)
def assign(blocks,nu):
    if not nu: return int(not any(blocks))
    j=nu[-1]; ans=0
    for k,b in enumerate(blocks):
        if b>=j:
            new=blocks[:k]+(b-j,)+blocks[k+1:]
            ans+=assign(new,nu[:-1])
    return ans

@lru_cache(None)
def E(n):
    # alternating permutations, via Entringer recurrence
    row=[1]
    for i in range(1,n):
        nxt=[0]
        for v in reversed(row): nxt.append(nxt[-1]+v)
        row=nxt
    return sum(row)

def comp(bits):
    cuts=[0]+[i+1 for i,b in enumerate(bits) if b]+[len(bits)+1]
    return tuple(b-a for a,b in zip(cuts,cuts[1:]))

def z(nu): return prod(j**c*factorial(c) for j,c in Counter(nu).items())

def char_formula(n,nu):
    o=sum(j%2 for j in nu); e=len(nu)-o
    return (-1)**(n//2+o//2+e)*E(o)

for n in range(4,17,2):
    b=(2,)*(n//2); a=(1,)+(2,)*(n//2-1)+(1,)
    t=(1,3)+(2,)*(n//2-2)
    gap=Fraction(0); terms=0
    for nu in partitions(n):
        e=sum(j%2==0 for j in nu); o=len(nu)-e
        cb=ribbon_char(b,nu); ca=ribbon_char(a,nu); ct=ribbon_char(t,nu)
        assert cb==char_formula(n,nu),(n,nu,cb,char_formula(n,nu))
        assert ca==(-1)**e*cb
        if e:
            c=Counter(nu)
            pred=(-1)**(n//2+o//2+e)*((comb(c[1],2)*E(o-2) if c[1]>=2 else 0)+(1-c[2])*E(o))
            assert ct==pred,(n,nu,ct,pred)
            terms+=1
        gap+=Fraction((cb-ca)*ct,z(nu))
    assert gap.denominator==1 and gap>0
    print('n',n,'types',len(partitions(n)),'even-part formula checks',terms,'gap',gap,flush=True)
    ribbon_char.cache_clear(); assign.cache_clear()

def gap_series(n):
    out=Fraction(0)
    for j in range(0,n-3,2):
        u=Fraction(0)
        for nu in partitions(j):
            if all(x%2 for x in nu):
                o=len(nu)
                u+=Fraction(E(o)*(E(o)+E(o+2)),z(nu))
        k=(n-4-j)//2
        out+=Fraction(comb(2*k,k),2*4**k)*u
    return out

for n in range(4,17,2):
    a=(1,)+(2,)*(n//2-1)+(1,); b=(2,)*(n//2); t=(1,3)+(2,)*(n//2-2)
    direct=sum(Fraction((ribbon_char(b,nu)-ribbon_char(a,nu))*ribbon_char(t,nu),z(nu)) for nu in partitions(n))
    assert direct==gap_series(n)
    ribbon_char.cache_clear(); assign.cache_clear()
print('exact positive gap series verified, even n=4..16')

for n in range(6,11):
    M=n-1; ps=partitions(n); fac=factorial(n); weights=[fac//z(nu) for nu in ps]
    alt=[tuple((i+b)%2 for i in range(M)) for b in (0,1)]
    av=[[ribbon_char(comp(x),nu) for nu in ps] for x in alt]
    def dot(v,w):return sum(c*a*b for a,b,c in zip(v,w,weights))
    best=-1; winners=[]; diag=-1
    for mask in range(1<<M):
        bits=tuple((mask>>i)&1 for i in range(M))
        if bits in alt:continue
        v=[ribbon_char(comp(bits),nu) for nu in ps]
        diag=max(diag,dot(v,v))
        for a,w in zip(alt,av):
            val=dot(v,w)
            if val>best:best=val;winners=[]
            if val==best:winners.append((a,bits))
    assert best%fac==0 and diag%fac==0
    pred={(a,b) for a,b in winners if sum(x==y for x,y in zip(b,b[1:]))==1 and any(b[i]==b[i+1] for i in {1,M-3}) and (n%2 or sum(a)==sum(b))}
    matches=(pred==set(winners) and len(winners)==(8 if n%2 else 4))
    print("finite eventual-pattern check",matches,"both-nonalternating excluded",diag<best)
    print('n',n,'largest at-least-one nonalternating',best//fac,'unordered-by-side winners',len(winners),'nonalt diag max',diag//fac,flush=True)
    ribbon_char.cache_clear(); assign.cache_clear()
