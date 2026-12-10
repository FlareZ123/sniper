from itertools import accumulate
from fractions import Fraction
from math import ceil

def rp(p):
    n=sum(p); out=[]
    for a in p:
        n-=a; out.extend(range(n,n+a))
    return out

def cyclic(p):
    f=rp(p); x=0; n=0
    while True:
        x=f[x];n+=1
        if x==0:return n==len(f)

def balanced(p):
    n=sum(p)
    return n%2==0 and n//2 in accumulate(p)

def map_right(p):
    n=sum(p); i=next(i for i,s in enumerate(accumulate(p)) if 2*s>n)
    L,a,R=p[:i],p[i],p[i+1:]
    l,r=sum(L),sum(R)
    assert a>abs(l-r) and l!=r
    if l>r:return map_right(p[::-1])[::-1]
    d=r-l;u=a%d
    return L+((u,) if u else ())+(d-u,)+R

def right_fibers(q,k):
    n=sum(q); i=next(i+1 for i,s in enumerate(accumulate(q)) if 2*s==n)
    U,V=q[:i],q[i:];d=U[-1]
    if k%d==0:yield U[:-1]+(d+k,)+V
    if len(U)>=2:
        r,e=U[-2:];d=r+e
        if k%d==r:yield U[:-2]+(d+k,)+V

def fibers(q,k):
    yield from right_fibers(q,k)
    for p in right_fibers(q[::-1],k):yield p[::-1]

def comps(n):
    if n==0:yield ();return
    for a in range(1,n+1):
        for p in comps(n-a):yield (a,)+p

def grow(p):
    a,b=p[0],p[-1]
    if a>b:yield (2*a-b,)+p[1:-1]+(a,)
    for q in (p,p[::-1]):
        a=q[0]
        if len(q)>1:
            u=q[1];yield (a+2*u,)+q[2:]+(u,)
        yield (2*a,)+q[1:]+(a,)

def check(N=28):
    sets=[set() for _ in range(N+1)];sets[1].add((1,));sets[2].add((1,1))
    for n in range(1,N+1):
        for p in sets[n]:
            for q in grow(p):
                k=sum(q)
                if k<=N:sets[k].add(q)
    for n in range(3,N+1): sets[n]|={p[::-1] for p in sets[n]}
    for n in range(1,min(16,N)+1):
        assert sets[n]=={p for p in comps(n) if cyclic(p)}
    B=[{p for p in S if balanced(p)} for S in sets]
    total=0;maxfiber=0
    for n in range(2,N+1):
        U=sets[n]-B[n];inv=set();nr=0
        for m in range(2,n,2):
            for q in B[m]:
                F=list(fibers(q,n-m));maxfiber=max(maxfiber,len(F));nr+=len(F)
                for p in F:
                    assert p not in inv and sum(p)==n and map_right(p)==q and cyclic(p),(n,q,p)
                    inv.add(p)
        assert inv==U and nr==len(U),(n,len(inv),len(U))
        total+=nr
        print(n,len(sets[n]),len(B[n]),nr)
    print('PASS exact fibers',total,'max fiber',maxfiber)
    K=Fraction(2187,78125);M=79611
    C=1+3*M/K
    print('sharper balanced density constant',C,ceil(C))
if __name__=='__main__':check()
