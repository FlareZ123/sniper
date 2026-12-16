"""Independent polynomial/rank verification of all quartic quotient finalists."""
from itertools import product
import sys

Q = 3**8
MOD = (2,0,0,1,0,0,0,0)  # X^8+X^3+2

def digits(a, n=8):
    return [(a//3**i)%3 for i in range(n)]

def encode(d):
    return sum((x%3)*3**i for i,x in enumerate(d))

def add(a,b):
    return encode(x+y for x,y in zip(digits(a),digits(b)))

def sub(a,b):
    return encode(x-y for x,y in zip(digits(a),digits(b)))

def mul(a,b):
    x,y=digits(a),digits(b)
    t=[0]*15
    for i,xi in enumerate(x):
        for j,yj in enumerate(y):
            t[i+j]=(t[i+j]+xi*yj)%3
    for k in range(14,7,-1):
        for j,c in enumerate(MOD):
            t[k-8+j]=(t[k-8+j]-t[k]*c)%3
    return encode(t[:8])

def power(a,k):
    y=1
    while k:
        if k&1: y=mul(y,a)
        a=mul(a,a);k//=2
    return y

def rank(xs):
    basis={}
    for x in xs:
        v=digits(x)
        for j in range(8):
            if not v[j]: continue
            if j not in basis:
                basis[j]=[(v[j]*t)%3 for t in v]
                break
            t=v[j]
            v=[(a-t*b)%3 for a,b in zip(v,basis[j])]
    return len(basis)

def det(a,b):
    return sub(mul(a[0],b[1]),mul(a[1],b[0]))

def comb(cols, coeff):
    u=(0,0)
    for (x,y),c in zip(cols,coeff):
        u=(add(u[0],mul(c,x)),add(u[1],mul(c,y)))
    return u

def check(cols,u,r):
    return rank([z for v in cols for d in [det(u,v)] for z in [d,mul(r,d)]])

def norm_dirs(n):
    for a in product(range(3),repeat=n):
        if any(a) and next(x for x in a if x)==1:
            yield a

rows=[]
for line in open(sys.argv[1]):
    if line.startswith('FINALIST '):
        vals=list(map(int,line.split()[1:]))
        assert len(vals)==17
        rows.append(vals)
assert len(rows)==len({r[0] for r in rows})==24
# Direct independently computed field cycle.
x=1;seen=set()
for i in range(Q-1):
    assert x and x not in seen;seen.add(x);x=mul(x,3)
assert x==1
E=sorted([0]+[power(3,82*i) for i in range(80)])
core=outside=bad=0;badcounts=[]
for job,p0,p1,p2,om,r,x5,y5,fail,*flat in sorted(rows):
    sb=list(zip(flat[::2],flat[1::2]));cols=sb+[(x5,y5)]
    assert power(r,81)==r and power(r,9)!=r and power(om,81)!=om
    assert power(x5,81)!=x5
    h=next(i for i,c in enumerate((p0,p1,p2)) if c)
    i,j=[i for i in range(3) if i!=h]
    def sx(x):
        a=0
        for k,c in enumerate((p0,p1,p2)):
            a=add(a,mul(c,power(x,3**k)))
        return a,add(power(x,3**i),mul(om,power(x,3**j)))
    assert sb==[sx(power(3,82*k)) for k in range(4)]
    assert len({sx(x)[0] for x in E})==81
    for a in norm_dirs(4):
        u=comb(sb,a);assert check(cols,u,r)==8;core+=1
    nbad=0
    for x in E:
        u=comb([cols[-1],sx(x)],[1,1]); rr=check(cols,u,r)
        outside+=1;nbad+=rr!=8
        if x==fail: assert rr<8
    assert nbad>0;bad+=nbad;badcounts.append(nbad)
print('PASS',len(rows),'finalists;',core,'core and',outside,'outside directions;',bad,'deficient outside directions; per finalist',badcounts)
