"""Exact 3-adic digit lift replay; no external dependencies."""
from itertools import product
from random import Random

def moments(a,b):
    return (sum(x**3 for x in a),sum(x*y*y for x,y in zip(a,b)),sum(x*x*y for x,y in zip(a,b)))

def pair(b,eps):
    return [(i,j) for i in range(6) for j in range(i+1,6)
            if (b[i]+b[j])%9==0 and all(b[k]%3==eps%3 for k in range(6) if k not in (i,j))]

def lift(b,eps,digits=12):
    c=(b[0]+b[1])//9
    assert (b[0]+b[1])%9==0 and all(x%3==eps%3 for x in b[2:])
    wanted=(-eps*c)%3
    seed={0:(1,1,1,0),1:(1,1,-1,-1),2:(1,-1,0,0)}[wanted]
    # Choose the zero residue as a dependent variable only in the 0 case.
    ij=next((i,j) for i in range(4) for j in range(i+1,4) if (seed[i]-seed[j])%3 and (wanted!=2 or seed[i]*seed[j]))
    x=[0,*seed]
    free=[i for i in range(4) if i not in ij]
    for i in free:
        if x[i+1]==0:x[i+1]=3
    if wanted==0 and x[free[0]+1]*b[free[1]+2]==x[free[1]+1]*b[free[0]+2]:
        x[free[0]+1]+=3
    def F(x):
        z,*u=x
        return (z-9*z*z+27*z**3+sum(t**3 for t in u),
                (b[0]**2-b[1]**2)//3+3*z*b[1]**2+sum(t*y*y for t,y in zip(u,b[2:])),
                c-2*z*b[1]+9*z*z*b[1]+sum(t*t*y for t,y in zip(u,b[2:])))
    cols=[0,ij[0]+1,ij[1]+1]
    p=3
    for _ in range(1,digits):
        sols=[]
        for ds in product(range(3),repeat=3):
            v=x[:]
            for i,d in zip(cols,ds):v[i]+=p*d
            if all(t%(3*p)==0 for t in F(v)):sols.append(v)
        assert len(sols)==1, (b,x,p,sols)
        x=sols[0];p*=3
    z,*u=x
    a=(1,-1+9*z,*(3*t for t in u))
    C,L,Q=moments(a,b)
    assert (C%(27*p),L%(3*p),Q%(9*p))==(0,0,0)
    assert sum(t**3 for t in b)%9==(4*eps)%9
    return a

def main():
    n=0
    for eps in (1,-1):
        vals=[x for x in range(9) if x%3==eps%3]
        for b0 in range(9):
            for tail in product(vals,repeat=4):
                b=(b0,-b0%9,*tail)
                lift(b,eps);n+=1
    rng=Random(61)
    for _ in range(240):
        eps=rng.choice((-1,1));b0=rng.randint(-10**6,10**6)
        b=(b0,9*rng.randint(-10**6,10**6)-b0,*(3*rng.randint(-10**6,10**6)+eps for _ in range(4)))
        lift(b,eps);n+=1
    print(f'{n} unique Hensel lifts through 12 ternary digits, original moments checked')
    # Exactly one of each 3 exceptional lifts in the standard affine template.
    for c in (1,2,4,5):
        for r in (-2,-1,1,2):
            for j in range(3):
                bs=[(t+c,t-c,-t,-t,r,0) for t in (j,j+3,j+6)]
                N=sum(x**3 for x in bs[0])%9
                if N in (4,5):
                    eps=1 if N==4 else -1
                    assert sum(bool(pair(b,eps)) for b in bs)<=1
    print('affine-template residue tests PASS')
if __name__=='__main__':main()
