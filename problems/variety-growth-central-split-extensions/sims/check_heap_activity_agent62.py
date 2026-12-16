from itertools import product
from functools import lru_cache

@lru_cache(None)
def gauss(n,r,q):
    if r<0 or r>n:return 0
    if r==0:return 1
    return gauss(n-1,r-1,q)+q**r*gauss(n-1,r,q)

def formula(q,p,d,n):
    if n==1:return 1
    if q==p==2 and n==2:return 2
    D=B=0
    for r in range(1,min(d,n-1)+1):
        N=(q**(n-r)-1)*gauss(n-1,r-1,q)
        H=q**(n-r-1)*gauss(n-2,r-1,q)
        D+=(n-(r if p==q else 0))*N-n*H;B+=H
    assert D>=0
    return p**(D+(n-1 if p!=q else 0))*(q**(n-1)-n+n*p**B)

def heap_closure(q,p,d,n,limit=100):
    A=[(a,b) for a in product(range(q),repeat=d) for b in range(p if any(a) else 1)]
    ix={x:i for i,x in enumerate(A)}
    m=len(A)
    op={}
    for i,j,k in product(range(m),repeat=3):
        a,b=A[i];c,e=A[j];f,g=A[k]
        v=tuple((x-y+z)%q for x,y,z in zip(a,c,f))
        op[i,j,k]=ix[v,(b-e+g)%p if any(v) else 0]
    T=list(product(range(m),repeat=n))
    S={bytes(t[i] for t in T) for i in range(n)}
    done=set()
    while True:
        old=list(S); new=set()
        for f,g,h in product(old,repeat=3):
            if (f,g,h) in done:continue
            done.add((f,g,h))
            new.add(bytes(op[i,j,k] for i,j,k in zip(f,g,h)))
        if new<=S:return len(S)
        S.update(new)
        if len(S)>limit: raise RuntimeError(f'closure above limit {len(S)}')

if __name__=='__main__':
    cases=[(2,2,1,1),(2,2,1,2),(2,2,1,3),(2,2,2,2),(2,2,2,3),(2,2,3,3),(3,3,1,1),(3,3,1,2),(3,3,2,2),(2,3,1,2),(2,3,2,2),(3,2,1,2),(3,2,2,2)]
    for q,p,d,n in cases:
        got=heap_closure(q,p,d,n);want=formula(q,p,d,n)
        assert got==want,(q,p,d,n,got,want)
        print(q,p,d,n,got)
    print('PASS literal closures')
