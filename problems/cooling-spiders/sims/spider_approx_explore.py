"""Exploratory one-mixed normal form, not a proof."""
from itertools import combinations_with_replacement
import random

def pareto(states):
    ordered=sorted({(max(x,y),min(x,y)) for x,y in states},reverse=True)
    best=-1; out=[]
    for x,y in ordered:
        if y>best: out.append((x,y)); best=y
    return out

def pure_extend(x,y,L,c):
    yield max(x,(L+x+c)//2),y
    yield x,max(y,(L+y+c)//2)

def extend(x,y,L,c):
    yield from pure_extend(x,y,L,c)
    for a in range(x+1,(L+x+c)//2+1):
        lim=L+x+y+2*c-2*a
        b=lim//3 if lim<3*a else (lim-a)//2
        if b>y:yield a,b

def pure_dp(L,c):
    S=[(0,0)]
    for l in sorted(L): S=pareto(z for x,y in S for z in pure_extend(x,y,l,c))
    return max(x+y for x,y in S)

def exact_dp(L,c):
    L=tuple(sorted(L));m=len(L);dp={0:[(0,0)]}
    for mask in range(1,1<<m):
        S=[]
        for i,l in enumerate(L):
            if mask>>i&1:S.extend(z for x,y in dp[mask^(1<<i)] for z in extend(x,y,l,c))
        dp[mask]=pareto(S)
    return max(x+y for x,y in dp[(1<<m)-1])

def one_mix_sorted(L,c):
    best=pure_dp(L,c)
    for k,b in enumerate(L):
        pure=sorted(v for i,v in enumerate(L) if i!=k)
        for pos in range(len(pure)+1):
            S=[(0,0)]
            for i in range(len(pure)+1):
                if i==pos:S=pareto(z for x,y in S for z in extend(x,y,b,c))
                if i<len(pure):S=pareto(z for x,y in S for z in pure_extend(x,y,pure[i],c))
            best=max(best,max(x+y for x,y in S))
    return best

if __name__=='__main__':
    from spider_reduction import cooling
    N=0;gap=0;conj=0;gap_cl=0
    for m in range(2,7):
        for L in combinations_with_replacement(range(1,11),m):
            a=pure_dp(L,1);b=exact_dp(L,1);p=pure_dp(L,0);q=exact_dp(L,0)
            assert a<=b<=a+1 and p<=q<=p+1,(L,a,b,p,q)
            assert one_mix_sorted(L,1)==b and one_mix_sorted(L,0)==q,(L,a,b,p,q)
            gap+=max(b,q+1)>max(a,p+1);N+=1
            if sum(L)<=16:
                C,M=cooling(L);assert M==max(b,q+1)
                gap_cl=max(gap_cl,C-max(a,p+1))
        print(m,N,gap,gap_cl,flush=True)
    rng=random.Random(24328)
    for i in range(1000):
        L=[rng.randrange(1,100) for _ in range(rng.randrange(2,9))]
        for c in (0,1):
            a=pure_dp(L,c);b=exact_dp(L,c)
            assert a<=b<=a+1,(L,c,a,b)
            d=one_mix_sorted(L,c)
            if d!=b:print('one-mixed failure',L,c,a,b,d,flush=True);conj+=1
        if (i+1)%100==0:print('random',i+1,'one-mixed failures',conj,flush=True)
    print('PASS',N,1000,'pure manual gaps',gap,'one-mixed failures',conj)
