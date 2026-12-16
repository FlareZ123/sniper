from math import isqrt, gcd
from functools import lru_cache

@lru_cache(None)
def factor(n):
    out={}; p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1; n//=p
        p+=1 if p==2 else 2
    if n>1: out[n]=1
    return out

def divisors(n):
    ds=[1]
    for p,e in factor(n).items():
        ds=[d*p**j for d in ds for j in range(e+1)]
    return ds

def mu(n):
    f=factor(n)
    return 0 if any(e>1 for e in f.values()) else (-1)**len(f)

def orders(t):
    q=2**(t+2)
    out={}
    for u in range(1,isqrt(q-1)+1,2):
        m=q-u*u
        vls=[1]
        for p,e in factor(m).items():
            vls=[v*p**j for v in vls for j in range(e//2+1)]
        for v in vls:
            d=m//(v*v)
            assert d%8==7
            assert d not in out,(t,d,u,v,out[d])
            out[d]=(u,v)
    return out

def reduced_forms(m):
    for a in range(1,isqrt(m//3)+1):
        for b in range(-a,a+1):
            if b%2==0 or (b*b+m)%(4*a): continue
            c=(b*b+m)//(4*a)
            if a>c or gcd(gcd(a,b),c)!=1: continue
            if (abs(b)==a or a==c) and b<0: continue
            yield a,b,c

def main():
    old={}
    for t in range(1,17):
        cur=orders(t)
        born=set(cur).difference(*[old[a] for a in divisors(t) if a<t])
        old[t]=set(cur)
        total=sum(1 for m in born for _ in reduced_forms(m))
        target=sum(mu(t//a)*2**a for a in divisors(t)) if t>1 else 1
        assert total==target,(t,total,target)
        rank1=[m for m in born if len(factor(m))==2]
        principal=[m for m in rank1 if all(p%8 in (1,7) for p in factor(m))]
        nonprincipal=set(rank1)-set(principal)
        if t%2==0:
            for m in born:
                h=sum(1 for _ in reduced_forms(m))
                assert h%t==0
                assert (h//t)%2==(m in nonprincipal),(t,m,h, factor(m))
            assert len(nonprincipal)%2==(target//t)%2
        print(t,len(born),total,len(rank1),len(nonprincipal),len(principal),flush=True)
if __name__=='__main__':main()
