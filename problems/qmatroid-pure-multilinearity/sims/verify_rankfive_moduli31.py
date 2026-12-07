"""Independent exact check: no monic factor of degree <=3 for the four moduli."""
from itertools import product
MODULI = {2:[1,1,1,0,1,0,1],3:[1,0,2,0,1,0,1],4:[2,1,0,0,1,0,1],5:[2,0,0,0,1,0,1]}

def add(a,b,q):
    return a^b if q==4 else (a+b)%q

def neg(a,q):
    return a if q==4 else (-a)%q

def mul(a,b,q):
    if q!=4: return a*b%q
    z=0
    for _ in range(2):
        if b&1: z^=a
        b>>=1; a<<=1
        if a&4: a^=7
    return z

def remainder(f,g,q):
    f=f[:]; d=len(g)-1
    for k in range(len(f)-1,d-1,-1):
        c=f[k]
        for j in range(d+1):
            f[k-d+j]=add(f[k-d+j],neg(mul(c,g[j],q),q),q)
    return f[:d]

for q,f in MODULI.items():
    assert f[-1]==1 and f[4]!=0
    count=0
    for d in range(1,4):
        for a in product(range(q),repeat=d):
            count+=1
            assert any(remainder(f,list(a)+[1],q)), (q,f,a)
    print(f'q={q}: {count} monic divisors degree 1..3, none divide; coefficient T^4={f[4]}; PASS')
