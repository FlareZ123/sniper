from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations
from math import comb, factorial

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def U(p,e,d):return factorial(p)*C(p-e,d)

@lru_cache(None)
def B(n,s,e,d):
    a=[F((-1)**i*C(n+s,n-i),factorial(i)) for i in range(n+1)]
    return sum(a[i]*a[j]*U(i+j+s,e,d) for i in range(n+1) for j in range(n+1))/F(factorial(n+s),factorial(n))

# Compute all polynomial-part coefficients independently from paired monomials.
def part(a,b,e,d):
    if a>=e:return C(a-e,d-b-1)
    h=e-a
    if d>b+1-h:return 0
    return (-1)**(b+1-h-d)*C(b-d,h-1)

def coeff(n,a):
    j=a//2
    return C(n,j)*C(n,j+(a%2))

cnt=0
for n in range(13):
    for e in range(1,11):
        for d in range(0,2*n+3):
            o=B(n,1,e,d)-B(n,0,e,d)
            v=B(n+1,0,e,d)-B(n,1,e,d)
            O=sum(coeff(n,a)*part(a,2*n-a,e,d) for a in range(2*n+1))
            E=sum(coeff(n,a)*(part(a+1,2*n-a,e,d)+part(a,2*n-a+1,e,d)) for a in range(2*n+1))
            assert (O,E)==(o,v),(n,e,d,O,E,o,v)
            if d>=e:assert min(o,v)>=0
            if d==e-1:
                assert o>=0 and v==-o
                if n:assert o>=B(n-1,1,e,d)-B(n-1,0,e,d)
            cnt+=1
print('Dilation and sign checks:',cnt,flush=True)

cnt=0
for e in range(2,31):
    for d in range(e-1):
        s=e-d-1;i=d+1;v=e+d
        # All lower Laguerre norms have zero derivative by degree.
        derivative=B(i,s,e,d)
        assert derivative==C(v,d)*(d+1-e)<0,(e,d,derivative)
        cnt+=1
print('Sharp negative witness checks:',cnt,flush=True)

cnt=0
for m in range(1,4):
    for r in combinations(range(6),m):
        for c in combinations(range(6),m):
            for e in range(1,5):
                d=e-1
                value=0
                for perm in permutations(range(m)):
                    sign=(-1)**sum(perm[i]>perm[j] for i in range(m) for j in range(i+1,m))
                    ns=[r[i]+c[perm[i]] for i in range(m)]
                    for i,p in enumerate(ns):
                        t=U(p,e,d)
                        for j,q in enumerate(ns):
                            if j!=i:t*=factorial(q)
                        value+=sign*t
                assert value>=0,(r,c,e,d,value)
                cnt+=1
print('Boundary minor checks:',cnt,flush=True)
