"""Exact composition succession rule for 14-2-3, compared with semi-Baxter."""
from collections import Counter

def children(b):
    m=0
    for i,s in enumerate(b):
        for t in range(1,s+1):
            yield (m+1,t)+b[i+1:]
        m+=s
    yield (m+1,)

def semi(h,k):
    for i in range(1,h+1):
        yield i,k+1
    for j in range(1,k+1):
        yield h+j,k+1-j

if __name__=="__main__":
    a=Counter({(1,):1});s=Counter({(1,1):1})
    for n in range(1,17):
        print(n,sum(a.values()),sum(s.values()),len(a),flush=True)
        assert sum(a.values())==sum(s.values())
        if n==16:break
        aa=Counter();ss=Counter()
        for b,m in a.items():
            for c in children(b):aa[c]+=m
        for b,m in s.items():
            for c in semi(*b):ss[c]+=m
        a,s=aa,ss
