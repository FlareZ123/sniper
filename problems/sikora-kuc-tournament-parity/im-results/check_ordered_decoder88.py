"""Exact transfer vs direct word enumeration; periodic-potential checks."""
from itertools import product
import random

def parity(x): return x.bit_count() & 1

def rows(B):
    q=len(B)
    return [sum((1^B[c][d]^B[d][c])<<d for d in range(q)) for c in range(q)]

def offsets(B,e,p):
    return [p^parity(sum(B[c][d]<<d for d in range(len(B))) & (e^(1<<c))) for c in range(len(B))]

def potential(A,a,u):
    q=len(A)
    return (sum((1-2*a[c]) for c in range(q) if u>>c&1)+2*sum((A[c]>>d)&1 for c in range(q) for d in range(c+1,q) if (u>>c&1) and (u>>d&1)))%4

def direct(B,w,m):
    total=0
    for seq in product(range(len(w)), repeat=m):
        ds=[0]*m
        weight=1
        for i,c in enumerate(seq):
            weight*=w[c]
            for j in range(i+1,m):
                b=B[c][seq[j]]; ds[i]^=b; ds[j]^=1^b
        if all(d==((m-1)//2)%2 for d in ds): total+=weight
    return total

def transfer(B,w,m):
    q=len(w); A=rows(B); p=((m-1)//2)%2
    total=0
    for e in range(1<<q):
        if not parity(e):continue
        a=offsets(B,e,p)
        assert potential(A,a,e)==m%4
        vals=[0]*(1<<q); vals[0]=1
        for u in range(1<<q):
            for c in range(q):
                sign=1-2*(a[c]^parity(A[c]&u))
                assert (potential(A,a,u^(1<<c))-potential(A,a,u))%4==sign%4
        for _ in range(m):
            new=[0]*(1<<q)
            for u,v in enumerate(vals):
                if v:
                    for c in range(q):
                        if not (a[c]^parity(A[c]&u)):
                            new[u^(1<<c)]+=v*w[c]
            vals=new
        total+=vals[e]
    return total

if __name__=='__main__':
    rng=random.Random(88)
    checked=0
    for q in range(1,5):
        for _ in range(45):
            B=[[rng.randrange(2) for _ in range(q)] for _ in range(q)]
            w=[rng.randrange(1,6) for _ in range(q)]
            for m in (1,3,5,7):
                a=direct(B,w,m); b=transfer(B,w,m)
                assert a==b,(B,w,m,a,b)
                checked+=1
    print('Exact word/transfer and mod-4 potential checks:',checked)
