from itertools import product
from math import gcd,lcm,prod

def prime_powers(n):
    p=2
    while p*p<=n:
        if n%p==0:
            d=1
            while n%p==0:
                n//=p; d*=p; yield d
        p+=1
    if n>1: yield n

def divs(n):
    return [d for d in range(1,n+1) if n%d==0]

def check(shape,q):
    G=list(product(*[range(m) for m in shape]))
    E=lcm(*shape); g=E
    while gcd(g,q)>1: g//=gcd(g,q)
    pos={x:i for i,x in enumerate(G)}
    dp=[0]*len(G); dp[0]=1
    for u in G:
        new=[0]*len(G)
        for x,v in zip(G,dp):
            if v:
                for a in range(q):
                    y=tuple((x[i]+a*u[i])%m for i,m in enumerate(shape))
                    new[pos[y]]+=v
        dp=new
    assert sum(dp)==q**len(G)
    ds=divs(g); pp=sorted(set(prime_powers(g)))
    def mem(x,d): return all(xi%gcd(d,m)==0 for xi,m in zip(x,shape))
    profiles={}
    for x,v in zip(G,dp):
        t=max(d for d in ds if mem(x,d)); old=profiles.setdefault(t,v)
        assert old==v,(shape,q,x,t,v,old)
    assert len(profiles)==len(ds)==len(set(profiles.values()))
    for t in ds:
        for u in ds:
            if t==u: continue
            d=next(d for d in pp if (t%d==0)!=(u%d==0))
            assert (profiles[t]>profiles[u])==(t%d==0)
    return len(G),len(ds)*(len(ds)-1)//2

if __name__=='__main__':
    shapes=[(n,) for n in range(1,81)]
    shapes += [(a,b) for a in range(2,13) for b in range(a,61) if b%a==0 and a*b<=100]
    shapes += [(a,b,c) for a in range(2,8) for b in range(a,11) for c in range(b,30) if b%a==c%b==0 and a*b*c<=100]
    shapes += [(2,2,2,2),(2,2,2,4),(2,2,2,6),(3,3,3,3)]
    cases=points=pairs=0
    for s in shapes:
        for q in range(2,7):
            p,r=check(s,q); cases+=1; points+=p; pairs+=r
    print('PASS',cases,'group/q instances;',points,'literal counts;',pairs,'unordered profile pairs')
