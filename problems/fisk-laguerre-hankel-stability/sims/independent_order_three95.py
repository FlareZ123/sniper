"""Independent exact reconstruction of Fisk order-3 arithmetic certificates."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import permutations
from collections import defaultdict

def kernel(x):
    z=x**4
    return z*(3-z)/(1+z)**3

min_margin=None; boxes=0; max_j=0
for ib in range(10,100):
    for idb in range(45,65):
        bl,bu=F(ib,100),F(ib+1,100)
        dl,du=F(idb,100),F(idb+1,100)
        j=0; lower=F(0)
        while bu*(1+F(5,4)*j*du) <= F(13,10):
            lower += min(kernel(bl*(1+j*dl)), kernel(bu*(1+F(5,4)*j*du)))
            j+=1
        max_j=max(max_j,j-1)
        margin=lower-F(67,1000)/(bl*dl)-F(7,125)
        assert margin>0, (ib,idb,margin)
        if min_margin is None or margin<min_margin[0]:min_margin=(margin,ib,idb)
        boxes+=1
assert min_margin[0]>F(436,10000)
print('all',boxes,'parameter rectangles, largest included root index',max_j+1,'minimum margin >',float(min_margin[0]),'at',min_margin[1:])

step=F(1,2000)
lo_int=sum(step*min(kernel(i*step),kernel((i+1)*step)) for i in range(600,2100))
assert lo_int>F(179,1000)
step=F(1,400)
hi_int=sum(step*(F(7,125) if 664<=i<666 else max(F(0),-kernel(i*step),-kernel((i+1)*step))) for i in range(520,3200))+F(1,1536)
assert hi_int<F(67,1000)
print('independent Riemann bounds:',float(lo_int),float(hi_int))

def prod(*args):
    out={0:1}
    for a in args:
        v=defaultdict(int)
        for i,x in out.items():
            for j,y in a.items():v[i+j]+=x*y
        out=v
    return out

def der(a):return {i-1:i*x for i,x in a.items() if i>0}

def combine(terms):
    out=defaultdict(int)
    for c,shift,p in terms:
        for i,x in p.items():out[i+shift]+=c*x
    return out

def modulus(N):
    r=[factorial(N)*comb(N+2,N-k)//factorial(k) for k in range(N+1)]
    return {k:sum((-1)**(j+k)*r[j]*r[2*k-j] for j in range(max(0,2*k-N),min(N,2*k)+1)) for k in range(N+1)}

for N in range(1,50):
    p=modulus(N);d=der(p);dd=der(d);ddd=der(dd)
    assert all(v>0 for v in p.values())
    D=combine([(1,0,prod(p,p,d)),(5,1,prod(p,p,dd)),(-5,1,prod(p,d,d)),(2,2,prod(p,p,ddd)),(-6,2,prod(p,d,dd)),(4,2,prod(d,d,d))])
    assert D[0]>0 and all(v<=0 for i,v in D.items() if i>0) and any(v<0 for i,v in D.items() if i>0),N
print('all 49 finite exceptional degrees: independent expanded derivative certificate PASS')

def ordinary(n):return {k:F(comb(n,k),factorial(k)) for k in range(n+1)}
def sign(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def det3(a):return combine((sign(p),0,prod(*(a[i][p[i]] for i in range(3)))) for p in permutations(range(3)))
for n in range(10):
    N=n+1
    r={k:factorial(N)*comb(N+2,N-k)//factorial(k) for k in range(N+1)}
    d=der(r);dd=der(d);ddd=der(dd)
    numer=combine([(2,0,prod(r,r,dd)),(-2,0,prod(r,d,d)),(1,1,prod(r,r,ddd)),(-3,1,prod(r,d,dd)),(2,1,prod(d,d,d))])
    actual=det3([[ordinary(n+i+j) for j in range(3)] for i in range(3)])
    den=N*(N+2)*factorial(n+2)*factorial(n+3)*factorial(n+4)
    expected={i+6:F(v,den) for i,v in numer.items()}
    assert all(actual.get(i,0)==expected.get(i,0) for i in set(actual)|set(expected)),n
print('direct determinant versus logarithmic-derivative numerator for n=0..9 PASS')
