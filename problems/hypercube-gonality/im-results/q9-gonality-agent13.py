"""Exact Q9 arithmetic; no graph/divisor enumeration and no solver."""
from itertools import combinations
from math import comb
n=9
E=[[0,0]]; F=[{1:0}]
for k in range(1,n+1):
    m=1<<(k-1)
    en=[max(E[-1][a]+E[-1][s-a]+min(a,s-a)
            for a in range(max(0,s-m),min(m,s)+1)) for s in range(2*m+1)]
    fn={}
    for s in range(1,2*m+1):
        vals=[F[-1][s-u]+E[-1][u]+u for u in range(max(1,s-m),s//2+1)
              if s-u in F[-1]]
        if vals: fn[s]=min(en[s],max(vals))
    E.append(en);F.append(fn)
d=255
t=max(s for s in range(257) if n*s-2*E[n][s]<=d)
cheap=[s for s in F[n] if s<=t and n*s-2*F[n][s]<=d]
M=max(cheap);R=max(F[n][s]//n for s in cheap)
assert (t,M,R)==(85,83,27) and 3*t<512
assert all(n*s-2*E[n][s]>d for s in range(t+1,257))
for r in range(1,5):
    delta=8-(r-1).bit_length()
    lower=130+126-9*comb(delta,3)//4
    assert lower-M>=32*r
    print('second',r,lower)
order=[sum(1<<i for i in c) for k in range(n+1) for c in combinations(range(n),k)]
N=set();profile=[0]
for x in order[:M]:
    N.add(x);N.update(x^(1<<i) for i in range(n));profile.append(len(N))
for r in range(21,R+1):
    s=min(s for s in range(n+1,M+1) if F[n].get(s,-1)>=n*r)
    assert profile[s]>=M+4*r
    print('Harper first',r,s,profile[s])
best={r:999 for r in range(5,21)};vectors=0
def visit(f,remaining):
    global vectors
    k=len(f)
    if k==7:
        vectors+=1
        pairs=f[2]; weight=sum(i*v for i,v in enumerate(f))
        max_rank=min(20,weight//n,1<<(2*pairs//n))
        max_face=max(i for i,v in enumerate(f) if v)
        sub=(1<<max_face)*(1+n-max_face)+comb(n-max_face,2)
        higher=sum(max(((n-j)*f[j]+j)//(j+1),(n-j)*f[j]-comb(f[j],2))
                   for j in range(3,7))
        for r in range(5,max_rank+1):
            delta=8-(r-1).bit_length()
            independent=min(n*comb(delta,2)//3,(36-pairs)*(delta-1)//3)
            triple_shadow=max(84-independent,(7*pairs+2)//3,7*pairs-comb(pairs,2))
            lower=max(sub,46+triple_shadow+higher)
            best[r]=min(best[r],lower)
        return
    hi=min(remaining,comb(n,k),f[-1]*(n-k+1)//k,comb(f[-1],2)//comb(k,2))
    for v in range(hi+1):
        if v and any(f[j]<comb(k,j) for j in range(k)):continue
        visit(f+[v],remaining-v)
visit([1,9],M-10)
assert vectors==70290
for r,lower in best.items():
    assert lower>=M+4*r,(r,lower)
    print('elementary first',r,lower)
print('Q9: all exact bounds passed; relaxed vectors:',vectors)
