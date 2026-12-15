"""Exact scalar bounds and constructive rational cut certificates for long ribbons.
No external packages. Run without arguments for the finite proof obligations;
--rows 2 3 ... builds equal and highly unbalanced certificates, with exact finite
cap/weight/reserve checks. Complexity is exponential in row count, not in row
lengths. The proof uses the scalar checks, not a cutoff in row count or a census
of length profiles.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
from functools import lru_cache
from collections import defaultdict
from itertools import accumulate
import argparse

E0=F(271828,100000)
@lru_cache(None)
def pu(u): return F(u**u,factorial(u))/E0**u
@lru_cache(None)
def lam(u,v): return F(v*comb(u+v,u)*u**u*v**v,(u+v)**(u+v+1))
def upper(u,v,tail): return pu(u) if v==tail else lam(u,v)
def S(r): return (3**r-(-1)**r)//2

def check_scalar():
    assert sum(F(1,factorial(i)) for i in range(10))>E0
    c=[None,F(1,2),F(3,8),F(5,16),F(9,32),F(1,4)]
    for u in range(1,6):
        for v in range(1,6):
            assert upper(u,v,5)<=c[u]*(1-c[v])
    assert 2*pu(1)<F(4,5)
    counts=[0]*10; maxrat=[F(0)]*10
    def walk(n,last,prefix,z0,z1,rho):
        r=n-1
        if r>=2:
            assert z1>0
            R=rho*S(r)/z1
            assert R<F(4,5)
            if r==9: assert R<F(1,40)
            counts[r]+=1
            maxrat[r]=max(maxrat[r],R)
        if n==10:return
        for v in (1,2,3):
            z=z1-upper(last,v,3)*z0
            assert z>0
            walk(n+1,v,prefix+v,z1,z,rho*upper(prefix,v,3))
    for u in (1,2,3):walk(1,u,u,F(1),F(1),F(1))
    product=F(1); maxprod=F(1)
    for n in range(10,25):
        product*=F(301,25)*pu(n)
        maxprod=max(maxprod,product)
        assert product<13
    assert F(301,25)*pu(25)<1
    assert sum(counts)==88560
    print('PASS 25 category checks; ternary profiles',sum(counts),counts[2:])
    print('maximum debt ratios', [float(x) for x in maxrat[2:]])
    print('tail product maximum',float(maxprod),'final factor',float(F(301,25)*pu(25)))

def intervals(C,m):
    inds=[0]+[j+1 for j in range(m-1) if C>>j&1]+[m]
    return list(zip(inds,inds[1:]))
def mult(A,B):
    R=[F(0)]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):R[i+j]+=a*b
    return R
def cube_masks(C,sel):
    for k in range(1<<len(sel)):
        yield C|sum(z for i,z in enumerate(sel) if k>>i&1),(-1)**(len(sel)-k.bit_count())
def subsets(D):
    C=D
    while True:
        yield C
        if C==0:break
        C=(C-1)&D

def weights(a,actual=False):
    m=len(a); L=min(a); w={}
    for C in range(1<<(m-1)):
        den=1
        for i,j in intervals(C,m):
            s=sum(a[i:j]); k=j-i
            den*=prod(s+t for t in range(1,k+1)) if actual else s**k
        w[C]=F(L**m,den)
    return w

def endpoints(C,m,B=None):
    k=C.bit_count();p=[F(1)];d=[F(0)]*m
    for a,b in intervals(C,m):
        for j in range(1,b-a):p=mult(p,[F(j),-1-(F(j,B) if B else 0)])
    p=[F(0)]*k+p
    if k%2:
        d=[F(1)]
        for j in range(1,m):
            if not C>>(j-1)&1:d=mult(d,[F(j),1-(F(j,B) if B else 0)])
        d=[F(0)]*k+[2**k*x for x in d]
    return p,d

def adddiff(cubes,C,D,v):
    assert C and C&D==C and v>=0
    while C!=D:
        b=(D^C)&-(D^C)
        cubes[C,(b,)]+=v
        C|=b

def label(D,a,wstar):
    m=len(a);r=D.bit_count();ell=r+1;groups=intervals(D,m)
    sizes=[j-i for i,j in groups]; spans=[sum(a[i:j]) for i,j in groups]
    cuts=[1<<(j-1) for i,j in groups[:-1]]
    assert len(groups)==ell and sum(cuts)==D
    w={}
    for i in range(ell):
        for j in range(i+1,ell+1):
            pref=list(accumulate(sizes[i:j])); k=pref[-1]
            w[i,j]=F(factorial(k-1)*min(a)**k,sum(spans[i:j])**k*prod(pref[:-1]))
    omega0=w[0,ell];omegaf=prod(w[i,i+1] for i in range(ell))
    assert omega0==wstar[0]*prod(j for j in range(1,m) if not D>>(j-1)&1)
    cubes=defaultdict(F);singles=defaultdict(F)
    # C_sub is a cut mask on the ell groups, not on original rows.
    for C_sub in range(1,1<<r):
        atoms=intervals(C_sub,ell);C=sum(cuts[j] for j in range(r) if C_sub>>j&1)
        sel=tuple(cuts[j-2] for i,j in atoms if (j-i)%2==0)
        v=prod(w[i,j] for i,j in atoms)
        z0=z1=F(1)
        for (i,j),(i2,j2) in zip(atoms,atoms[1:]):
            assert j==i2
            edge=F(0)
            if (j-i)%2 and j2-i2==1:
                edge=w[i,j2]/(w[i,j]*w[j,j2])
                assert edge<=lam(sum(sizes[i:j]),sizes[i2])
            z0,z1=z1,z1-edge*z0
            assert z1>0
        v*=z1
        # Removing the full negative block deletes the singleton difference
        # and restores its split ordinary tiling's debt.
        if ell%2==0 and atoms==[(0,ell-1),(ell-1,ell)]:v+=omega0
        if sel:cubes[C,sel]+=v
        else:singles[C]+=v
    for C in subsets(D):
        if C.bit_count()%2:
            v=omega0*2**C.bit_count()
            adddiff(cubes,C,D,v)
            singles[D]-=v
    assert singles[D]>omegaf*F(1,5*4**r)
    reserve=singles[D];singles[D]=F(0);share=reserve/(2**r-1)
    for C in subsets(D):
        if C:
            singles[C]+=share
            adddiff(cubes,C,D,share)
    return cubes,singles

def constants(m):
    q=m-1; eps=F(1,5*8**q)
    B=16*m*m*(1+2**q)*eps.denominator
    gamma=eps/2**(q+2)
    return eps,B,gamma

def certificate(a,finite=True):
    m=len(a); q=m-1; eps,B,gamma=constants(m); K=0
    ws=weights(a); ws0=ws[0]
    cubes=[defaultdict(F) for _ in range(m)];res=[defaultdict(F) for _ in range(m)]
    for D in range(1,1<<q):
        r=D.bit_count();cc,ss=label(D,a,ws)
        for k,v in cc.items():cubes[r][k]+=v
        for C,v in ss.items():res[r][C]+=v
    for r in range(1,m):
        v={C:ws[C]*endpoints(C,m)[0][r]-ws0*endpoints(C,m)[1][r]
           for C in range(1,1<<q) if C.bit_count()<=r}
        for (C,sel),z in cubes[r].items():
            assert C and z>=0 and sel
            assert (C|sum(sel)).bit_count()<=r
            assert len(set(sel))==len(sel)
            blocks=[((1<<(j-i-1))-1)<<i for i,j in intervals(C,m)]
            ids=[next(i for i,b in enumerate(blocks) if d&~b==0) for d in sel]
            assert len(set(ids))==len(ids)
            for D,s in cube_masks(C,sel):v[D]-=s*z
        assert v==res[r],(m,r)
        assert all(x>eps*abs(ws[C]*endpoints(C,m)[0][r]) for C,x in v.items())
        K+=len(cubes[r])+len(v)
    assert K<=4*m*3**q
    if finite:
        assert min(a)>=B
        wa=weights(a,actual=True)
        for r in range(1,m):
            for C,reserve in res[r].items():
                p,d=endpoints(C,m,B);p0,d0=endpoints(C,m)
                perturb=wa[C]*p[r]-wa[0]*d[r]-(ws[C]*p0[r]-ws0*d0[r])
                reserve+=perturb
                V=abs(ws[C]*p0[r])
                assert abs(perturb)<=eps*V/4
                cost=gamma*ws[C]*sum(comb(q-s,r-s)*F(B-1,B)**(r-s)
                                      for s in range(C.bit_count(),r+1))
                assert reserve>cost>=0
        # Check the proof's sufficient bound without allocating 2**B.
        assert K<=B and eps.denominator<=B and 2**(2*q+2)<=B
        assert (q+3)*B.bit_length()<B
    print('PASS profile certificate m=',m,'K=',K,'L=',min(a),'ratio=',F(max(a),min(a)),flush=True)
    return cubes,res

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--rows',nargs='*',type=int,default=[])
    args=ap.parse_args(); check_scalar()
    for m in args.rows:
        B=constants(m)[1]
        certificate([B]*m)
        certificate([B*(1+10**i) for i in range(m-1)]+[B])
