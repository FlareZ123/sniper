from fractions import Fraction as Q
from itertools import product
import random

L = Q(2537,1000)
B = L**2 + 3 - L/2 + L**3/16
W = lambda t: 3 + (3*L/2+3)*t + 3*L*t*t/4
J = (Q(1,2)*(1/W(Q(0))+1/W(Q(1,2))) + sum(1/W(Q(i,64)) for i in range(1,32)))/64
assert B*J < 1
assert Q(13638,10000)**3 < L
assert Q(6279,2500)<L
old=Q(6279,2500)
rec=lambda i:1/(4+old*Q(i,48))
assert (old**2+4)*(Q(1,2)*(rec(0)+rec(48))+sum(rec(i) for i in range(1,48)))/96 < 1
print('Exact cutoff product < 1:',float(B*J))
print('Cube-root lower cutoff:',float(L)**(1/3))

# Small exact checks of third factorial threshold identity on arbitrary finite
# normalized row tables. These are diagnostics, not the proof of asymptotics.
rng=random.Random(80)
for case in range(100):
    n,m=5,4
    v=[[Q(rng.randrange(5),8) for _ in range(m)] for _ in range(n)]
    t3=sum(sum(v[a][z]*v[a][w]*v[a][u] for z,w,u in product(range(m),repeat=3)
               if len({z,w,u})==3) for a in range(n))
    assert t3==sum(sum(row)**3-3*sum(row)*sum(x*x for x in row)+2*sum(x**3 for x in row) for row in v)
    t3pair=0; brute=0
    for a,b in product(range(n),repeat=2):
        if a==b: continue
        h=[min(x,y) for x,y in zip(v[a],v[b])]
        one=sum(x**3 for x in h)
        two=sum(h[z]**2*h[w] for z,w in product(range(m),repeat=2) if z!=w)
        three=sum(h[z]*h[w]*h[u] for z,w,u in product(range(m),repeat=3) if len({z,w,u})==3)
        assert sum(h)**3==one+3*two+three
        brute+=three
    for z,w,u in product(range(m),repeat=3):
        if len({z,w,u})!=3: continue
        for i,j,k in product(range(4),repeat=3):
            d=sum(v[a][z]>Q(i,8) and v[a][w]>Q(j,8) and v[a][u]>Q(k,8) for a in range(n))
            t3pair+=Q(d*(d-1),512)
            assert d*(d-1)>=2*d-2
    assert t3pair==brute
print('100 exact cubic-incidence diagnostics passed')
