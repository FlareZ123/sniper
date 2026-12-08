"""Exact repeated magnitude fixed slope solver, author Agent15."""
from math import gcd,isqrt
from functools import lru_cache
from sympy import divisors
@lru_cache(maxsize=100000)
def div(n): return tuple(int(d) for d in divisors(abs(n)))
def signed_div(n):
    for d in div(n): yield d; yield -d

def solve(a,b,N):
    assert a>0 and b>0 and gcd(a,b)==1 and N%9 in (4,5)
    results=set()
    for t in signed_div(4*N):
        H3=4*N//t-(a**6-b**6)*t*t
        if H3%3: continue
        H=H3//3
        assert H!=0
        for h in div(a*a*t):
            s=a*a*t//h
            for d in signed_div(H):
                e=s-d
                if not e or gcd(d,e)!=1 or H%(d*e):continue
                if d>e:continue
                v=a*a*h*h+H//(d*e)
                if v<0:continue
                k=isqrt(v)
                if k*k!=v:continue
                for k in {k,-k}:
                    C=(-b*b*t,h*d,h*e)
                    X=e*k; Y=-d*k
                    for U in range(C[0]%2,2*a,2):
                        p=X+b*U; q=Y+b*U
                        if (p-a*C[1])%(2*a) or (q-a*C[2])%(2*a):continue
                        B=(U,p//a,q//a)
                        bb=tuple(v for c,u in zip(C,B) for v in ((c+u)//2,(c-u)//2))
                        alpha=(a,-a,b,-b,b,-b)
                        assert sum(z*z*w for z,w in zip(alpha,bb))==0
                        assert sum(z*w*w for z,w in zip(alpha,bb))==0
                        assert sum(w**3 for w in bb)==N
                        results.add(bb)
    return sorted(results)
if __name__=='__main__':
 from sympy import primerange
 for a,b in [(1,3),(1,6),(1,9),(2,3),(4,3)]:
  vals=[N for N in range(1,1001) if N%9 in (4,5)]
  good=[(N,solve(a,b,N)) for N in vals]
  primes=[N for N in primerange(2,1001) if N%9 in (4,5)]
  print((a,b),'good',sum(bool(v) for N,v in good),'/',len(vals),'least',next(((N,v[0]) for N,v in good if v),None),'primes', [N for N,v in good if N in primes and v],flush=True)
