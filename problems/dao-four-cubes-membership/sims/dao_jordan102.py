"""Finite diagnostics for the exact Jordan-block proof; not an exhaustive theorem check."""
from math import comb

def mul(p, q, L):
    out = {}
    for (i, j), a in p.items():
        for (k, h), b in q.items():
            if i+k < 3 and j+h < L:
                key = (i+k, j+h)
                out[key] = out.get(key, 0) + a*b
    return {k:v for k,v in out.items() if v}

def block(a,b,j,L):
    q, rho = divmod(2*a,b)
    c=(a+b-1)//b
    n=(3*a-rho+b-1)//b
    assert n==q+c and q>=2*c-2 and L<=3*j+2
    target = {(2,j+q):(-1)**q} if j+q<L else {}
    if not target:
        return
    p = {(k,n-k):(-1)**(n-k)*comb(n,k)
         for k in range(min(n,2)+1) if n-k<L}
    if j>=c:
        m={(2,j-c):1}
        coefficient=(-1)**n
    else:
        assert j==c-1 and L<=n+1
        if L<=n:
            m={(1,0):1}
            coefficient=n*(-1)**(n-1)
        else:
            m={(1,0):n,(0,1):1}
            coefficient=n*(n+1)//2*(-1)**(n-1)
    product=mul(m,p,L)
    assert product=={(2,j+q):coefficient}, (a,b,j,L,product)
    assert coefficient

if __name__=='__main__':
    count=0
    for a in range(1,21):
        for b in range(1,21):
            for j in range(15):
                for L in range(j+1,3*j+3):
                    block(a,b,j,L)
                    count+=1
    print(f'{count} exact integer block cases passed')
