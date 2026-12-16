#!/usr/bin/env python3
"""Exact component-profile certificate for d=7, slack >=2.
No external packages, numerical LP, field ranks, or graph samples.
"""
from functools import lru_cache
from collections import Counter
from itertools import product
D, L, SCALE = 7, 16, 420

def partitions(n, cap):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, cap), 0, -1):
            for tail in partitions(n-a, a):
                yield (a,) + tail

def cross(a):
    return (sum(a)**2-sum(x*x for x in a))//2

@lru_cache(None)
def cut_cost(x, y):
    # 420*y*F_7(x,y): uncapped cost for a cut, no rounding.
    dp = [0] + [10**9]*x
    for n in range(1, x+1):
        dp[n] = min(dp[n-a]+(SCALE*y//(8-a) if a<=7
                              else SCALE*(y+a-7)) for a in range(1,n+1))
    return dp[x]

@lru_cache(None)
def capped(x):
    dp = [0] + [10**9]*x
    for n in range(1, x+1):
        dp[n] = min(dp[n-a]+(SCALE//(8-a) if a<=7 else SCALE)
                    for a in range(1,n+1))
    return dp[x]

def upper_cross(profile, p):
    # Exact knapsack upper bound: a block of cost c has 7+c vertices.
    # For a subprofile it can use at most min(7+c,sum(profile)).
    # Water filling minimizes the within-part pair count.
    q = sum(profile)
    marg = sorted(i for a in profile for i in range(a))
    cum = [0]
    for i in marg:
        cum.append(cum[-1]+i)
    val = [0]
    for c in range(1,p+1):
        m = min(7+c,q)
        val.append(m*(m-1)//2-cum[m])
    dp = [0]*(p+1)
    for j in range(1,p+1):
        dp[j] = max(dp[j-c]+val[c] for c in range(1,j+1))
    return dp[p]

def basic(profile,p):
    q = sum(profile)
    sums = 1
    for a in profile:
        sums |= sums << a
    for x in range(1,q//2+1):
        if (sums >> x) & 1:
            y = q-x
            if x>=7 and x*y>16*p:
                return False
            if max(cut_cost(x,y),cut_cost(y,x))>SCALE*p:
                return False
    for j in range(2,len(profile)+1):
        pref = profile[:j]
        if cross(pref)>upper_cross(pref,p):
            return False
    return True

def sufficient(profile,p):
    q = sum(profile)
    y = profile[0]
    x = q-y
    t = max(0,p+7-y)
    e = q-p-14
    if y>=p+7 or x<=10:
        return True
    if y>=7 and p*SCALE-y*capped(x)<2*SCALE:
        return True
    if y>=8 and (e+1)*y>(16-y)*(t-1):
        return True
    return False

@lru_cache(None)
def groups(profile,g):
    states = {(0,)*g}
    for a in profile:
        states = {tuple(sorted(v[:j]+(v[j]+a,)+v[j+1:]))
                  for v in states for j in range(g)}
    return states

def balanced_cross(n,g):
    a,r = divmod(n,g)
    return (n*n-(g-r)*a*a-r*(a+1)*(a+1))//2

def scalar_checks():
    for c in range(1,30):
        for g,M,gap in [(3,21,15),(4,24,18)]:
            assert balanced_cross(7+c,g)<=M*c
            if c>=2:
                assert balanced_cross(7+c,g)<=M*c-gap
    for a in product(range(9),repeat=3):
        if sum(a)!=8: continue
        loss=21-cross(a)
        assert loss>=0
        for i in range(3):
            for j in range(i):
                assert a[i]*a[j]>=6-2*loss
                assert 2*a[i]*a[j]<=18+3*loss
        if loss==0:
            assert sorted(a)==[2,3,3]
    for a in product(range(9),repeat=4):
        if sum(a)!=8: continue
        loss=24-cross(a)
        assert loss>=0
        for z in a:
            assert z*(8-z)<=12+3*loss
        if loss==0:
            assert a==(2,2,2,2)
    for m in range(14):
        assert (20-m)**2<=24*(18-m)
    for m in range(18):
        assert (24-m)**2<36*(19-m)

def eliminate(profile,p):
    q=sum(profile)
    # Use any 3- or 4-way coarsening. Near equality forces p singleton
    # tight blocks, and the total duplicate coverage is at most delta.
    for g,M,gap in [(3,21,15),(4,24,18)]:
        for v in groups(profile,g):
            delta=M*p-cross(v)
            if not (0<=delta<min(M,gap)): continue
            if g==3:
                for i in range(3):
                    for j in range(i):
                        need=v[i]*v[j]
                        if 2*need>18*p+3*delta or need+delta<6*p-2*delta:
                            return 'near-equality contradiction'
            else:
                if any(z*(q-z)>12*p+3*delta for z in v):
                    return 'near-equality contradiction'
    # Exact (8,12,12) 3-cut, with an actual size-12 component kept alone.
    if q==32 and p==16 and profile[0]==12 and (8,12) in groups(profile[1:],2):
        return '12-component rank theorem'
    # Exact (8,8,8,8) 4-cut, with an actual size-8 component kept alone.
    if q==32 and p==16 and profile[0]==8 and (8,8,8) in groups(profile[1:],3):
        return '8-component rank theorem'
    if q==32 and p==16 and profile==(4,)*8:
        return 'orthogonality contradiction'
    return None

def main():
    scalar_checks()
    count=Counter(); survivors=[]
    for q in range(25,45):
        p=q-16  # Upper budget for all e>=2; smaller p only strengthens filters.
        for profile in partitions(q,15):
            if len(profile)<3: continue
            count['profiles']+=1
            if not basic(profile,p):
                count['cut/pair']+=1; continue
            if sufficient(profile,p):
                count['earlier saturation']+=1; continue
            if any(cross(v)>21*p for v in groups(profile,3)):
                count['3-cut']+=1; continue
            if any(cross(v)>24*p for v in groups(profile,4)):
                count['4-cut']+=1; continue
            tag=eliminate(profile,p)
            if tag is None: survivors.append((q,p,profile))
            else: count[tag]+=1
    print(dict(sorted(count.items())))
    print('residual:',survivors)
    assert count['profiles']==359097
    assert sum(v for k,v in count.items() if k!='profiles')==count['profiles']
    assert not survivors

if __name__=='__main__':
    main()
