"""Exact diagnostics for Galvin-Sharpe hypercomb determinant and sector proof."""
from itertools import zip_longest
from fractions import Fraction
from random import Random

def add(a,b):
    return [x+y for x,y in zip_longest(a,b,fillvalue=0)]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c
def power(a,k):
    c=[1]
    for _ in range(k):
        c=mul(c,a)
    return c
def trim(a):
    while len(a)>1 and a[-1]==0:
        a.pop()
    return a
def lc(a):
    a=trim(a[:])
    assert all(x>0 for x in a), a
    assert all(a[i]*a[i]>=a[i-1]*a[i+1] for i in range(1,len(a)-1)), a

def transfer(a,b):
    u,v=[1,b],[0,1]
    for s in a:
        u,v=mul([1,b],add(mul([1,s],u),v)),[0,*u]
    return trim(add(u,v))

def matching(a,b):
    n=len(a)
    out=[0]
    for mask in range(1<<(n+1)):
        if mask&(mask<<1):
            continue
        j=mask.bit_count()
        term=[0]*j+power([1,b],n+1-j)
        for i,s in enumerate(a,1):
            if not (mask & ((1<<(i-1))|(1<<i))):
                term=mul(term,[1,s])
        out=add(out,term)
    return trim(out)

def brute(n,ell):
    edges=[]
    end=n+1
    for i in range(n):
        edges.append([i,i+1]+list(range(end,end+ell-2)))
        end+=ell-2
    for i in range(n+1):
        edges.append([i]+list(range(end,end+ell-1)))
        end+=ell-1
    masks=[sum(1<<j for j in e) for e in edges]
    out=[0]*(end+1)
    for s in range(1<<end):
        if all((s&m).bit_count()<=1 for m in masks):
            out[s.bit_count()]+=1
    return trim(out)

def main():
    count=0
    for ell in range(2,15):
        a,b=ell-2,ell-1
        L,M=[1,b],[1,a]
        c0=[1,ell]
        c1=mul(L,add(mul(L,M),[0,2]))
        assert transfer([],b)==c0
        assert transfer([a],b)==trim(c1[:])
        lc(c0);lc(c1)
        for n in range(2,101):
            c2=mul(L,add(mul(M,c1),[0,*c0]))
            assert transfer([a]*n,b)==trim(c2[:])
            lc(c2)
            if n<=10:
                assert matching([a]*n,b)==trim(c2[:])
            c0,c1=c1,c2
            count+=1
    print("uniform recurrence/log-concavity cases:",count)
    count=0
    for n in range(4):
        for ell in range(2,5):
            if n*(2*ell-2)+ell>22:
                continue
            assert brute(n,ell)==transfer([ell-2]*n,ell-1)
            count+=1
    print("direct hypergraph subset cases:",count)
    rng=Random(1204)
    for j in range(180):
        n=rng.randrange(1,21)
        a=[Fraction(rng.randrange(0,40),rng.randrange(1,5)) for _ in range(n)]
        b=Fraction(4,3)+Fraction(rng.randrange(0,30),rng.randrange(1,5))
        c=transfer(a,b);lc(c)
        if n<=10:
            assert c==matching(a,b)
    print("heterogeneous rational cases: 180")
    for p in range(3,60):
        for q in range(1,p//2+1):
            w=Fraction(p,q)
            if w<=2: continue
            v=(w*w-w+1)**2-3*(w*w-1)
            assert v==(w-2)*(w**3-2)>0
    print("PASS exact hypercomb diagnostics")

if __name__=="__main__":
    main()
