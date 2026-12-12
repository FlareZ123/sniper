from collections import Counter
from itertools import product

def audit(q,D):
    def eta(x):
        x%=q
        return 0 if not x else (1 if pow(x,(q-1)//2,q)==1 else -1)
    def ray(v):
        v=tuple(x%q for x in v)
        a=pow(next(x for x in v if x),-1,q)
        return tuple(a*x%q for x in v)
    def expected(x,t,r,s):
        Z=(r*r+D*s*s)%q; C=(Z-D*t*t)%q; N=(x*x-C)%q
        eps=eta(-D)
        if r==s==0:
            if t: return (0,0)
            n=(q-1)*(q-eps)//2
            return n+q*eps,n
        if not Z:
            return ((q-1)//2,(q-1)//2) if t else (q,0)
        n=q-2-eta(C)
        S=eta(-1)*(q-1 if not C else -1)
        delta=eta(Z)*(S-eta(-N))
        return (n+delta)//2,(n-delta)//2
    boosts=[(a,b,eta(1-a*a-D*b*b)) for a,b in product(range(q),repeat=2) if (1-a*a-D*b*b)%q]
    counts=Counter()
    for a,b,e in boosts:
        for c,d,f in boosts:
            P=ray((1+a*c+D*b*d,a*d-b*c,a+c,b+d))
            x,t,r,s=P
            assert f==e*eta(x*x+D*t*t-r*r-D*s*s)
            counts[P,e]+=1
    rays=0
    for i in range(4):
        for tail in product(range(q),repeat=3-i):
            P=(0,)*i+(1,)+tail
            x,t,r,s=P
            if (x*x+D*t*t-r*r-D*s*s)%q==0: continue
            want=expected(*P)
            got=(counts[P,1],counts[P,-1])
            assert got==want,(q,D,P,got,want)
            rays+=1
    assert rays==q*(q*q-1)
    return rays,len(boosts)**2

if __name__=='__main__':
    rays=pairs=0
    for q in (3,5,7,11,13,17,19,23,29,31):
        nonsquare=next(d for d in range(1,q) if pow(d,(q-1)//2,q)==q-1)
        for D in (1,nonsquare):
            a,b=audit(q,D); rays+=a; pairs+=b
    print(f'PASS {rays} product rays; {pairs} ordered affine-boost pairs')
