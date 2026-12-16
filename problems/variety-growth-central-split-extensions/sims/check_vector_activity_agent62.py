from itertools import product
from functools import lru_cache

@lru_cache(None)
def gauss(n,r,p):
    if r<0 or r>n:return 0
    if r==0:return 1
    return gauss(n-1,r-1,p)+p**r*gauss(n-1,r,p)

def formula(p,d,n):
    if n==1:return 1
    if p==2 and n==2:return 2
    D=B=0
    for r in range(1,min(d,n-1)+1):
        N=(p**(n-r)-1)*gauss(n-1,r-1,p)
        H=p**(n-r-1)*gauss(n-2,r-1,p)
        D+=(n-r)*N-n*H;B+=H
    assert D>=0
    return p**D*(p**(n-1)-n+n*p**B)

def closure(p,d,n):
    A=[(a,b) for a in product(range(p),repeat=d) for b in range(p if any(a) else 1)]
    ix={x:i for i,x in enumerate(A)}
    m=len(A)
    op={}
    for i,j,k in product(range(m),repeat=3):
        a,b=A[i];c,e=A[j];f,g=A[k]
        v=tuple((x-y+z)%p for x,y,z in zip(a,c,f))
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
        assert len(S)<=100

if __name__=='__main__':
    for p,d,n in [(2,1,1),(2,1,2),(2,1,3),(2,2,2),(2,2,3),(2,3,3),(3,1,1),(3,1,2),(3,2,2)]:
        got=closure(p,d,n);want=formula(p,d,n)
        assert got==want,(p,d,n,got,want)
        print(p,d,n,got)
    print('PASS direct term closures')
