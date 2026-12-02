from math import comb
from itertools import product
import random

def T(n): return n*(n+1)//2

def C(m,j):
    q,e=divmod(m-j,j)
    return 1+(j-e)*T(q)+e*T(q+1)

def H(r): return 3*C(r,2)+C(r,3)-3

def check(a,x,s):
    t=len(a); m=s+t; r=s+sum(a); c=t+sum(x)
    u=list(map(T,a)); d=[v+w for v,w in zip(x,u)]
    assert all(v<r-w for v,w in zip(d,a))
    coeff=[0]*(t+1);coeff[0]=1
    for v in d:
        for j in range(t,0,-1):coeff[j]+=v*coeff[j-1]
    L=sum(T(v)+(v+1)*w-(aa==2) for v,w,aa in zip(x,u,a))+1+2*T(m-1)+sum(C(m,j)*coeff[j] for j in range(1,t+1))
    F=T(c)+c+1+(c+2)*T(r-1)-(r==3)
    target=H(r)+(r==3)+sum((r-aa)*v for aa,v in zip(a,x))
    assert L-F>=target,(a,x,s,L-F,target)
    return L-F-target

n=0;eq=0
for t in range(3,7):
    for s in range(7):
        for a in product(range(1,5),repeat=t):
            r=s+sum(a)
            if not all(T(aa)<r-aa for aa in a):continue
            for x in ([0]*t,[r-aa-T(aa)-1 for aa in a],[min(1,r-aa-T(aa)-1) for aa in a]):
                diff=check(a,x,s);n+=1;eq+=diff==0
rng=random.Random(27)
for _ in range(100000):
    t=rng.randint(3,12);s=rng.randrange(100);a=[rng.randint(1,20) for _ in range(t)];r=s+sum(a)
    if not all(T(aa)<r-aa for aa in a):continue
    x=[rng.randrange(r-aa-T(aa)) for aa in a]
    diff=check(a,x,s);n+=1;eq+=diff==0
for m in range(3,301):
    for b in range(30):
        t=3;Q=1+sum(comb(t-1,j)*C(m,j+1) for j in range(t))
        P2=Q-t-2;L2=3*Q-(t+2)*(2*m-1)
        assert P2*b*b+L2*b-2*(b==1)>=2*(H(m+b)-H(m))
print('central stability PASS',n,'admissible tuples,',eq,'equalities; single margin checked 8940')
