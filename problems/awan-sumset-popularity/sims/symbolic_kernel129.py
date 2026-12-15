"""Exact diagnostics for A129 interpolation and symbolic derivative identities.
Not a proof of the geometric theorems; no floating-point comparisons.
"""
from fractions import Fraction as Q
from math import prod, factorial, gcd
from collections import Counter
from itertools import product
from random import Random
from ear_transfer34 import ears, coeff, coeff_on, eq_form, area, cyclic, terms, minimum_fan, sample, det

def rank(A):
    A=[list(map(Q,row)) for row in A]
    if not A: return 0
    i=0
    for j in range(len(A[0])):
        r=next((r for r in range(i,len(A)) if A[r][j]),None)
        if r is None: continue
        A[i],A[r]=A[r],A[i]
        t=A[i][j]; A[i]=[x/t for x in A[i]]
        for k in range(i+1,len(A)):
            t=A[k][j]
            if t: A[k]=[x-t*y for x,y in zip(A[k],A[i])]
        i+=1
        if i==len(A): break
    return i

def solve(A,b,d=5):
    A=[list(map(Q,row))+[Q(v)] for row,v in zip(A,b)]
    piv=[]; i=0
    for j in range(d):
        r=next((r for r in range(i,len(A)) if A[r][j]),None)
        if r is None: continue
        A[i],A[r]=A[r],A[i]
        t=A[i][j]; A[i]=[x/t for x in A[i]]
        for k in range(len(A)):
            if k==i: continue
            t=A[k][j]
            if t: A[k]=[x-t*y for x,y in zip(A[k],A[i])]
        piv.append(j); i+=1
        if i==len(A): break
    if any(not any(r[:-1]) and r[-1] for r in A): return None
    x=[Q(0)]*d
    for k,j in enumerate(piv): x[j]=A[k][-1]
    return x

def row(r):
    u,v=r
    return [u,v,u*u,u*v,v*v]
def apply(c,r): return sum(x*y for x,y in zip(c,row(r)))
def projective(r):
    assert gcd(*r)==1
    return min(r,(-r[0],-r[1]))

def derivative_check():
    count=0
    for n in range(7,1002,2):
        E=[1,0,0,0,0]
        for i in range(1,(n+1)//2):
            for j in range(4,0,-1): E[j]+=4*i*i*E[j-1]
        def falling(t): return prod(range(n-t+1,n+1))
        assert Q(E[1],falling(2))==Q(n+1,6)
        assert Q(E[2],falling(4))==Q((n+1)*(5*n+7),360)
        assert Q(E[3],falling(6))==Q((n+1)*(35*n*n+112*n+93),45360)
        def eval_at_tau_over_tau(r):
            return sum((-1)**s*Q(factorial(r),factorial(r-2*s))*Q(E[s],falling(2*s))*(n+1)**((r-1)//2-s) for s in range((r-1)//2+1))
        assert eval_at_tau_over_tau(3)==0
        assert eval_at_tau_over_tau(5)==Q(-2*n*(n+1),3)
        assert eval_at_tau_over_tau(7)==Q(16*n*(n+1)*(n+2),9)
        count+=1
    print("derivative identities: PASS",count,"odd n",flush=True)

def synthetic_check():
    rng=Random(1291215); count=0
    for _ in range(3000):
        rays=[]
        while len(rays)<3:
            u,v=rng.randint(-200,200),rng.randint(-200,200)
            if gcd(u,v)!=1: continue
            r=(u,v)
            if any(det(r,s)==0 for s in rays): continue
            rays.append(r)
        A=[row(r)[2:] for r in rays]
        c=solve(A,[1]*3,3)
        assert c is not None
        for r in rays:
            assert apply([0,0]+c,r)==apply([0,0]+c,(-r[0],-r[1]))==1
        count+=1
    assert solve([row(r) for r in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(1,2),(-1,-2)]],[1]*8) is None
    print("synthetic primitive interpolation: PASS",count,"triples; incompatible example PASS",flush=True)

def actual_check():
    rng=Random(1291260)
    for k in (6,8,10,12):
        stats=Counter()
        for attempt in range(350000):
            h=rng.randrange(20,250); s=sample(k,h,rng)
            if s is None: continue
            z,P=s; F=minimum_fan(P,0)
            if len(F)<5: continue
            E=ears(F,z)
            if len(E)!=2: continue
            (r0,_,_,A,B),(r1,_,_,C,D)=E
            T=terms(F,z,h); order=cyclic(z)
            for i,j,u,v in product(A,B,C,D):
                W=[(i,1),(j,1),(u,-1),(v,-1)]
                tips=[coeff(F,(r,),z) for r in (r0,r1)]
                if any(coeff_on(t,W)==(0,0) for t in tips): continue
                assert det(*(coeff_on(t,W) for t in tips))!=0
                rays=[coeff_on(f,W) for sign,a,f in T if a==1]
                assert all(gcd(*r)==1 for r in rays)
                dirs=len({projective(r) for r in rays})
                c=solve([row(r) for r in rays],[1]*len(rays))
                if dirs<=3: assert c is not None
                stats['all_straddling']+=1
                stats['max_directions']=max(stats['max_directions'],dirs)
                if c is None:
                    stats['noninterpolable']+=1
                    continue
                stats['interpolable']+=1
                if dirs>3: stats['interpolable_gt3']+=1
                for sign,a,f in T:
                    assert area(f,order)==a
                    if a==0 and any(eq_form(f,t,k) for t in tips):continue
                    Bval=1-Q(a,2)-apply(c,coeff_on(f,W))/2
                    assert Bval==(1 if a==0 else 0)
                    stats['selector_values']+=1
                U1=[(i,1),(j,-1)];U2=[(u,1),(v,-1)]
                groups=[]
                for sign,a,f in T:
                    if a!=0 or any(eq_form(f,t,k) for t in tips):continue
                    p,q=coeff_on(f,U1),coeff_on(f,U2)
                    assert q==p or q==(-p[0],-p[1])
                    groups.append((p,q))
                ra=rank([p for p,q in groups if p==q])
                rb=rank([p for p,q in groups if p!=q])
                assert ra>=1 and rb>=1 and ra+rb>=3
                if ra==rb==2:stats['two_rank2_groups']+=1
            if stats['all_straddling']>=300:break
        print("actual sampled k",k,dict(stats),flush=True)
    print("selector diagnostics: PASS",flush=True)

if __name__=="__main__":
    derivative_check(); synthetic_check(); actual_check()
