"""Exact small cyclic-extension diagnostics. Python 3, no dependencies."""
from collections import Counter
from itertools import product
from random import Random
from math import prod


def pp(n,p):
    if n==0: return True
    while n%p==0: n//=p
    return n==1


def run(p,s,m,d,perm,unit,z):
    M=p**m; L=p**s
    A=list(product(range(M),repeat=d)); zero=(0,)*d
    def add(a,b): return tuple((x+y)%M for x,y in zip(a,b))
    def sc(n,a): return tuple(n*x%M for x in a)
    def T(a): return tuple(unit[j]*a[perm[j]]%M for j in range(d))
    def act(a,i):
        for _ in range(i): a=T(a)
        return a
    assert all(act(a,L)==a for a in A) and T(z)==z
    def mul(g,h):
        a,i=g;b,j=h
        return add(add(a,act(b,i)),sc((i+j)//L,z)),(i+j)%L
    def power(g,k):
        x=(zero,0)
        while k:
            if k&1:x=mul(x,g)
            k//=2;g=mul(g,g)
        return x
    def norm(a,i,t):
        y=zero
        for _ in range(t):
            y=add(y,a);a=act(a,i)
        return y
    D=True;odd_split=True;levels=0
    for k in range(1,m+s+1):
        t=p**k;h=min(k,s)
        actual=Counter(power((a,i),t) for a in A for i in range(L))
        J={sc(t,a) for a in A};
        predicted=Counter({a:len(A)//len(J) for a in J})
        for r in range(1,h+1):
            I={sc(p**(k-r),norm(a,p**(s-r),p**r)) for a in A}
            v=sc(p**(k-r),z)
            o=1
            while sc(o,v) not in I:o*=p
            assert o<=p**r
            if o==1:
                shell=I;weight=(p-1)*p**(r-1)*len(A)//len(I)
            else:
                big={add(a,sc(j,v)) for a in I for j in range(o)}
                small={add(a,sc(j,v)) for a in I for j in range(0,o,p)}
                shell=big-small;weight=p**r//o*len(A)//len(I)
            for a in shell:predicted[a]+=weight
            odd_split &= (I==J)
        assert all(actual[a,0]==predicted[a] for a in A)
        for b in range(1,L):
            assert all(pp(actual[a,b],p) for a in A)
        ok=all(pp(v,p) for v in actual.values())
        assert ok==all(pp(v,p) for v in predicted.values())
        D &= ok;levels+=1
    if p>2 and z==zero:assert D==odd_split
    if m==1:
        I={norm(a,p**(s-1),p) for a in A}
        assert D==(len(I)==1 or z not in I)
    return levels


def small_cases():
    rng=Random(851207);count=0;levels=0
    for p,s,m,d in product((2,3),(1,2),(1,2),(1,2,3)):
        if p**(s+m*d)>1200:continue
        M=p**m;L=p**s
        for q in range(8):
            # Permutations whose order divides p, times an equal scalar on each cycle.
            perm=list(range(d));unit=[1]*d
            if d>=p and q%2:
                for j in range(p):perm[j]=(j+1)%p
            scalars=[u for u in range(1,M) if pow(u,L,M)==1]
            for j in range(d):
                if perm[j]==j:unit[j]=rng.choice(scalars)
            A=list(product(range(M),repeat=d))
            fixed=[a for a in A if tuple(unit[j]*a[perm[j]]%M for j in range(d))==a]
            z=(0,)*d if q%3==0 else rng.choice(fixed)
            levels+=run(p,s,m,d,perm,unit,z);count+=1
    print('Literal cyclic extensions:',count,'power levels:',levels,'PASS')


def delay():
    for h in range(1,21):
        b={h+1:1}
        for k in range(h,0,-1):b[k]=sum((m-k-1)*n for m,n in b.items())
        assert all(n>=0 for n in b.values())
        for k in range(1,h+3):
            i=sum(n*max(m-k+1,0) for m,n in b.items())
            j=sum(2*n*max(m-k,0) for m,n in b.items())
            assert i-j==(1 if k==h+1 else 0)
    # Odd-prime family, square-zero Y and truncated X polynomial ring.
    for p in (3,5,7,11,13):
        d=2*(p-1)
        # Rank of multiplication by X^(p-2)Y is 1.
        targets=[(i+p-2,j+1) for i in range(p-1) for j in range(2)
                 if i+p-2<p-1 and j+1<2]
        assert targets==[(p-2,1)]
        count=p*p**d+p*(p-1)*p**(d-1)
        assert count==p**d*(2*p-1) and not pp(count,p)
    print('Delayed levels 1..20 and odd-prime scalar family PASS')

if __name__=='__main__':
    small_cases();delay()
