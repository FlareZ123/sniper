"""Independent exact arithmetic for C4; no palette or tuple enumeration."""
from itertools import combinations_with_replacement
from math import prod
N = 297
f2 = [0] + [min(a + (n+a-1)//a for a in range(1,n+1)) for n in range(1,N+1)]
def lower(prev):
    out = [0] + [10**6]*N
    for m in range(1,N+1):
        dp = [0] + [10**6]*(N-m)
        for k in range(1,N-m+1):
            dp[k] = min(dp[k-i] + prev[i] for i in range(1,min(k,m)+1))
        for n in range(m,N+1):
            out[n] = min(out[n],m+prev[m]+dp[n-m])
    return out
f3,f4 = None,None
f3 = lower(f2)
f4 = lower(f3)
assert all(f3[n]>=n for n in range(1,33)) and f3[33]==32
assert all(f4[n]>=n for n in range(1,289)) and f4[289]==288
assert f3[64]==48

def partitions(n,a,lo=33):
    if a==1:
        if n>=lo: yield (n,)
        return
    for x in range(lo,n//a+1):
        for tail in partitions(n-x,a-1,x): yield (x,)+tail
counts=[]
for e in range(289,N+1):
    profiles = [(p,e-1-max(p)-sum(f3[x] for x in p))
                for a in range(5,e//33+1) for p in partitions(e,a)
                if max(p)+sum(f3[x] for x in p)<e]
    counts.append(len(profiles))
    assert profiles and all(len(p)==5 for p,s in profiles)
    if e<=293:
        assert all(p.count(64)>s and p[-4]>=62 and p[-1]+s<=66 for p,s in profiles)
        if e==289: assert profiles==[((33,64,64,64,64),0)]
    else:
        assert all(p[-1]+s<=(65 if e<=295 else 66) for p,s in profiles)
    print(e,len(profiles),max(p[-1]+s for p,s in profiles))
assert counts==[1,4,2,2,3,14,42,52,50]
# Direct 24 arithmetic checks complement the kernel-checkable Lean file.
for r in combinations_with_replacement(range(1,6),4):
    if prod(r)<294: continue
    k,l=r.count(5),r.count(3)
    for e in range(294,298):
        s=305-e; B=65 if e<=295 else 66
        all_gap=66*(sum(r)-s)-(k*(8*B-e)-12-l*e)
        five_gap=33*(2*(sum(r)-s)-(sum(r)-5*k))-4*k*(5*B-e)
        assert all_gap>0 or (k>=3 and five_gap>0)
print('C4 profile and overlap arithmetic PASS')
