from itertools import product
from math import gcd

def order(a,p):
    z=a;d=1
    while z!=1:z=z*a%p;d+=1
    return d

def fixed(p,alpha,beta,u,v):
    d=order(alpha,p)
    U=u*sum(pow(beta,i,p) for i in range(d))%p
    V=v*sum(pow(beta,d-1-i,p)*pow(alpha,i,p) for i in range(d))%p
    seen=set();fs=[]
    for t in range(1,p):
        if t in seen:continue
        seen.update(t*pow(alpha,i,p)%p for i in range(d))
        if pow(beta,d,p)!=1:f=1
        elif (U+V*t)%p==0:f=p
        else:f=0
        fs.append(f)
    allfix=1
    for f in fs:allfix*=1+f
    def sols(c,rhs):return 1 if c%p else (p if rhs%p==0 else 0)
    affine=sols(1-beta,u)*sols(alpha-beta,v)
    return allfix-1-(sum(fs) if d==1 else 0)-affine

def burnside(p,case):
    s=sum(fixed(p,a,b,u,v) for a,b,u,v in product(range(1,p),range(1,p),range(p) if case==1 else [0],range(p)))
    group=(p-1)**2*p**(2 if case==1 else 1)
    assert s%group==0
    return s//group,s,group

def valid(s,p):
    finite=sum(x!=p for x in s)
    if finite<2:return False
    if finite<p-1:return True
    slope=(s[1]-s[0])%p
    return any(s[t-1]!=(s[0]+slope*(t-1))%p for t in range(1,p))

def direct(p,case):
    # Orbit closure by group generators; no large all-elements Cartesian product.
    a=next(x for x in range(1,p) if order(x,p)==p-1)
    gens=[(a,1,0,0),(1,a,0,0),(1,1,0,1)]
    if case==1:gens.append((1,1,1,0))
    def move(s,g):
        al,be,u,v=g;z=[p]*(p-1)
        for t,x in enumerate(s,1):
            if x!=p:z[al*t%p-1]=(be*x+u+v*t)%p
        return tuple(z)
    seen=set();counts=[]
    for s in product(range(p+1),repeat=p-1):
        if s in seen or not valid(s,p):continue
        Q=[s];seen.add(s)
        for x in Q:
            for g in gens:
                y=move(x,g)
                assert valid(y,p)
                if y not in seen:seen.add(y);Q.append(y)
        counts.append(len(Q))
    assert len(seen)==(p+1)**(p-1)-1-(p-1)*p-p*p
    return len(counts),{n:counts.count(n) for n in sorted(set(counts))}

for p in (5,7):
    for c in (1,2):
        b=burnside(p,c);d=direct(p,c);assert b[0]==d[0]
        print(p,c,b,d)
for p in (11,13,17):
    for c in (1,2):print(p,c,burnside(p,c))
