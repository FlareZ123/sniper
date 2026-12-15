"""Exact regression checks for the profile construction, not a proof of Weyl."""
from fractions import Fraction as F
from math import comb, lcm, prod
from random import Random

rng = Random(4)
def dot(a,b):
    return sum((x*y for x,y in zip(a,b)), F(0))
def evaluate(p,x):
    return sum((a*x**j for j,a in enumerate(p)), F(0))
def rat():
    return F(rng.randint(-12,12),rng.randint(1,11))
def interp_arities(arities,s,d):
    p=[F(1)]
    for k in arities:
        q=[F(0)]*(len(p)+1)
        for j,c in enumerate(p):
            q[j]+=c
            q[j+1]-=c/k
        p=q
    return [s*(int(j==0)-a) for j,a in enumerate(p)]+[F(0)]*(d+1-len(p))

for d in range(2,9):
    for trial in range(80):
        w=rng.randrange(1,5)
        z=[[rng.randint(-7,7) for _ in range(w)] for j in range(d+1)]
        if not any(z[d]): z[d][0]=1
        g=[F(0)]+[rat() for _ in range(d)]
        g1=evaluate(g,1)
        # R(S)=g(S+1)-g(S)-g(1)
        R=[F(0)]+[sum((comb(k,i)*g[k] for k in range(i+1,d+1)),F(0))
                   for i in range(1,d)]
        v=[[F(0)]*w for j in range(d+1)]
        a=next(j for j,t in enumerate(z[d]) if t)
        for j in range(1,d):
            i=d-j
            old=sum((comb(i+t,t)*dot(z[i+t],v[t]) for t in range(1,j)),F(0))
            v[j][a]=(R[i]-old)/(comb(d,j)*z[d][a])
        v[d][a]=(g1-sum((dot(z[j],v[j]) for j in range(1,d)),F(0)))/z[d][a]
        assert sum((dot(z[j],v[j]) for j in range(1,d+1)),F(0))==g1
        for i in range(1,d):
            assert sum((comb(i+j,j)*dot(z[i+j],v[j])
                        for j in range(1,d-i+1)),F(0))==R[i]
        L=lcm(*(x.denominator for x in g+R))
        for r in range(1,12):
            S=r+L*rng.randint(0,40)
            assert (evaluate(g,S)-evaluate(g,r)).denominator==1
            assert (evaluate(R,S)+g1-(evaluate(g,r+1)-evaluate(g,r))).denominator==1
        arities={1,*rng.sample(range(2,60),d-1)}
        s=rat()
        p=interp_arities(arities,s,d)
        assert len(p)==d+1 and p[0]==0
        assert all(evaluate(p,k)==s for k in arities)
        increments=[rat() for j in range(d+1)]
        x=rat()
        alt=sum(((-1)**(d+1-mask.bit_count())*
                 evaluate(g,x+sum((h for j,h in enumerate(increments) if mask>>j&1),F(0)))
                 for mask in range(1<<(d+1))),F(0))
        assert alt==0
        assert sum(((-1)**(d+1-i)*comb(d+1,i) for i in range(1,d+2))) == -(-1)**(d+1)
print("PASS: 560 exact randomized profile systems, arity interpolants, and subset differences")
