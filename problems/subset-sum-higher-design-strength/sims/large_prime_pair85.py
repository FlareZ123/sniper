import itertools
from math import gcd
from random import Random

def phi_cyclic(n,k,a,x):
    out=[0]*n
    for t in range(1,k//2+1):
        d=gcd(t,n)
        for i in range(k-2*t+1):
            b=(x-i*a)%n
            if b%d==0:
                m=n//d
                s=(b//d)*pow(t//d,-1,m)%m
                for j in range(d):
                    out[s+j*m]+=1
    return out

def primes(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0: n//=p
        p+=1
    if n>1: yield n

def cyclic_checks():
    count=0
    for n in range(9,102,2):
        ps=list(primes(n))
        for q in ps:
            if n==q: continue
            h=n//q
            for k in range(2,min(q,(n-1)//2+1)):
                for a in range(1,n):
                    for x in range(n):
                        phi=phi_cyclic(n,k,a,x)
                        assert any(phi[s]!=phi[(s+h)%n] for s in range(n)),(n,q,k,a,x)
                        count+=1
    return count

def grid_checks():
    rng=Random(85)
    count=0
    for q in (3,5,7,11,13,17,19,23,29,31):
        for _ in range(100):
            k=rng.randrange(2,q)
            terms=[(rng.randrange(1,k),0,0) for _ in range(rng.randrange(1,80))]
            terms=[(t,rng.randrange(1,k-t+1),rng.randrange(q)) for t,_,_ in terms]
            c=[[sum((t*r+u*s-b)%q==0 for t,u,b in terms) for s in range(q)] for r in range(q)]
            L=len(terms)
            assert all(sum(c[r])==L for r in range(q))
            assert all(sum(c[r][s] for r in range(q))==L for s in range(q))
            assert all(sum(c[r][(r+b)%q] for r in range(q))==L for b in range(q))
            for h in range(q):
                got=sum(c[r][(h-r)%q] for r in range(q))
                want=sum(t!=u for t,u,b in terms)+q*sum(t==u and (t*h-b)%q==0 for t,u,b in terms)
                assert got==want
            count+=1
    return count

def literal_checks():
    rng=Random(851)
    count=0
    for n,q in [(15,5),(21,7),(33,11),(35,7),(39,13),(45,5),(49,7),(55,11),(65,13),(77,11),(99,11)]:
        for _ in range(12):
            k=rng.randrange(2,min(q,(n-3)//2+1))
            a=rng.randrange(1,n); x=rng.randrange(n)
            u=[y for y in range(n) if y not in (0,a)]
            vals=[]
            for y,z in itertools.combinations(u,2):
                dp=[[0]*n for _ in range(k-1)]; dp[0][0]=1
                for w in u:
                    if w==y or w==z: continue
                    for j in range(k-2,0,-1):
                        for b in range(n):
                            dp[j][(b+w)%n]+=dp[j-1][b]
                vals.append(dp[k-2][(x-y-z)%n])
                if len(vals)>1 and vals[-1]!=vals[0]: break
            assert len(set(vals))>1,(n,q,k,a,x)
            count+=1
    return count

if __name__=="__main__":
    print("grid checks",grid_checks())
    print("literal pair comparisons",literal_checks())
    print("cyclic phi parameters",cyclic_checks())
