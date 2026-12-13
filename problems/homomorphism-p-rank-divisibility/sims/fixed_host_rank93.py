#!/usr/bin/env python3
"""Independent exact arithmetic checks for the fixed-host rank and test-count theorems.
No group enumeration: A35's proved spectrum is the group-theoretic input.
"""
from itertools import product, combinations
from math import gcd, prod


def valuation(n,l):
    v=0
    while n%l==0:
        v+=1;n//=l
    return v


def order(p,m):
    a=p%m;r=1
    while a!=1:
        a=a*p%m;r+=1
    return r


def cost(p,l,q):
    return sum(valuation(p**j-1,l) for j in range(1,q+1))


def floor_min(k,d,L):
    return max(0,(k-d*(L-1)+L-1)//L)


def fact_min(k,d,l):
    x=l;total=0
    while x<=k:
        total+=floor_min(k,d,x);x*=l
    return total


def optimal_rank_component(p,l,e,d):
    if not d:return 0
    if l==2:
        a=valuation(p-1,2);b=valuation(p+1,2)
        f=lambda k:a*k+(b-1)*floor_min(k,d,2)+fact_min(k,d,2)
        hi=(e-1)//a+1
        lo=0
        while hi-lo>1:
            mid=(hi+lo)//2
            if f(mid)<e:lo=mid
            else:hi=mid
        return lo
    r=order(p,l);b=valuation(p**r-1,l)
    f=lambda k:b*k+fact_min(k,d,l)
    lo=0;hi=(e-1)//b+1
    while hi-lo>1:
        mid=(hi+lo)//2
        if f(mid)<e:lo=mid
        else:hi=mid
    return r*lo+d*(r-1)


def active_heights(thresholds):
    """a_b is 0 for commuting b, otherwise the smallest noncommuting height, 1-based."""
    return [b for b,a in enumerate(thresholds,1) if a]


def eligible(q,a):
    supp=[i for i,v in enumerate(q,1) if v]
    return bool(supp and sum(q)>=2 and a[supp[-1]-1] and supp[0]>=a[supp[-1]-1])


def convolve(a,b,e):
    out=[0]*e
    for i,x in enumerate(a):
        for j,y in enumerate(b[:e-i]):
            out[i+j]+=x*y
    return out


def count_exponent(p,l,e,thresholds):
    H=[0]*e;q=0
    while True:
        v=cost(p,l,q)
        if v>=e:break
        H[v]+=1;q+=1
    P=H[:];P[0]-=1
    total=0
    for b,a in enumerate(thresholds,1):
        if not a:continue
        f=P[:]
        for _ in range(b-a):f=convolve(f,H,e)
        v=valuation(p-1,l)
        if v<e:f[v]-=1
        total+=sum((e-j)*n for j,n in enumerate(f))
    return total


def threshold_patterns(t):
    # Overapproximates realizable nested commutation patterns; sufficient for diagnostics.
    yield (0,)*t
    for r in range(1,t+1):
        def go(a,cur):
            if len(cur)==t:
                yield tuple(cur);return
            for b in range(1,a+1):yield from go(b,cur+[b])
        for a in range(1,r+1):yield from go(a,[0]*(r-1)+[a])


def rank_gf2(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)


def exception_basis(t,a,nonclosed,e):
    allmasks=range(1,1<<t)
    H=[x for x in allmasks if (x.bit_count()==1 and x in nonclosed) or
       (2<=x.bit_count()<e and eligible(tuple((x>>i)&1 for i in range(t)),a))]
    D=len(H)
    feature=lambda x:sum(1<<j for j,s in enumerate(H) if x&s==s)
    if not a[-1]:
        assert D==0
        return list(1<<i for i in range(t)),D
    d=t-a[-1]+1;I=list(range(a[-1]-1,t));out=[i for i in range(t) if i not in I]
    common=[]
    if d==1:
        if D:common=[1<<I[0]]
    else:
        common=[(1<<i)|(1<<(t-1)) for i in I[:-1]]
        if D>=d:
            for x in allmasks:
                if any((x>>i)&1 for i in out) or x.bit_count()%2==0:continue
                if rank_gf2([feature(y) for y in common+[x]])>len(common):
                    common.append(x);break
            assert len(common)==d
    assert len(common)==min(d,D)
    assert rank_gf2(common)==rank_gf2([feature(x) for x in common])==len(common)
    if D>d:
        for x in allmasks:
            if any((x>>i)&1 for i in out):continue
            if len(common)>=min(t,D):break
            if rank_gf2([feature(y) for y in common+[x]])>len(common):
                common.append(x|(1<<out[len(common)-d]))
    assert len(common)==min(t,D)
    assert rank_gf2(common)==rank_gf2([feature(x) for x in common])==len(common)
    tests=common[:]
    if len(common)<t:
        for i in range(t):
            x=1<<i
            if rank_gf2(tests+[x])>rank_gf2(tests):tests.append(x)
    if len(common)<D:
        for x in allmasks:
            if rank_gf2([feature(y) for y in tests+[x]])>rank_gf2([feature(y) for y in tests]):tests.append(x)
            if len(tests)==D:break
    assert len(tests)==max(t,D)
    assert rank_gf2(tests)==t and rank_gf2([feature(x) for x in tests])==D
    return tests,D


def main():
    floor_cases=0
    for l in (2,3,5,7):
        for d in range(1,5):
            for k in range(21):
                def comps(n,r):
                    if r==1:yield (n,);return
                    for x in range(n+1):
                        for tail in comps(n-x,r-1):yield (x,)+tail
                exact=min(sum(valuation_factorial(x,l) for x in xs) for xs in comps(k,d))
                assert exact==fact_min(k,d,l)
                floor_cases+=1
    arithmetic=0
    # Dynamic programming computes maximum rank without using the digit formula.
    for p,l in product((2,3,5,7,11,13,17,19),(2,3,5,7,11)):
        if p==l:continue
        for e in range(1,9):
            c=[];j=0
            while cost(p,l,j)<e:c.append(cost(p,l,j));j+=1
            for d in range(1,9):
                dp=[0]*e
                for _ in range(d):dp=[max(j+dp[b-v] for j,v in enumerate(c) if v<=b) for b in range(e)]
                assert dp[-1]==optimal_rank_component(p,l,e,d),(p,l,e,d,dp[-1])
                arithmetic+=1
    counts=0
    for p,l,e in [(2,3,1),(2,3,3),(3,2,2),(3,2,4),(3,5,2),(5,3,2),(7,2,4)]:
        c=[];j=0
        while cost(p,l,j)<e:c.append(cost(p,l,j));j+=1
        for t in range(1,5):
            for a in threshold_patterns(t):
                exact=sum(max(0,e-sum(c[x] for x in q)) for q in product(range(len(c)),repeat=t) if eligible(q,a))
                assert exact==count_exponent(p,l,e,a)
                counts+=1
    exc=0
    for t in range(1,8):
        for a in threshold_patterns(t):
            active=active_heights(a)
            for nonclosed_bits in (0,(1<<len(active))-1, sum(1<<i for i in range(0,len(active),2))):
                nc={1<<(b-1) for i,b in enumerate(active) if (nonclosed_bits>>i)&1}
                for e in (3,4,5):
                    exception_basis(t,a,nc,e);exc+=1
    print('simultaneous factorial minima:',floor_cases)
    print('optimal component ranks vs dynamic program:',arithmetic)
    print('valuation-histogram counts vs multiindices:',counts)
    print('exceptional binary simultaneous test bases:',exc)
    print('PASS')


def valuation_factorial(n,l):
    v=0
    while n:n//=l;v+=n
    return v


if __name__=='__main__':main()
