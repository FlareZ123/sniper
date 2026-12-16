"""Independent rank-oracle check of the uniform extremal / split theorems.

Uses basis-defined rank increments, not the LPM good-pair quotient theorem,
for all intervals and Mobius counts. Also checks the new one-sided Lehmer
bound against independent finite-state deletion counting on uniform intervals.
"""
from itertools import combinations, permutations
from functools import lru_cache
from math import factorial, prod
from fractions import Fraction
import argparse


def intervals(n):
    mats=[]; masks=[]; ranks=[]; index={}
    for r in range(n+1):
        sets=list(combinations(range(1,n+1),r))
        for U in sets:
            for L in sets:
                if any(u>l for u,l in zip(U,L)):continue
                bases=[sum(1<<(x-1) for x in B) for B in sets
                       if all(u<=b<=l for u,b,l in zip(U,B,L))]
                rr=[max((s&b).bit_count() for b in bases) for s in range(1<<n)]
                mask=0;k=0
                for s in range(1<<n):
                    for i in range(n):
                        if not(s>>i&1):
                            if rr[s]<rr[s|(1<<i)]:mask|=1<<k
                            k+=1
                index[U,L]=len(mats);mats.append((U,L));masks.append(mask);ranks.append(r)
    lower=[[i for i in range(j+1) if masks[i]&masks[j]==masks[i]]
           for j in range(len(mats))]
    # Within one rank the only quotient comparison is equality.
    mob={};width={}
    for j in range(len(mats)):
        for i in lower[j]:
            if i==j:mob[i,j]=1;width[i,j]=1;continue
            ks=[k for k in lower[j] if k!=j and (i,k) in mob]
            mob[i,j]=-sum(mob[i,k] for k in ks)
            width[i,j]=len(ks)+1
    H=[1]
    # H_z/(z!)^2 = reciprocal of sum (-1)^j z^j/(j!)^2.
    h=[Fraction(1)]
    for z in range(1,n+1):
        h.append(-sum(Fraction((-1)**k,factorial(k)**2)*h[z-k] for k in range(1,z+1)))
        H.append(int(h[z]*factorial(z)**2))
    splits=weak_checks=uniform_checks=equality_checks=0
    for (i,j),mu in mob.items():
        U,L=mats[j];Up,Lp=mats[i];r=ranks[j];z=r-ranks[i]
        if not z:continue
        f=abs(mu)
        bot=index[tuple(range(1,r-z+1)),tuple(range(n-(r-z)+1,n+1))]
        top=index[tuple(range(1,r+1)),tuple(range(n-r+1,n+1))]
        assert f<=abs(mob[bot,top]),(n,U,L,Up,Lp,f)
        uniform_checks+=1
        J=[s+1 for s,u in enumerate(U) if u not in Up]
        I=[t+1 for t,l in enumerate(L) if l not in Lp]
        X=[U[j-1]-j for j in J];Y=[L[i-1]-i for i in I]
        assert (f==H[z])==(J[0]>=I[-1] and Y[0]-X[-1]>=z-1)
        equality_checks+=1
        cuts=[k for k in range(1,z) if not(I[k]<=J[k-1]+1 and X[k]<=Y[k-1])]
        assert (f==1)==(len(cuts)==z-1)
        if cuts:
            bounds=[0]+cuts+[z];fs=[];ws=[]
            for s,t in zip(bounds,bounds[1:]):
                M=(tuple(u for a,u in enumerate(U,1) if a not in J[s:t]),
                   tuple(l for a,l in enumerate(L,1) if a not in I[s:t]))
                k=index[M];fs.append(abs(mob[k,j]));ws.append(width[k,j])
            assert prod(fs)==f and prod(ws)==width[i,j]
            splits+=1
        # Check both weak-order descent closures of feasible matchings.
        def feasible(p):
            for s,t in enumerate(p):
                B=sum(v<t for v in p[s+1:])
                if I[t]-J[s]>B or X[s]-Y[t]>B:return False
            return True
        for p in permutations(range(z)):
            if not feasible(p):continue
            assert all(set(p[:k])==set(range(k)) for k in cuts)
            for k in range(z-1):
                if p[k]>p[k+1]:
                    q=list(p);q[k],q[k+1]=q[k+1],q[k]
                    assert feasible(q);weak_checks+=1
                if p.index(k)>p.index(k+1):
                    q=[k+1 if v==k else k if v==k+1 else v for v in p]
                    assert feasible(q);weak_checks+=1
    print(f'n={n}: {len(mats)} LPMs; {uniform_checks} uniform/equality checks; {splits} nontrivial interval splits; {weak_checks} weak-order swaps',flush=True)
    return uniform_checks,splits,weak_checks


def count(z,a,b):
    @lru_cache(None)
    def f(S,T,ls,lt):
        if not S:return 1
        total=0;S0=S
        while S0:
            bit=S0&-S0;s=bit.bit_length()-1;S0-=bit
            rs=(S&(bit-1)).bit_count();ps=s-rs;T0=T
            while T0:
                bit2=T0&-T0;t=bit2.bit_length()-1;T0-=bit2
                if ls>s and lt>t:continue
                rt=(T&(bit2-1)).bit_count();pt=t-rt
                if rt-rs<=a and ps-pt<=b:total+=f(S^bit,T^bit2,s,t)
        return total
    return f((1<<z)-1,(1<<z)-1,-1,-1)


def check_upper(zmax):
    h=[Fraction(1)]
    for z in range(1,zmax+1):
        h.append(-sum(Fraction((-1)**k,factorial(k)*factorial(k+1))*h[z-k] for k in range(1,z+1)))
        # Direct triangular code DP, no inclusion-exclusion.
        prev={(0,0):1}
        for m in range(2,z+1):
            prev={(a,b):sum(c for (aa,bb),c in prev.items() if not(a<=aa and b<=bb))
                  for a in range(m) for b in range(a+1)}
        assert sum(prev.values())==h[z]*(z+1)*factorial(z)**2
        F=count(z,0,0)
        assert F<=sum(prev.values())
        print(f'z={z}: F={F}, exact one-sided bound={sum(prev.values())}',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--nmax',type=int,default=6);p.add_argument('--zmax',type=int,default=8)
    a=p.parse_args();tot=[intervals(n) for n in range(1,a.nmax+1)];print('totals',tuple(map(sum,zip(*tot))),flush=True);check_upper(a.zmax)
