"""Integer-exponent diagnostic for nonzero norm-cone semilinear tags.
None denotes zero; other coordinates are exponents in E*, with first
nonzero coordinate normalized to exponent zero. No finite-field library.
"""
from itertools import product
from math import gcd,isqrt

def divisors(n):
    a=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0: a.extend([i] if i*i==n else [i,n//i])
    return sorted(a)

def phi(n):
    z=n
    for p in range(2,isqrt(n)+1):
        if n%p==0:
            z=z//p*(p-1)
            while n%p==0:n//=p
    if n>1:z=z//n*(n-1)
    return z

def tags(Q,k):
    for i in range(k):
        for tail in product([None]+list(range(Q-1)), repeat=k-i-1):
            yield (None,)*i+(0,)+tail

def normalize(x,M):
    t=next(i for i in x if i is not None)
    return tuple(None if i is None else (i-t)%M for i in x)

def exps(q,r,s):
    return [sum(q**(j*s%r) for j in range(k)) for k in range(2,r)]

def action(u,c,p,q,Q,D,e,j=1):
    b=p**j*u; v=b%D; t=(b-v)//D
    return v,normalize(tuple(None if a is None else p**j*a-(q-1)*t*w for a,w in zip(c,e)),Q-1)

def count_fixed_formula(p,f,r,n,s,j,m):
    q=p**f; Q=q**r; h=(Q-1)//(q-1); R=f*r
    g=gcd(j,R); t=R//g
    d=m//gcd(m,(p**(j*t)-1)//h)
    parts={}
    for w in exps(q,r,s):parts[w%d]=parts.get(w%d,0)+1
    return sum((p**(g*b)-1)//(p**g-1) for b in parts.values())

def check(p,f,r,n):
    q=p**f; Q=q**r; h=(Q-1)//(q-1); D=(q**n-1)//h; N=f*n
    U=[u for u in range(D) if u%(D//(q-1))!=0]
    T=list(tags(Q,r-2)); assert len(T)==(Q**(r-2)-1)//(Q-1)
    counts=[]; checks=0
    for s in range(1,r):
        if gcd(s,r)!=1 or s>r-s:continue
        e=exps(q,r,s); states={(u,c) for u in U for c in T}; seen=set(); orbits=0
        for x in states:
            if x in seen:continue
            y=x; z=set()
            while y not in z:
                z.add(y); y=action(*y,p,q,Q,D,e)
            assert y==x and N%len(z)==0
            seen.update(z); orbits+=1
        assert seen==states
        fixed=[]
        for j in range(N):
            got=sum(action(*x,p,q,Q,D,e,j)==x for x in states)
            want=sum(phi(m)*count_fixed_formula(p,f,r,n,s,j,m) for m in divisors(D) if (q-1)%m and (p**j-1)%m==0)
            assert got==want,(p,f,r,n,s,j,got,want)
            fixed.append(want); checks+=len(states)
        assert sum(fixed)==N*orbits
        counts.append((s,orbits,len(states),fixed))
    print((p,f,r,n),'orbits',sum(x[1] for x in counts),'state checks',checks,'details',counts,flush=True)
    return checks

if __name__=='__main__':
    cases=[(2,1,3,6),(2,1,3,9),(3,1,3,6),(2,2,3,6),(2,1,4,8),(2,1,4,12),(3,1,4,8),(2,1,5,10)]
    print('PASS',sum(check(*c) for c in cases))
