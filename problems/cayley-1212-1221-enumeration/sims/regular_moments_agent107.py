#!/usr/bin/env python3
"""Finite differential-moment system for every fixed regular endpoint stratum.

Uses the structural plans of regular_profiles_agent107.py.  All EGF
coefficients are scaled by n!, so the numerical operations are exact.
"""
from functools import lru_cache
from collections import defaultdict
from fractions import Fraction
from math import comb
import sympy as sp
from regular_profiles_agent107 import layouts, profile_dp
from regular_strata_agent107 import homogeneous, one


@lru_cache(None)
def types(h,e):
    """Ordered child types (anomalies, maximal spans), total anomalies e."""
    if h==0:return ((),) if e==0 else ()
    return tuple(((a,b),)+tail for a in range(e+1) for b in range(1,a+2)
                 for tail in types(h-1,e-a))


@lru_cache(None)
def power_sum(p):
    # Newton forward polynomial: sum_{j=1}^x j^p, integer x>=0.
    x=sp.Symbol('_x');v=[sum(i**p for i in range(1,j+1)) for j in range(p+2)]
    ans=0;choose=1
    for d in range(p+2):
        ans+=v[0]*choose
        v=[b-a for a,b in zip(v,v[1:])]
        choose=choose*(x-d)/sp.Integer(d+1)
    return sp.expand(ans)


def rank_sum(poly,x,q):
    X=sp.Symbol('_x')
    return sp.expand(sum(coef*power_sum(p[0]).subs(X,q)
                         for p,coef in sp.Poly(poly,x).terms()))


@lru_cache(None)
def kernels(m,bs,bout,powers):
    """Polynomial kernels after division by each child's private product.

    Return (a, child-extra-power-tuples, rational coefficient).  Each
    kernel is exact on all nonnegative integer slot profiles.
    """
    lengths=tuple(2*b-1 for b in bs);N=sum(lengths)
    q=sp.symbols('q0:'+str(N));x=sp.symbols('x0:'+str(N))
    starts=[];i=0
    for L in lengths:starts.append(i);i+=L
    priv=tuple(s+j for s,L in zip(starts,lengths) for j in range(0,L,2))
    sums=defaultdict(lambda:sp.Integer(0))
    for a,marks,split,out in layouts(bs,m):
        if (len(out)+1)//2!=bout:continue
        # Structural theorem: selected endpoint segments are private.
        assert all(j in priv for j in split)
        z=[]
        for terms in out:
            total=0
            for i,j in terms:
                if i>=0:total+=q[i]+j
                elif i==-1:total+=j
                elif i==-2:total+=x[j]-1
                else:total+=q[j]-x[j]
            z.append(total)
        w=sp.prod(q[j] for j in marks)*sp.prod(z[j] for j in range(0,len(z),2))
        w*=sp.prod(v**p for v,p in zip(z,powers))
        for j in split:w=rank_sum(w,x[j],q[j])
        sums[a]+=w
    ans=[]
    for a,w in sums.items():
        for ex,c in sp.Poly(w,*q).terms():
            if not c:continue
            assert all(ex[j]>=1 for j in priv)
            extra=tuple(v-int(j in priv) for j,v in enumerate(ex))
            assert sum(extra)<=sum(powers)+a+1
            # At full extra degree at least two child factors are nontrivial,
            # or one nontrivial factor has >=2 roots. (Relevant bout>=2.)
            ee=tuple(extra[s:s+L] for s,L in zip(starts,lengths))
            if bout>=2 and sum(extra)==sum(powers)+a+1:
                nonzero=[b for b,p in zip(bs,ee) if sum(p)>0]
                assert len(nonzero)>=2 or (nonzero and nonzero[0]>=2)
            ans.append((a,ee,Fraction(c)))
    return tuple(ans)


