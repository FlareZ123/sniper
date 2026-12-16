"""Exact denumerants and uniform profiles; standalone checks for Q3."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, factorial, gcd, lcm, prod
from fractions import Fraction

@lru_cache(None)
def directions(h, k):
    out = []
    for first in product(range(-h,h+1), repeat=k-1):
        d = (*first,-sum(first))
        w = sum(max(x,0) for x in d)
        if 0 < w <= h:
            out.append((d,w,gcd(*d),tuple(sorted(abs(x) for x in d if x))))
    return out

def zero_dirs(h,k):
    return [row for row in directions(h,k) if row[2]==1 and len(row[3])>=3 and next(x for x in row[0] if x)>0]

@lru_cache(None)
def residues(b):
    L=lcm(*b)
    return L,Counter(sum(x*y for x,y in zip(b,r)) for r in product(*(range(L//x) for x in b)))

def denumerant(b,T):
    if T<0: return 0
    L,R=residues(tuple(b)); r=len(b)
    return sum(c*comb((T-S)//L+r-1,r-1) for S,c in R.items() if T>=S and (T-S)%L==0)

@lru_cache(None)
def subset_sums(b):
    terms=Counter({0:1})
    for x in b:
        terms.subtract({y+x:c for y,c in list(terms.items())})
    return {y:c for y,c in terms.items() if c}

def box_count(b,q,T):
    return sum(c*denumerant(b,T-q*S) for S,c in subset_sums(tuple(b)).items())

@lru_cache(None)
def density(b,x):
    b=tuple(b); x=Fraction(x); r=len(b)
    return sum((c*max(x-S,Fraction(0))**(r-1) for S,c in subset_sums(b).items()),Fraction(0))/(factorial(r-1)*prod(b))

def profile(h,k,t,q):
    """Returns F_{h,k}(t/q,t mod L) so N=q^(k-1)*F/k! + O(q^(k-2))."""
    rows=zero_dirs(h,k) if t==0 else directions(h,k)
    return sum(g*density(b,w+Fraction(t,q)) for _,w,g,b in rows if t%g==0)

def partitions(n):
    if n==0:
        yield ()
    else:
        for p in partitions(n-1):
            yield (*p,(n-1,))
            for i,B in enumerate(p):
                yield (*p[:i],(*B,n-1),*p[i+1:])

def intersection(E,q,t,k):
    """Ordered DISTINCT tuples in a specified intersection; partition Mobius."""
    ans=0; m=len(E)
    for p in partitions(k):
        mu=prod((-1)**(len(B)-1)*factorial(len(B)-1) for B in p)
        tab=Counter({(0,)*m:1})
        for B in p:
            col=tuple(sum(d[i] for i in B) for d in E)
            nxt=Counter()
            for v,c in tab.items():
                for a in range(1,q+1):
                    nxt[tuple(x+a*y for x,y in zip(v,col))]+=c
            tab=nxt
        ans+=mu*tab[(t,)*m]
    return ans

def exact_union(h,k,t,q):
    rows=zero_dirs(h,k) if t==0 else [row for row in directions(h,k) if t%row[2]==0 and abs(t)<=row[1]*(q-1)]
    D=[d for d,*_ in rows]; n=len(D)
    # Exponential in fixed h,k: an explicit formula, not a practical large-h algorithm.
    ans=sum((-1)**(j+1)*intersection(E,q,t,k) for j in range(1,n+1) for E in combinations(D,j))
    assert ans%factorial(k)==0
    return ans//factorial(k)

def brute(h,k,q):
    D=[d for d,*_ in directions(h,k)]; ans=Counter()
    for A in combinations(range(1,q+1),k):
        ans.update({sum(x*y for x,y in zip(d,A)) for d in D})
    return ans

def test():
    n=0
    # Cache only sorted tuples; all weights through 4, supports through 4.
    for r in range(2,5):
        for b in sorted(set(tuple(sorted(b)) for b in product(range(1,5),repeat=r))):
            for q in range(1,6):
                exact=Counter(sum(x*y for x,y in zip(b,u)) for u in product(range(q),repeat=r))
                for T in range(-1,(q-1)*sum(b)+2):
                    assert box_count(b,q,T)==exact[T],(b,q,T)
                    n+=1
    print('bounded denumerant checks',n)
    n=0
    for k in (3,4):
        for h in (1,2):
            for q in range(k,k+3):
                actual=brute(h,k,q)
                ts=[0] if h==2 else list(range(1-q,q))
                if k==4 and h==2: continue # Avoid a very large inclusion-exclusion here.
                if k==4 and h==1: ts=[0,q-1]
                for t in ts:
                    assert exact_union(h,k,t,q)==actual[t],(h,k,t,q)
                    n+=1
    print('exact union checks',n)
    for h,k,q in [(2,3,40),(3,3,40),(2,4,20),(3,4,16),(2,5,11)]:
        actual=brute(h,k,q)
        err=max(abs(actual[t]*factorial(k)-q**(k-1)*profile(h,k,t,q))/q**(k-2) for t in range(-h*q,h*q+1))
        c=profile(h,k,0,q)
        assert all(profile(h,k,t,q)==profile(h,k,-t,q) for t in range(1,h*q+1))
        print('h,k,q=',h,k,q,'c=',c,'max error/q^(k-2)=',float(err))
    for q in range(4,24):
        actual=sum(1 for a,b,c,d in combinations(range(1,q+1),4) if 2*b in (a+c,a+d) or 2*c in (b+d,a+d) or a+d==b+c)
        calc=sum((q-L)*(3*((L-1)//2)-2*(L%3==0)+(L-2)*(L%2==0)-2*(L%4==0)) for L in range(3,q))
        assert calc==actual,(q,actual,calc)
    print('h=2,k=4 gap-count checks',20)
    print('all checks passed')

if __name__=='__main__': test()
