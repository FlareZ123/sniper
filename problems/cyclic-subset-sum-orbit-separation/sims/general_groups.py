from math import gcd, comb, isqrt, prod
from functools import lru_cache
from itertools import product

@lru_cache(None)
def divisors(n):
    return tuple(sorted({d for i in range(1, isqrt(n)+1) if n%i==0 for d in (i,n//i)}))

@lru_cache(None)
def mobius(n):
    return 1 if n==1 else -sum(mobius(d) for d in divisors(n) if d<n)

@lru_cache(None)
def types(n,prev=1):
    if n==1: return ((),)
    return tuple((d,)+cs for d in divisors(n) if d>=2 and d%prev==0 for cs in types(n//d,d))

def odd_prime_power(d):
    if d<3 or d%2==0: return False
    p=next((i for i in range(3,isqrt(d)+1,2) if d%i==0),d)
    while d%p==0: d//=p
    return d==1

def expected_collision(typ,k,t,s):
    E=typ[-1]; n=prod(typ); d=E//2
    return (len(typ)>=2 and all(i==2 for i in typ[:-1]) and E%2==0
            and odd_prime_power(d) and k in (E,n-E) and max(t,s)==E
            and min(t,s)==E//next(i for i in range(3,d+1,2) if d%i==0))

def coefficient_factory(typ):
    E=typ[-1]; hs={d:prod(gcd(i,d) for i in typ) for d in divisors(E)}
    @lru_cache(None)
    def c(d,t):
        return sum(hs[e]*mobius(d//e) for e in divisors(gcd(d,t)))
    return c

def counts(typ,k):
    n=prod(typ); E=typ[-1]; ds=divisors(gcd(E,k)); c=coefficient_factory(typ)
    B={d:(-1)**(k+k//d)*comb(n//d,k//d) for d in ds}
    result={}
    for t in ds:
        val=sum(B[d]*c(d,t) for d in ds)
        assert val%n==0
        result[t]=val//n
    return result

def check(typ):
    n=prod(typ); E=typ[-1]; c=coefficient_factory(typ)
    cnt=pairs=collisions=0
    for k in range(1,n):
        ds=divisors(gcd(E,k))
        if len(ds)==1: continue
        B={d:(-1)**(k+k//d)*comb(n//d,k//d) for d in ds}
        vals=counts(typ,k)
        for i,t in enumerate(ds):
            for s in ds[:i]:
                d=next(d for d in ds if c(d,t)!=c(d,s))
                v=(vals[t]-vals[s])*B[d]*(c(d,t)-c(d,s))
                if expected_collision(typ,k,t,s):
                    assert v==0,(typ,k,t,s,v)
                    collisions+=1
                else:
                    assert v>0,(typ,k,t,s,v)
                pairs+=1
        cnt+=1
    return cnt,pairs,collisions

def literal(typ):
    n=prod(typ); E=typ[-1]
    elements=list(product(*(range(i) for i in typ)))
    pos={x:i for i,x in enumerate(elements)}
    trans=[[pos[tuple((a+b)%m for a,b,m in zip(x,y,typ))] for y in elements] for x in elements]
    dp=[[0]*n for _ in range(n+1)]; dp[0][0]=1
    for i,T in enumerate(trans):
        for k in range(i+1,0,-1):
            for j in range(n): dp[k][T[j]]+=dp[k-1][j]
    count=0
    for k in range(1,n):
        vals=counts(typ,k)
        for j,x in enumerate(elements):
            t=max(d for d in vals if all(a%gcd(d,m)==0 for a,m in zip(x,typ)))
            assert dp[k][j]==vals[t],(typ,k,x,t,dp[k][j],vals[t])
            count+=1
    return count

if __name__=='__main__':
    groups=nc=pairs=collisions=literal_checks=0
    for n in range(2,401):
        for typ in types(n):
            if n<=30: literal_checks+=literal(typ)
            if len(typ)==1: continue
            c,p,h=check(typ)
            nc+=c; pairs+=p; collisions+=h; groups+=1
    print('noncyclic groups',groups,'parameters',nc,'pairs',pairs,'predicted collisions',collisions,'literal DP checks',literal_checks)
