from itertools import product, combinations
from math import gcd, lcm, prod, comb
from collections import defaultdict

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def mu(n):
    m=1
    p=2
    while p*p<=n:
        if n%p==0:
            n//=p; m=-m
            if n%p==0: return 0
        p+=1
    return -m if n>1 else m

def profiles(G,k,c,repeat):
    n,E=prod(G),lcm(*G)
    g=gcd(E,k); ds=divisors(g)
    M={d:prod(gcd(a,d) for a in G) for d in ds}
    out={}
    for t in ds:
        total=0
        for e in ds:
            C=sum(mu(e//f)*M[f] for f in ds if e%f==0 and t%f==0)
            if repeat:
                B=comb(c*n//e+k//e-1,k//e)
            else:
                B=(-1)**(k+k//e)*comb(c*n//e,k//e)
            total+=B*C
        assert total%n==0
        out[t]=total//n
    return out

def test_order(G,k,c,repeat):
    out=profiles(G,k,c,repeat)
    g=gcd(lcm(*G),k)
    pp=[d for d in divisors(g) if d>1 and sum(mu(e)==-1 for e in divisors(d))==1]
    for a,b in combinations(out,2):
        d=next(d for d in pp if (a%d==0)!=(b%d==0))
        s=(int(a%d==0)-int(b%d==0))*(1 if repeat else (-1)**(k+k//d))
        assert s*(out[a]-out[b])>0,(G,k,c,repeat,a,b,out)
    return len(out)*(len(out)-1)//2

def literal(G,c,repeat,K):
    zero=(0,)*len(G)
    elems=list(product(*(range(a) for a in G)))
    dp=[defaultdict(int) for _ in range(K+1)]
    dp[0][zero]=1
    for u in elems*c:
        for k in (range(1,K+1) if repeat else range(K,0,-1)):
            for x,v in dp[k-1].items():
                y=tuple((a+b)%m for a,b,m in zip(x,u,G))
                dp[k][y]+=v
    count=0
    for k in range(1,K+1):
        g=gcd(lcm(*G),k)
        out=profiles(G,k,c,repeat)
        for x in elems:
            t=max(d for d in divisors(g) if all(a%gcd(d,m)==0 for a,m in zip(x,G)))
            assert dp[k][x]==out[t],(G,c,repeat,k,x,dp[k][x],out[t])
            count+=1
    return count

def groups(limit):
    def rec(prefix,m,n):
        for a in range(m,limit//n+1,m):
            G=prefix+(a,)
            yield G
            yield from rec(G,a,n*a)
    return (G for a in range(2,limit+1) for G in [(a,)] + list(rec((a,),a,a)))

if __name__=='__main__':
    small=[(2,),(3,),(4,),(6,),(2,2),(2,4),(2,6),(3,6),(2,12),(2,2,2)]
    nlit=sum(literal(G,c,rep,min(12,c*prod(G)-1) if not rep else 12)
             for G in small for rep in [False,True] for c in ([1,2,3] if rep else [2,3]))
    ncmp=0; ng=0
    for G in groups(150):
        ng+=1
        for rep in [False,True]:
            for c in ([1,2,3] if rep else [2,3]):
                for k in range(1,min(60,c*prod(G)-1 if not rep else 60)+1):
                    ncmp+=test_order(G,k,c,rep)
    print('literal element counts:',nlit,'profile pairs:',ncmp,'groups:',ng)
