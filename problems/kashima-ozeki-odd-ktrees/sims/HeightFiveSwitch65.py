from fractions import Fraction as Q
from functools import lru_cache
from math import lcm

@lru_cache(None)
def nums(n,mode,special,plain):
    # mode 0: uniform bits, no free switches; mode 1: weight (1/2)^|X|.
    a=[]
    for p in range(n+1):
        g=0 if plain else min(p,n//2)
        z=Q(1,2)**p*Q(4,3)**g if mode==0 else Q(2,3)**p*Q(9,8)**g
        if mode and special and g:z*=Q(8,7)
        a.append(min(Q(1),z))
    D=lcm(*(x.denominator for x in a))
    return D,tuple(x.numerator*(D//x.denominator) for x in a)

def advance(dp,gains,num,budget):
    for _ in range(min(num,budget)):
        old=dp;dp=old.copy()
        for c,g in enumerate(gains[1:],1):
            for i in range(c,budget+1):
                v=old[i-c]
                if v>=0 and v+g>dp[i]:dp[i]=v+g
    return dp

@lru_cache(None)
def count(krows,n,p,C,r,s,mode,special=False,plain=False):
    if n<1 or n>krows or C<1:return False
    F=max(r-s,0) if mode else 0
    W=min(F,krows-n) # maximum number of remaining weighted (free-face) rows
    D,a=nums(n,mode,special,plain);C=min(C,n)
    goal=D*2**F
    base=(krows-n+W+1)*a[n]+n*a[n-1] # + invalid empty assignment
    if p==0:return base<goal
    budget=p*n
    G0=[a[n-c]-a[n] for c in range(C+1)]
    G1=[a[n-1-c]-a[n-1] for c in range(C)]
    G2=[2*g for g in G0]
    ratio=max((Q(g,c) for G in (G0,G1,G2) if G is not G2 or W for c,g in enumerate(G[1:],1)),default=Q(0))
    if base+budget*ratio<goal:return True
    dp=[0]+[-1]*budget
    if s==0:
        assert krows-n>=r
        # All first-face omissions, one per rep, go to these r rows.
        dp=advance(dp,G2 if mode else G0,r,budget)
        dp=[v if i>=n else -1 for i,v in enumerate(dp)]
        dp=advance(dp,G0,krows-n-r,budget)
    else:
        dp=advance(dp,G2,W,budget)
        dp=advance(dp,G0,krows-n-W,budget)
    dp=advance(dp,G1,n,budget)
    best=max(dp)
    return best<0 or base+best<goal

def thresholds(k,r,d):
    M=1;vals=[]
    for p in range(d):
        s=d-1-p;special=d==4 and s>=2
        C=1 if p==0 else M
        bad=[]
        for m in range(1,min(k-r,k-s)+1):
            if p and m<=M:bad.append(m);continue
            # Either retain all reps (at most one possibly odd forbidden
            # pattern in a >=2-variable adjacent-to-y subgroup), or all
            # adjacent-to-y subgroups of size <=1 and one witness rep
            # discarded. Nonadjacent reps are unconstrained singleton bits.
            # In the latter case no forbidden patterns remain.
            if not any(count(k-s,m,p,C,r,s,mode,special,False) for mode in (0,1)):
                bad.append(m);continue
            if special and not any(count(k-s,m-1,p,C,r,s,mode,False,True) for mode in (0,1)):
                bad.append(m)
        M=1+max(bad,default=0);vals.append(M)
    return vals

def params(k):
    e=k.bit_length();R=e if 2**e<=k+1+e else e-1;U=e if 2**e<=k+e else e-1
    return e,R,U

def report(k):
    e,R,U=params(k)
    cases=[]
    for r in range(1,R+1):
        vals=[thresholds(k,r,d) for d in (2,3,4)]
        cap=sum(x[-1]-1 for x in vals)
        cases.append((r,k-r-cap,[x[-1] for x in vals]))
    return k,k>=R*(1+U)+4,cases

def replay():
    min_margin=10**9;arg=None;cases=0
    for k in range(34,145):
        _,witness,rs=report(k)
        assert witness,k
        for r,margin,M in rs:
            assert margin>0,(k,r,margin,M)
            cases+=1
            if margin<min_margin:min_margin=margin;arg=(k,r,M)
    print('finite interval 34..144 PASS:',cases,'(k,r) cases; minimum margin',min_margin,'at',arg)
    # Arithmetic verification of the direct-root tail for e=8,9,10.
    # For e>=11 the analytic polynomial/exponential inequality in the
    # manuscript handles every k; these small bit-length blocks are exact.
    for k in range(145,1024):
        e,R,U=params(k)
        P=[]
        for d in (2,3,4):
            a=(4*(d-1)-1).bit_length()
            P.append(min(d*e,max(e+2,2*(a+1))+(d-1)*(a+1)-1))
        assert R*(1+U+P[0])+5<=k,(k,'witness')
        assert k-R>sum(P),(k,'depth cap')
    print('direct-root tail arithmetic 145..1023 PASS')

if __name__=='__main__':replay()
