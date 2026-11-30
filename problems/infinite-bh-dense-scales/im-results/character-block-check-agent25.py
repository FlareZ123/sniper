from itertools import combinations_with_replacement, product
from math import comb

p, h, a = 11, 3, 2
beta = (5, 1)
def mul(x, y):
    return ((x[0]*y[0]+a*x[1]*y[1])%p, (x[0]*y[1]+x[1]*y[0])%p)
def power(x, n):
    z = (1, 0)
    while n:
        if n % 2:
            z = mul(z, x)
        x = mul(x, x)
        n //= 2
    return z
assert pow(a,(p-1)//2,p)==p-1
def coeff(z):
    v=z[1]*pow(beta[1],-1,p)%p
    return ((z[0]-v*beta[0])%p,v)
old=[(0,0),(1,0),(0,1)]
sums={(sum(x[0] for x in t),sum(x[1] for x in t))
      for r in (1,2,3) for t in combinations_with_replacement(old,r)}-{(0,0)}
inv=pow(h,-1,p)
for x,y in sums:
    f=((x+y*beta[0])*inv%p,y*beta[1]*inv%p)
    assert power(f,(p*p-1)//2)==(1,0)
B=h*p
new=[]
for z in product(range(p),repeat=2):
    if power(z,(p*p-1)//2)!=(p-1,0):
        continue
    digs=[coeff(power(z,j)) for j in (1,2,3)]
    new.append(tuple(digs[0][k]*B**2+digs[1][k]*B+digs[2][k] for k in (0,1)))
marks=old+new
assert len(marks)==len(set(marks))==63
seen=set()
for tup in combinations_with_replacement(marks,h):
    s=tuple(sum(x[k] for x in tup) for k in (0,1))
    assert s not in seen
    seen.add(s)
assert len(seen)==comb(len(marks)+h-1,h)==43680
print("PASS",len(marks),len(seen))
