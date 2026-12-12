from fractions import Fraction as F
from itertools import product
from collections import Counter

def reverse(k):
    K=k*(k+1)
    def go(r, a):
        if r.denominator == 1:
            yield (*a, int(r)-k)
        if k>1:
            for i in range((r-F(K,k-1)).__floor__()+1):
                v=r-i
                yield from go(K*v/(K+v), (*a,i))
    return set(go(F(K), ()))

def brute(k):
    # Independently enumerate all connected words up to exact order bound.
    # Track det(kI-A) and adjugate quadratic form by bordered determinants,
    # and keep the sign of each leading pivot. Integer only.
    found=set()
    def go(d, b, word):
        if len(word)>=k*k+1:return
        # 0: block diagonal
        go(k*d, k*b+d, word+(0,))
        # 1: border by -ones; determinant k*d-b,
        # adjugate quadratic form ((k+2)b+d).
        nd=k*d-b
        if nd<0:return
        w=word+(1,)
        if nd==0:
            a=[]; z=0
            for j in w:
                if j==0:z+=1
                else:a.append(z);z=0
            found.add(tuple(reversed(a)))
        else:
            go(nd, (k+2)*b+d, w)
    go(k,1,(0,))
    return found

def tridiag(k, a):
    K=k*(k+1); d0=1;d1=1
    for i,ai in enumerate(a):
        diag=2*K-ai if i+1<len(a) else K-k-ai
        d2=diag*d1-(K*K*d0 if i>0 else 0)
        if i+1<len(a) and d2<=0:return False
        d0,d1=d1,d2
    return d1==0

for k in range(1,11):
    f=reverse(k)
    assert all(tridiag(k,a) for a in f)
    if k<=5:
        g=brute(k); assert f==g, (k,f-g,g-f)
    print(k,len(f),dict(sorted(Counter(map(len,f)).items())),flush=True)
