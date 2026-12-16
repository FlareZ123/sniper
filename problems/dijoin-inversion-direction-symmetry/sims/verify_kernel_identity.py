"""Finite diagnostics for the kernel identity in the symmetry proof."""
from itertools import product
import random

def rank(xs):
    p={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in p:x^=p[h]
            else:p[h]=x;break
    return len(p)

def mul(M,x):return sum(((r&x).bit_count()%2)<<i for i,r in enumerate(M))
def sym(bits,n):
    M=[0]*n
    z=0
    for i in range(n):
        for j in range(i,n):
            b=bits>>z&1;z+=1
            if b:M[i]|=1<<j;M[j]|=1<<i
    return M

def inverse(M):
    n=len(M);rows=[r|(1<<(i+n)) for i,r in enumerate(M)]
    for i in range(n):
        j=next(j for j in range(i,n) if rows[j]>>i&1)
        rows[i],rows[j]=rows[j],rows[i]
        for j in range(n):
            if i!=j and rows[j]>>i&1:rows[j]^=rows[i]
    return [x>>n for x in rows]

def check(A,D):
    n=len(A);mask=(1<<n)-1;Ai=inverse(A)
    M=[a|1<<(i+n) for i,a in enumerate(A)]+[(a<<n)|1<<i for i,a in enumerate(Ai)]
    J=lambda x:(x>>n)|((x&mask)<<n)
    om=lambda x,y:(x&J(y)).bit_count()%2
    B=[J(mul(D,1<<i)) for i in range(2*n)]
    # Full span lookup (diagnostic for small dimensions only).
    W={0:0}
    for i,b in enumerate(B):
        if b not in W:
            W.update({y^b:x^(1<<i) for y,x in list(W.items())})
    d=rank(B)
    U=[y for y in W if (y>>n)==mul(A,y&mask)]
    t=rank(U)
    # Using all vectors, not just a basis, leaves the bilinear-form rank unchanged.
    hs=[]
    for u in U:
        hs.append(sum(om(u,W[y]^(y&~mask))<<i for i,y in enumerate(U)))
    r=rank(hs)
    for u,y in product(U,repeat=2):
        assert om(u,W[y]^(y&~mask))^om(y,W[u]^(u&~mask))==om(u,y)
    assert 2*n-rank([m^e for m,e in zip(M,D)])==n-d+2*t-r,(A,D,n,d,t,r)

if __name__=='__main__':
    count=0
    for n in (1,2):
        for a in range(1<<(n*(n+1)//2)):
            A=sym(a,n)
            if rank(A)!=n:continue
            for d in range(1<<(n*(2*n+1))):
                check(A,sym(d,2*n));count+=1
    print('exhaustive n=1,2 cases:',count)
    rng=random.Random(4343)
    for n,N in ((3,5000),(4,2000),(5,1000),(6,200)):
        for _ in range(N):
            while True:
                A=sym(rng.getrandbits(n*(n+1)//2),n)
                if rank(A)==n:break
            D=sym(rng.getrandbits(n*(2*n+1)),2*n)
            check(A,D)
        print('random n=',n,'cases=',N)
