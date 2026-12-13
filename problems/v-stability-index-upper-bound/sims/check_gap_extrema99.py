from functools import reduce
from itertools import combinations
from math import gcd

def step(s,A):
    return reduce(int.__or__,(s<<x for x in A),0)

def glens(s):
    out=set();prev=None
    while s:
        low=s&-s;p=low.bit_length()-1;s-=low
        if prev is not None:out.add(p-prev)
        prev=p
    return out

def reduction(A):
    s=1;k=0;d=A[-1]
    while True:
        t=step(s,A)
        if t==s|(s<<d):return k
        s=t;k+=1

def semigroup_mask(A,n):
    x=[False]*(n+1);x[0]=True
    for i in range(1,n+1):x[i]=any(i>=a and x[i-a] for a in A if a)
    return x

N=0
for d in range(3,25):
    for a,b in combinations(range(1,d),2):
        c=d-b;A=(0,a,b,d);s=1
        for k in range(1,13):
            s=step(s,A)
            assert max(glens(s))==max(a,c,b-k*a,d-a-k*c),(A,k)
            N+=1
print('maximum gap cases',N)
F=0;P=0
for a in range(2,10):
    for c in range(2,10):
        if gcd(a,c)!=1:continue
        for t in (2,3,4):
            b=t*a*c;d=b+c;A=(0,a,b,d)
            R=max(c-1+t*a,t*c+a-2);C=max(2*c+t*a-3,t*c+2*a-3)
            assert reduction(A)==R,(A,R,reduction(A))
            H=semigroup_mask((a,d),(C+1)*d)
            Hp=semigroup_mask((c,d-a),(C+1)*d)
            s=1
            for k in range(1,C+2):
                s=step(s,A)
                if k in (C-1,C,C+1):
                    target=sum(1<<i for i in range(k*d+1) if H[i] and Hp[k*d-i])
                    assert (s==target)==(k>=C),(A,k,C)
                if c==a+1 and k in (t*c-2,t*c-1,t*c,t*c+1):
                    assert (glens(s)==set(range(1,c+1)))==(k>=t*c-1),(A,k)
                    P+=1
            F+=1
print('family R,C cases',F,'full-spectrum levels',P)
