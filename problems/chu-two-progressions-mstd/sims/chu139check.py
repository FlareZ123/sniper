from itertools import product
from math import gcd
from random import Random

def check(a,b,w,D,r,s,i0,j0,t):
    n=b*w+r;m=a*(w+D)+s;L=a*b;c=t*L+a*i0-b*j0
    d=2*c+b*m-a*n
    if not(c<=a*n and c+b*m>=0 and d>0):return False
    u=int(i0>r);v=int(j0>s);B=t+u;H=t-v+D
    C={c-a*i+b*j for i in range(n+1) for j in range(m+1)}
    U={a*i for i in range(-n,n+1)};V={b*j for j in range(-m,m+1)}
    M=(C-{-x for x in C})-U-V
    N=(U & {x+d for x in V})-C
    loss=(U&V)-C
    assert len(loss)==B
    K=(a-1)*(b-1)
    lower=K*min(2*w-1,B+H-2)+a-1+(b-1 if H>=2 else b-1-max(0,r-i0))
    assert len(M)>=lower,(a,b,w,D,r,s,i0,j0,t,len(M),lower)
    assert lower>B
    return True

count=0
for a,b in product(range(2,5),repeat=2):
    if gcd(a,b)!=1:continue
    for w,D,r,s,i0,j0,t in product(range(1,5),range(3),range(b),range(a),range(b),range(a),range(2,5)):
        count+=check(a,b,w,D,r,s,i0,j0,t)
print('exact small accepted parameter cases:',count)
rng=Random(139)
count=0
for _ in range(5000):
    a,b=rng.randrange(2,14),rng.randrange(2,14)
    if gcd(a,b)!=1:continue
    w,D=rng.randrange(1,12),rng.randrange(5)
    count+=check(a,b,w,D,rng.randrange(b),rng.randrange(a),rng.randrange(b),rng.randrange(a),rng.randrange(2,w+2))
print('seeded larger accepted parameter cases:',count)
