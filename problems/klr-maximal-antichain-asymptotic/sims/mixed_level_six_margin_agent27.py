"""Quantitative extension of the pinned Critic local tangent certificate.

Run: python3 problems/klr-maximal-antichain-asymptotic/sims/mixed_level_six_quantitative_agent27.py
All arithmetic is exact. Import the original rational templates unchanged.
"""
from fractions import Fraction as R
from itertools import combinations, permutations
from mixed_level_six_discharge_critic import DATA

def main():
    lookup = {}
    for edges, tangent in DATA:
        t = tuple(map(R, tangent.split()))
        n = len(t)
        edges = [tuple(map(int, e)) for e in edges.split()]
        idx = {e:i for i,e in enumerate(combinations(range(n),2))}
        for p in permutations(range(n)):
            g = sum(1 << idx[tuple(sorted((p[u],p[v])))] for u,v in edges)
            lookup[n,g] = tuple(t[p.index(j)] for j in range(n))
    max_ratio = [R(0), R(0)]
    min_slack = [R(100), R(100)]
    counts = [0,0]
    for n in range(3,7):
        pairs = list(combinations(range(n),2))
        bits = [(1<<u)|(1<<v) for u,v in pairs]
        internal = [sum(1<<i for i,b in enumerate(bits) if s&b==b)
                    for s in range(1<<n)]
        for g in range(1<<len(pairs)):
            m = g.bit_count()
            if m < 2: continue
            d = [0]*n
            for i,(u,v) in enumerate(pairs):
                if g>>i&1: d[u]+=1; d[v]+=1
            if min(d)==0: continue
            es = [(g&ins).bit_count() for ins in internal]
            good = [s.bit_count()<=2 or es[s]==0 for s in range(1<<n)]
            if (n==3 and m==3 or n==6 and
                (sorted(d) in ([1,1,1,1,1,5],[2,2,2,2,5,5]) or
                 d==[3]*6 and any(s.bit_count()==3 and es[s]==0
                                   for s in range(1<<n)))):
                continue
            w = [sum(d[v] for v in range(n) if s>>v&1)
                 for s in range(1<<n)]
            M = max(w[s] for s in range(1<<n) if good[s])
            D = 225*M*M
            neg = [(m-1)*D-50*(8*m*m*M-4*m*m*a)+27*e*M*M
                   for a,e in zip(w,es)]
            if all(neg[s]<=0 for s in range(1<<n) if good[s]):
                counts[0]+=1
                for s in range(1<<n):
                    if good[s]:
                        min_slack[0]=min(min_slack[0],R(-neg[s],D))
                    else:
                        max_ratio[0]=max(max_ratio[0],R(neg[s],D*es[s]))
                continue
            t = lookup[n,g]
            base = R(4,9)*sum(d[v]/t[v] for v in range(n))
            coef = [R(2,9)*d[v]/t[v]**2 for v in range(n)]
            counts[1]+=1
            for s in range(1<<n):
                num = m-1-base+sum(coef[v] for v in range(n) if s>>v&1)+R(3,25)*es[s]
                if good[s]:
                    assert num<=0, (n,g,s,num)
                    min_slack[1]=min(min_slack[1],-num)
                else:
                    max_ratio[1]=max(max_ratio[1],num/es[s])
    assert counts==[24161,4069], counts
    assert max_ratio==[R(287,100),R(3745973692,1029447225)], max_ratio
    assert max(max_ratio)<4
    assert min_slack==[R(44,675),R(4115360659,212871991275)], min_slack
    print("minimum admissible slack",*[str(x) for x in min_slack])
    print("uniform",counts[0],max_ratio[0])
    print("template",counts[1],max_ratio[1])
    print("PASS")

if __name__=="__main__":
    main()
