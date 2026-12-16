"""Exact refinement of HeightFiveSwitch65.py; Python 3.10+, standard library."""
from fractions import Fraction as Q
from functools import lru_cache
from math import lcm
from HeightFiveSwitch65 import nums, advance, params

@lru_cache(None)
def tight_count(krows,n,p,C,r,s,mode,special=False,plain=False):
    if n<1 or n>krows or C<1:return False
    F=max(r-s,0) if mode else 0
    W=min(F,krows-n)
    D,a=nums(n,mode,special,plain)
    goal=D*2**F
    base=(krows-n+W+1)*a[n]+n*a[n-1]
    if p==0:return base<goal
    budget=p*n
    # Non-own rows can miss at most C-1, own rows at most C.
    G0=[a[n-c]-a[n] for c in range(min(C-1,n)+1)]
    G1=[a[n-1-c]-a[n-1] for c in range(min(C,n))]
    G2=[2*g for g in G0]
    ratio=max((Q(g,c) for G in (G0,G1,G2) if G is not G2 or W
               for c,g in enumerate(G[1:],1)),default=Q(0))
    if base+budget*ratio<goal:return True
    dp=[0]+[-1]*budget
    if s==0:
        assert krows-n>=r
        dp=advance(dp,G2 if mode else G0,r,budget)
        dp=[v if i>=n else -1 for i,v in enumerate(dp)]
        dp=advance(dp,G0,krows-n-r,budget)
    else:
        dp=advance(dp,G2,W,budget)
        dp=advance(dp,G0,krows-n-W,budget)
    dp=advance(dp,G1,n,budget)
    best=max(dp)
    return best<0 or base+best<goal

@lru_cache(None)
def multi_profile(n):
    # Coordinatewise maximum over the number B of represented first roots.
    if n==0:return 1,(1,)
    vals=[]
    for v in range(n+1):
        a=[]
        for B in range(1,n+1):
            L=Q(B,B+1)
            assert 2*L**B<=1
            A=(1+L)**2/(1+2*L)
            a.append((1+L)**(-v)*A**min(v,B,n-B))
        vals.append(max(a))
    D=lcm(*(x.denominator for x in vals))
    return D,tuple(x.numerator*(D//x.denominator) for x in vals)

@lru_cache(None)
def binary_dp(k,n,m,p,C,a,b):
    D,u=multi_profile(n);E,v=multi_profile(m)
    O=n-a;P=m-b;B=p*n-O;T=p*m-P
    if B<0 or T<0 or m+O>=C or n+P>=C:return True
    goal=(2*D-u[a])*(2*E-v[b]);invalid=u[n]*v[m]
    dp={(0,0):0}
    for x,y,num in [(1,0,n),(0,1,m),(0,0,k-2-n-m)]:
        cap=C if x+y else C-1
        base=u[n-x]*v[m-y]
        options=[(i,j,u[n-x-i]*v[m-y-j]-base)
                 for i in range(min(B,n-x,cap-x-y)+1)
                 for j in range(min(T,m-y,cap-x-y-i)+1)]
        # Every nonzero gain uses >=1 unit of budget. Zero-cost rows have
        # already been included in the baseline.
        for _ in range(min(num,B+T)):
            new=dp.copy()
            for (i,j),val in dp.items():
                for e,f,g in options:
                    if i+e<=B and j+f<=T:
                        ij=(i+e,j+f);z=val+g
                        if z>new.get(ij,-1):new[ij]=z
            dp=new
        dp={ij:z+num*base for ij,z in dp.items()}
    return max(dp.values())+invalid<goal

@lru_cache(None)
def binary_count(k,N,d,C):
    p=d-2
    for n in range(N//2+1):
        m=N-n
        for O in range(min(n,p*n,C-1-m)+1):
            for P in range(min(m,p*m,C-1-n)+1):
                if not binary_dp(k,n,m,p,C,n-O,m-P):return False
    return True

def thresholds(k,r,d):
    M=1;vals=[]
    for p in range(d):
        s=d-1-p;special=d==4 and s>=2
        C=1 if p==0 else M;bad=[]
        for m in range(1,min(k-r,k-s)+1):
            # Unlike the earlier recurrence, m=M is tested: the heavy step
            # may retain exactly M when the heavy row is not an own row.
            if p and m<M:bad.append(m);continue
            passed=any(tight_count(k-s,m,p,C,r,s,mode,special,False) for mode in (0,1))
            if not passed and s==0 and r==2:passed=binary_count(k,m,d,C)
            if not passed:bad.append(m);continue
            if special and not any(tight_count(k-s,m-1,p,C,r,s,mode,False,True) for mode in (0,1)):
                bad.append(m)
        M=1+max(bad,default=0);vals.append(M)
    return vals

def replay():
    cases=0;least=None
    for k in range(28,34):
        _,R,U=params(k)
        # Nonrobustness implies 2^h <= 1+k-r+h+r*2^U.
        for r in range(R+1):
            for h in range(k-r+1):
                if 2**h<=1+k-r+h+r*2**U:assert k-r-h>=4
        for r in range(1,R+1):
            a=[thresholds(k,r,d)[-1] for d in (2,3,4)]
            margin=k-r-sum(x-1 for x in a)
            assert margin>0,(k,r,a,margin)
            cases+=1
            key=(margin,k,r,a)
            least=key if least is None else min(least,key)
            print(k,r,a,margin)
    print('PASS',cases,'cases; minimum margin',least)

if __name__=='__main__':replay()
