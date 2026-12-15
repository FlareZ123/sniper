"""Exact finite checks of the compatible-class ideal translation injection."""
from itertools import product
from collections import defaultdict
from fractions import Fraction

def words(d,q):
    m=d+1
    for ks in product(range(1,q+1),repeat=d):
        a=(0,)+tuple(i+m*k for i,k in enumerate(ks,1))
        if all(a[i]+a[j]>=a[(i+j)%m] for i in range(1,m) for j in range(i,m)):
            yield a

def verify_pair(s,t,good,exceptional,truncate):
    m=len(s)
    if any(s[i]!=t[i] for i in exceptional):return None
    goodset=set(good)
    if any(t[i]+s[j]<t[(i+j)%m] for i in good for j in good
           if (i+j)%m in goodset):return None
    h=min(good,key=t.__getitem__); w=t[h]
    # Minimum over all seeds plus each of the actual S Apéry minima.
    a=[10**9]*m
    for i in good:
        for j in range(m):
            r=(i-h+j)%m
            a[r]=min(a[r],t[i]-w+s[j])
    assert a[0]==0
    assert all(0<=a[i]<=s[i] and a[i]%m==i for i in range(m))
    assert all(a[i]+s[j]>=a[(i+j)%m] for i in range(m) for j in range(m))
    assert all(a[(i-h)%m]==t[i]-w for i in good)
    if truncate:
        a=[min(v,2*m+i) for i,v in enumerate(a)]
        assert all(a[i]<=2*m+i for i in range(m))
        assert all(a[i]+s[j]>=a[(i+j)%m] for i in range(m) for j in range(m))
        assert all(a[(i-h)%m]==t[i]-w for i in good)
    return (h,w,tuple(a))

def run():
    assert Fraction(31,20)**3<4
    total=0; truncated=0; strict=0; unequal=0; degenerate=0
    for d,q in [(1,4),(2,4),(3,4),(4,3),(4,4),(5,3)]:
        ws=list(words(d,q))
        for e in range((1<<d)-1):
            exc=[i for i in range(1,d+1) if e>>(i-1)&1]
            good=[i for i in range(1,d+1) if not e>>(i-1)&1]
            groups=defaultdict(list)
            for w in ws:groups[tuple(w[i] for i in exc)].append(w)
            for group in groups.values():
                for s in group:
                    images={}
                    for t in group:
                        small=all(v//(d+1)<=3 for v in s+t)
                        result=verify_pair(s,t,good,exc,small)
                        if result is None:continue
                        assert result not in images or images[result]==t
                        images[result]=t
                        total+=1
                        truncated+=small
                        strict+=bool(exc)
                        unequal+=s!=t
                        degenerate+=any(i in good and (2*i)%(d+1) in good for i in good)
        print("length",d,"q",q,"valid words",len(ws))
    assert total>0 and truncated>0 and strict>0 and unequal>0 and degenerate>0
    print("PASS compatible pairs",total,"restricted ideal checks",truncated,
          "nonempty exceptional cases",strict,"distinct word pairs",unequal,
          "equal-input coverage",degenerate)

if __name__=="__main__":run()
