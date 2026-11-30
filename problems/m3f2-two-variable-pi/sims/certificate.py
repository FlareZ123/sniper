# Python 3 standard library; exact certificate for TheoremDB P2746.
from itertools import product
I=273

def mul(a,b):
    z=0
    for i in range(3):
        for j in range(3):
            bit=0
            for k in range(3): bit ^= (a>>(3*i+k))&(b>>(3*k+j))&1
            z|=bit<<(3*i+j)
    return z

def words(a,b,d):
    vals=[0,I]
    for j in range(2,1<<(d+1)):
        vals.append(mul(vals[j//2], b if j&1 else a))
    return vals

def row(a,b,k,d=6):
    return sum(((v>>k)&1)<<j for j,v in enumerate(words(a,b,d)[1:]))

points=[
  (0, 0, 0), (0, 1, 0), (0, 2, 1), (0, 10, 0), (0, 11, 0), (0, 11, 1), (0, 12, 5), (1, 0, 0),
  (1, 1, 0), (1, 2, 1), (1, 3, 1), (1, 8, 3), (1, 9, 3), (1, 10, 0), (1, 10, 1), (1, 10, 3),
  (1, 10, 4), (1, 11, 0), (1, 11, 1), (1, 11, 3), (1, 11, 4), (1, 12, 5), (1, 13, 5), (1, 18, 1),
  (1, 19, 1), (1, 24, 3), (1, 25, 3), (1, 26, 0), (1, 26, 1), (1, 26, 3), (1, 26, 4), (1, 27, 0),
  (1, 27, 4), (1, 28, 5), (1, 29, 5), (1, 30, 2), (1, 30, 5), (1, 34, 2), (1, 35, 2), (1, 42, 5),
  (1, 82, 7), (1, 86, 1), (1, 90, 6), (1, 90, 7), (1, 96, 3), (1, 97, 3), (1, 98, 0), (1, 162, 1),
  (1, 168, 3), (2, 0, 1), (2, 1, 1), (2, 8, 0), (2, 8, 1), (2, 8, 3), (2, 8, 4), (2, 9, 0),
  (2, 9, 1), (2, 9, 3), (2, 9, 4), (2, 10, 0), (2, 10, 1), (2, 10, 3), (2, 10, 4), (2, 11, 0),
  (2, 11, 1), (2, 12, 2), (2, 12, 5), (2, 13, 2), (2, 16, 1), (2, 17, 1), (2, 32, 2), (2, 64, 7),
  (2, 80, 7), (2, 88, 7), (10, 0, 0), (10, 1, 0), (10, 1, 1), (10, 1, 3), (10, 1, 4), (10, 2, 0),
  (10, 2, 1), (10, 2, 3), (10, 2, 4), (10, 3, 0), (10, 4, 2), (10, 5, 2), (10, 5, 5), (10, 6, 2),
  (10, 6, 5), (10, 9, 0), (10, 10, 0), (10, 11, 1), (10, 11, 3), (10, 11, 4), (10, 12, 2), (10, 12, 5),
  (10, 20, 2), (10, 64, 6), (10, 65, 6), (10, 65, 7), (10, 66, 7), (10, 67, 6), (10, 68, 0), (10, 68, 1),
  (10, 68, 2), (10, 68, 3), (10, 68, 5), (10, 68, 8), (10, 70, 0), (11, 0, 0), (11, 0, 1), (11, 1, 0),
  (11, 1, 1), (11, 1, 3), (11, 1, 4), (11, 2, 0), (11, 2, 1), (11, 2, 4), (11, 4, 2), (11, 4, 5),
  (11, 5, 2), (11, 5, 5), (11, 64, 6), (11, 65, 6), (12, 0, 5), (12, 2, 5), (85, 2, 1)]
assert len(points)==127
R=[row(*p) for p in points]
piv={}
for i,z in enumerate(R):
    c=1<<i
    while z:
        j=z.bit_length()-1
        if j not in piv:
            piv[j]=(z,c);break
        r,x=piv[j];z^=r;c^=x
assert len(piv)==127
cert=[]
for j in range(127):
    z,c=piv[j]
    for k in range(j):
        if z>>k&1:
            z^=1<<k;c^=cert[k]
    assert z==1<<j
    cert.append(c)
for j,c in enumerate(cert):
    z=0
    for i,r in enumerate(R):
        if c>>i&1:z^=r
    assert z==1<<j
print('127 independent evaluation rows; inverse certificate verified')

# Check the formal free-algebra expansion of the commutator identity.
def add(*xs):
    s=set()
    for x in xs:s.symmetric_difference_update(x)
    return s
def pmul(x,y):
    s=set()
    for a in x:
        for b in y:s.symmetric_difference_update({a+b})
    return s
def comm(x,y):return add(pmul(x,y),pmul(y,x))
Y={'Y'}
a,b,c,d=[comm({'X'*k},Y) for k in range(1,5)]
F=add(comm(add(c,d),a),comm(c,b))
assert len(F)==18 and max(map(len,F))==7
print('nonzero support:', sorted(F,key=lambda w:(len(w),w)))
# Evaluate the explicit polynomial on all 512^2 ordered pairs.
# Multiplication table is derived from the direct coordinate formula.
M=[tuple(mul(a,b) for b in range(512)) for a in range(512)]
# Share prefix computations; retain only the necessary word prefixes.
prefixes=sorted({w[:k] for w in F for k in range(len(w)+1)},key=lambda w:(len(w),w))
idx={w:i for i,w in enumerate(prefixes)}
steps=[(idx[w[:-1]], w[-1]=='Y') for w in prefixes[1:]]
outputs=[idx[w] for w in F]
for a,b in product(range(512),repeat=2):
    v=[I]
    for j,isY in steps:v.append(M[v[j]][b if isY else a])
    z=0
    for j in outputs:z^=v[j]
    assert z==0
print('all 262144 ordered matrix pairs verified')