class System:
    def __init__(self,m,N):
        self.m=m;self.N=N;self.c=m-4
        self.choose=[[comb(n,j) for j in range(n+1)] for n in range(N+1)]
        self.zero=(0,)*(N+1);self.unit=(1,)+(0,)*N
        self.Us={0:tuple(homogeneous(m,N))}
        A=tuple((self.c*n+3)*v for n,v in enumerate(self.Us[0]))
        h=[comb(m-j-1,j) for j in range((m-1)//2+1)]
        Hp=[0]*(N+1);powA=self.unit
        for j in range(1,len(h)):
            for n,v in enumerate(powA):Hp[n]+=j*h[j]*v
            powA=self.mul(powA,A)
        self.Hp=tuple(Hp)
        self.M={}
        self.P={}

    def mul(self,A,B):
        return tuple(sum(self.choose[n][j]*A[j]*B[n-j] for j in range(n+1))
                     for n in range(self.N+1))

    def prod(self,keys):
        # Scalar EGF multiplication is commutative.
        keys=tuple(sorted(keys))
        if not keys:return self.unit
        if len(keys)==1:return self.moment(*keys[0])
        if keys not in self.P:
            self.P[keys]=self.mul(self.prod(keys[:-1]),self.moment(*keys[-1]))
        return self.P[keys]

    def integ(self,D):
        return (0,)+tuple(D[:-1])

    def moment(self,e,b,p):
        key=(e,b,p)
        if key in self.M:return self.M[key]
        if b==1:
            U=self.solve(e)
            C=tuple((self.c*n+3-e)**(1+p[0])*v for n,v in enumerate(U))
        else:
            # Every connected b>1 output has at least one new anomaly.
            assert 2<=b<=e+1
            D=[Fraction(0)]*(self.N+1)
            for a in range(1,min(2,e)+1):
                for h in range(1,(self.m+1)//2+1):
                    for ty in types(h,e-a):
                        bs=tuple(bb for _,bb in ty)
                        for aa,pp,w in kernels(self.m,bs,b,p):
                            if aa!=a:continue
                            P=self.prod(tuple((ee,bb,ep) for (ee,bb),ep in zip(ty,pp)))
                            for n,v in enumerate(P):D[n]+=w*v
            assert all(v.denominator==1 for v in D)
            C=self.integ(tuple(map(int,D)))
        self.M[key]=C
        return C

    def solve(self,e):
        if e in self.Us:return self.Us[e]
        for i in range(e):self.solve(i)
        R=[0]*(self.N+1)
        for h in range(1,(self.m+1)//2+1):
            for ty in types(h,e):
                if sum(ee>0 for ee,b in ty)==1 and (e,1) in ty:
                    continue # linear same-stratum term
                d=sum(b for ee,b in ty)
                if self.m-d-1<h:continue
                w=comb(self.m-d-1,h)
                P=self.prod(tuple((ee,b,(0,)*(2*b-1)) for ee,b in ty))
                for n,v in enumerate(P):R[n]+=w*v
        U=[0]*(self.N+1)
        for n in range(self.N):
            U[n+1]=R[n]+sum(self.choose[n][j]*self.Hp[n-j]*(self.c*j+3-e)*U[j] for j in range(1,n+1))
        self.Us[e]=tuple(U)
        return self.Us[e]


def test():
    ncases=0;nmom=0
    for m in (4,5,6,7):
        K=7 if m<=5 else 5;E=3 if m<=5 else 2
        S=System(m,K);C=profile_dp(m,K,E)
        for e in range(E+1):
            U=S.solve(e)
            for n in range(1,K+1):
                assert U[n]==C[n].get((e,((m-4)*n+3-e,)),0),(m,e,n,U[n])
                ncases+=1
            for b in range(2,e+2):
                for p in [(0,)*(2*b-1)]+[tuple(int(i==j) for i in range(2*b-1)) for j in range(2*b-1)]:
                    V=S.moment(e,b,p)
                    for n in range(1,K+1):
                        w=sum(v*sp.prod(q[i]**p[i] for i in range(len(q)))*sp.prod(q[::2])
                              for (ee,q),v in C[n].items() if ee==e and len(q)==len(p))
                        assert V[n]==w,(m,e,b,p,n,V[n],w)
                        nmom+=1
        print('moment system',m,'PASS',len(S.M),'moments',len(S.P),'products',flush=True)
    print('PASS',ncases,'stratum coefficients and',nmom,'profile-moment comparisons')


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('-m',type=int,default=5);p.add_argument('-k',type=int,default=100);p.add_argument('-e',type=int,default=3);a=p.parse_args()
    if a.test:test()
    else:
        S=System(a.m,a.k)
        for e in range(a.e+1):
            U=S.solve(e)
            print('e',e,'U',U[:11],flush=True)
            for n in (10,20,50,100,200,500):
                if n>a.k:continue
                from math import log,factorial
                print(n,float(Fraction(U[n],S.Us[0][n]))*factorial(e)/(n*log(n))**e,flush=True)
