"""Independent literal polynomial determinant and all field-rank checks for A87.
No external libraries. Basis enumeration by all independent triples then set spans,
not RREF enumeration. Irreducibility by gcd with successive Frobenius powers.
"""
from itertools import combinations

def mul(x,y):
    z=0
    while y:
        if y&1:z^=x
        x<<=1;y>>=1
    return z

def rem(x,p):
    while x.bit_length()>=p.bit_length():x^=p<<(x.bit_length()-p.bit_length())
    return x

def gcd(x,y):
    while y:x,y=y,rem(x,y)
    return x

def irreducible(p):
    m=p.bit_length()-1
    a=2
    for k in range(1,m+1):
        a=rem(mul(a,a),p)
        if k<=m//2 and gcd(a^2,p)!=1:return False
    return a==2

def add(*v):
    return tuple(__import__('functools').reduce(int.__xor__,xs,0) for xs in zip(*v))

def det(a,b,c):
    v=0
    for i,j,k in [(0,1,2),(0,2,1),(1,0,2),(1,2,0),(2,0,1),(2,1,0)]:
        v^=mul(mul(a[i],b[j]),c[k])
    return v

def vectors(t):
    c1,c2,d1,d2=t
    cols=[(1,0,0),(0,1,0),(2,4,0),(0,0,1),(c1,c2,2),(d1,d2,4)]
    return [(0,0,0)]+[add(*(cols[j] for j in range(6) if x>>j&1)) for x in range(1,64)]

spaces={}
for a,b,c in combinations(range(1,64),3):
    if c==a^b:continue
    s=tuple(sorted((a,b,c,a^b,a^c,b^c,a^b^c)))
    spaces.setdefault(s,(a,b,c))
assert len(spaces)==1395
X=tuple(range(1,8))
base=(8,112,112,72)
for t,mod in [(base,None),(base,131),((143,194,34,168),283),(base,515),(base,1033),(base,2053),(base,4105)]:
    v=vectors(t);z=[];deg=0;ds=[]
    for S,(a,b,c) in spaces.items():
        d=det(v[a],v[b],v[c]);deg=max(deg,d.bit_length()-1)
        ds.append(d)
        if not (rem(d,mod) if mod else d):z.append(S)
    assert z==[X]
    if mod:assert irreducible(mod)
    else:assert deg<=12
    print('mod',mod,'degree',deg,'zero',z,'distinct dets',len(set(ds)))
print('PASS: independent literal polynomial and six field patterns, 1395 spaces each')
