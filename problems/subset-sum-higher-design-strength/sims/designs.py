"""Exact diagnostics for the explicit 1-design classification (Python 3)."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"cyclic-subset-sum-orbit-separation"/"sims"))
from general_groups import divisors, types, coefficient_factory, counts
from math import gcd, comb, prod
from itertools import product

def primepowers(E):
    p=2
    while p*p<=E:
        if E%p==0:
            a=0
            while E%p==0: E//=p; a+=1
            yield p,a
        p+=1
    if E>1:yield E,1

def valuation(n,p):
    a=0
    while n%p==0: n//=p;a+=1
    return a

def prof_counts(typ,k):
    """Punctured subset counts of size k-1, by divisibility label in E."""
    n=prod(typ); E=typ[-1]; ds=divisors(E); c=coefficient_factory(typ)
    A={d:(-1)**(k-1+(k-1)//d)*comb(n//d-1,(k-1)//d) for d in ds}
    result={}
    for t in ds:
        val=sum(A[d]*c(d,t) for d in ds)
        assert val%n==0
        result[t]=val//n
    return result

def prediction(typ,k,t):
    """Constant replication, including empty block families."""
    n=prod(typ); E=typ[-1]; g=gcd(E,k)
    assert 2<=k<=n//2 and g%t==0
    pp=list(primepowers(E))
    active=[(p,a,valuation(k,p)) for p,a in pp if valuation(k,p)<a and t%p**valuation(k,p)==0]
    if not active:return True
    if t!=g:return all(k<=p**(h+1) for p,a,h in active)
    if len(active)!=1:return False
    p,a,h=active[0]; d=p**a
    if a!=h+1 or prod(p**valuation(m,p) for m in typ)!=d:return False
    l=(k-1)//d
    return l==1 or (l==2 and all(q==2 and b==1 for q,b in pp if q!=p))

def check(typ):
    n=prod(typ); E=typ[-1]; cases=constant=nonempty=0
    for k in range(2,n//2+1):
        g=gcd(E,k); vals=prof_counts(typ,k); full=counts(typ,k)
        for t in divisors(g):
            vv={v for s,v in vals.items() if gcd(s,g)==t}
            exact=len(vv)==1
            pred=prediction(typ,k,t)
            assert exact==pred,(typ,k,t,exact,pred,vv)
            expected_nonempty=not(k==2 and E==2 and t==2)
            assert (full[t]>0)==expected_nonempty,(typ,k,t,full[t])
            cases+=1;constant+=exact;nonempty+=exact and expected_nonempty
    return cases,constant,nonempty

def literal(typ):
    n=prod(typ); E=typ[-1]
    elements=list(product(*(range(i) for i in typ)))
    pos={x:i for i,x in enumerate(elements)}
    dp=[[0]*n for _ in range(n)]; dp[0][0]=1
    for i,x in enumerate(elements[1:],1):
        trans=[pos[tuple((a+b)%m for a,b,m in zip(x,y,typ))] for y in elements]
        for l in range(i,0,-1):
            for j in range(n):dp[l][trans[j]]+=dp[l-1][j]
    cases=0
    for k in range(1,n):
        vals=prof_counts(typ,k)
        for j,x in enumerate(elements):
            t=max(d for d in vals if all(a%gcd(d,m)==0 for a,m in zip(x,typ)))
            assert dp[k-1][j]==vals[t],(typ,k,x,t,dp[k-1][j],vals[t])
            cases+=1
    return cases

if __name__=='__main__':
    cases=constant=nonempty=literal_cases=groups=0
    for n in range(4,401):
        for typ in types(n):
            c,r,b=check(typ)
            cases+=c;constant+=r;nonempty+=b;groups+=1
            if n<=30:literal_cases+=literal(typ)
    print('types',groups,'profile parameters',cases,'constant',constant,'nonempty designs',nonempty,'literal punctured DP checks',literal_cases)
