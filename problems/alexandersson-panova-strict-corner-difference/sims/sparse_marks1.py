"""Exact ambient-order-independent abstraction for sparse uniform marked tails.
No external packages. Each feasible subset DP is a complete linear-extension
minimum, not a random search. See ../im-results/hrv-layer-review-agent1.md.
"""
from itertools import product, accumulate
from collections import Counter

def cases(k):
    for a in product(range(k), repeat=k):
        if any(a[(i+1)%k] < a[i]-1 for i in range(k)):
            continue
        out = [sum(1 << ((i+d)%k) for d in range(1,a[i]+1)) for i in range(k)]
        if any(out[i]>>j&1 and out[j]>>i&1 for i in range(k) for j in range(i)):
            continue
        marks = []
        for i in range(k):
            if a[i] >= k-1 or a[(i+1)%k] < a[i]:
                continue
            j = (i+a[i]+1)%k
            if not (out[j]>>i&1):
                marks.append((i,j))
        assert len({j for i,j in marks}) == len(marks)
        for mask in range(1 << len(marks)):
            pred = [0]*k
            chosen = tuple(i for b,(i,j) in enumerate(marks) if mask>>b&1)
            for b,(i,j) in enumerate(marks):
                if mask>>b&1:
                    pred[j] |= 1<<i
            dp = [100]*(1<<k)
            dp[0] = 0
            for s in range(1<<k):
                if dp[s] == 100:
                    continue
                for i in range(k):
                    if s>>i&1 or pred[i]&~s:
                        continue
                    d = s | 1<<i
                    dp[d] = min(dp[d],dp[s]+(out[i]&s).bit_count())
            if dp[-1] < 100:
                yield a,chosen,dp[-1]

def canon(a,m):
    p = tuple(zip(a,(int(i in m) for i in range(len(a)))))
    return min(p[i:]+p[:i] for i in range(len(a)))

witnesses = [
    ((1,1,1,2,3,2),(0,1,2,3),(2,3,2,3,1,1),5),
    ((1,1,1,3,2,2),(0,1,2,4),(3,2,3,2,1,1),5),
    ((1,1,2,2,2,2),(0,1,2,3,4),(1,2,1,1,1,1),3),
    ((1,1,2,2,3,2),(0,1,2,3),(1,3,1,2,1,1),4),
    ((1,1,3,2,2,2),(0,1,3,4),(1,3,1,1,1,2),4),
    ((1,1,3,2,3,2),(0,1,3),(1,4,1,2,1,2),5),
]
def main():
    for k,N,B in [(2,5,0),(3,32,1),(4,204,2),(5,1318,4),(6,8454,6)]:
        hist=Counter(); ties=Counter()
        for a,m,v in cases(k):
            hist[v]+=1
            if k==6 and v==6:
                ties[canon(a,m)]+=1
        assert sum(hist.values())==N and max(hist)==B
        print(k,dict(sorted(hist.items())))
        if k==6:
            assert ties==Counter({canon(a,m):6 for a,m,g,e in witnesses})
    for a,m,g,e in witnesses:
        n=sum(g);T=tuple(accumulate((0,)+g[:-1]))
        assert n>=2*e
        induced=tuple(sum(0<(v-u)%n<e for v in T) for u in T)
        internal=tuple(i for i,u in enumerate(T) if (u+e)%n in T)
        assert induced==a and internal==m
        print("realized",a,m,n,e,T)
if __name__=="__main__":
    main()
