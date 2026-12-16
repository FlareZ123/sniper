"""Exact rank-cloning witness replay, no numerical premise in the theorem."""
from itertools import product, combinations

def count(w,p):
    m=max(p)+1; total=0
    for labels in combinations(sorted(set(w)),m):
        pat=tuple(labels[r] for r in p)
        dp=[1]+[0]*len(p)
        for x in w:
            for j in range(len(p)-1,-1,-1):
                if pat[j]==x: dp[j+1]+=dp[j]
        total+=dp[-1]
    return total

def construct(p,i):
    m=max(p)+1; alpha=[p.count(r) for r in range(m)]; b=min(alpha)
    high=[r for r,a in enumerate(alpha) if a>b]
    if not high: raise ValueError("equal multiplicities")
    bounds=[-1]+high+[m]
    g=next(j for j in range(len(bounds)-1) if bounds[j+1]>bounds[j]+1)
    s=bounds[g]+1; rg=bounds[g+1]-s
    order=list(range(s,s+i))
    if rg>=2:
        pair=tuple(x-s for x in p if x in (s,s+1))
        if pair==(0,1)*b: order.reverse()
    w=tuple(y for x in p for y in
            (order if x==s else [x+(i-1 if x>s else 0)]))
    counts=tuple(w.count(x) for x in range(m+i-1))
    hs=[alpha[r] for r in high]; low=[b]*(m+i-1-len(hs))
    g2=(g+1)%(len(hs)+1)
    swapped=tuple(hs[:g2]+low+hs[g2:])
    assert sorted(counts)==sorted(swapped)
    assert not any(all(swapped[x]>=alpha[r] for r,x in enumerate(sub))
                   for sub in combinations(range(len(swapped)),m))
    return w,swapped

def test(maxk=6):
    n=0
    for k in range(2,maxk+1):
        for m in range(2,k+1):
            for p in product(range(m),repeat=k):
                if len(set(p))!=m or len({p.count(r) for r in range(m)})==1:
                    continue
                for i in range(1,5):
                    w,swapped=construct(p,i)
                    assert count(w,p)==i,(p,i,w)
                    n+=1
        print(k,n,flush=True)
    print("PASS",n)

def words(cs):
    if not sum(cs): yield (); return
    for j,c in enumerate(cs):
        if c:
            ns=list(cs); ns[j]-=1
            for t in words(ns): yield (j,)+t

def check_abba():
    answers=[]
    for cs in [(3,2,2),(2,3,2)]:
        n=avoid=0
        for w in words(cs):
            n+=1
            hit=False
            for idx in combinations(range(len(w)),4):
                a,b,c,d=(w[j] for j in idx)
                if a==d and b==c and a<b:
                    hit=True; break
            avoid+=not hit
        assert n==210
        answers.append(avoid)
    assert answers==[95,93]
    print("ABBA avoidance",answers)

if __name__=="__main__":
    test()
    check_abba()
