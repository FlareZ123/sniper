"""Exact local reciprocal certificate for the ordinary six-vertex types."""
from fractions import Fraction as R
from itertools import combinations, permutations
DATA = [
    ("03 12 13 23", "32/89 29/57 29/57 38/61"),
    ("01 02 03 12 23", "49/89 40/89 49/89 40/89"),
    ("04 14 24 34", "52/97 52/97 52/97 52/97 60/97"),
    ("04 13 23 34", "41/99 40/89 40/89 49/89 41/70"),
    ("04 14 23 24 34", "29/70 29/70 1/2 1/2 58/99"),
    ("01 02 04 12 23", "49/89 40/89 49/89 40/89 40/89"),
    ("01 12 13 14 23 24", "38/83 45/83 45/83 38/83 38/83"),
    ("03 04 13 14 23 24 34", "45/97 45/97 45/97 15/28 15/28"),
    ("01 12 14 15 23", "13/28 52/97 58/99 29/70 13/28 13/28"),
    ("01 02 03 34 35", "49/89 40/89 40/89 49/89 40/89 40/89"),
    ("05 15 25 34 35 45", "31/71 31/71 31/71 1/2 1/2 31/55"),
    ("03 04 14 24 34 35", "38/83 38/83 38/83 45/83 45/83 38/83"),
    ("04 13 14 23 24 34 45", "45/97 13/28 13/28 52/97 52/97 45/97"),
    ("01 12 14 15 23 24 25", "13/28 52/97 52/97 13/28 45/97 45/97"),
    ("01 02 12 13 14 23 24 25", "15/32 17/32 17/32 15/32 15/32 15/32"),
    ("01 04 05 14 15 24 25 34 35 45", "23/66 23/66 31/77 31/77 9/20 9/20"),
    ("01 02 03", "1399/2029 5178/9583 5178/9583 5178/9583"),
    ("01 03 12", "5333/9104 1393/2378 3771/9104 985/2378"),
    ("01 02 03 04", "2391/3811 2202/4159 2202/4159 2202/4159 2202/4159"),
    ("01 02 03 04 12 13 14 23", "2564/5691 2564/5691 2089/5354 2089/5354 2785/8742"),
    ("01 02 03 04 05 12 13 14", "3139/5884 3139/5884 2745/5884 2745/5884 2745/5884 2745/5884"),
    ("01 02 03 04 05 12 13 23", "3095/6109 2614/6661 2614/6661 2614/6661 2374/7511 2374/7511"),
    ("01 02 03 04 05 12 14 23", "2921/5946 4047/9745 4047/9745 1671/4928 1671/4928 3025/5946"),
    ("01 02 03 05 12 13 14 23", "2579/5712 2579/5712 3647/9327 1941/4964 3011/9560 3011/9560"),
    ("01 02 04 05 12 13 14 23", "4412/9767 2985/6608 2927/7482 505/1581 3828/9919 3828/9919"),
    ("01 02 03 04 05 12 13 14 23", "4451/9367 1655/3894 2497/6784 2497/6784 1175/3231 1175/3231"),
    ("01 02 03 04 05 14 15 23", "4364/8557 3901/9875 1864/5779 1864/5779 3442/7651 3442/7651"),
    ("01 02 04 05 12 14 15 23", "943/2052 943/2052 671/1686 943/4104 2838/6263 2838/6263"),
    ("01 03 04 05 12 14 15 23", "2891/6361 1433/3153 3027/9419 1809/5629 3155/7038 3155/7038"),
    ("01 02 03 04 05 12 14 15 23", "4409/9226 3013/7049 1993/5384 2991/9896 4139/9802 4139/9802"),
]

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
    totals = [0,0,0,0]
    failures=[]
    for n in range(3,7):
        counts = [0,0,0,0]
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
            counts[0]+=1
            if n==3 and m==3 or n==6 and (sorted(d) in ([1,1,1,1,1,5],[2,2,2,2,5,5]) or d==[3]*6 and any(s.bit_count()==3 and not g&internal[s] for s in range(1<<n))):
                counts[1]+=1;continue
            es=[(g&internal[s]).bit_count() for s in range(1<<n)]
            good=[s for s in range(1<<n) if s.bit_count()<=2 or es[s]==0]
            w=[sum(d[v] for v in range(n) if s>>v&1) for s in good]
            M=max(w)
            if all(50*(8*m*m*M-4*m*m*a)-27*es[s]*M*M >=225*(m-1)*M*M for a,s in zip(w,good)):
                counts[2]+=1;continue
            t=lookup.get((n,g))
            if t:
                base=R(4,9)*sum(d[v]/t[v] for v in range(n))
                coef=[R(2,9)*d[v]/t[v]**2 for v in range(n)]
                if all(base-sum(coef[v] for v in range(n) if s>>v&1)-R(3,25)*es[s]>=m-1 for s in good):
                    counts[3]+=1;continue
            failures.append((n,g))
        print(n,*counts, 'uncovered',counts[0]-sum(counts[1:]))
        totals=[a+b for a,b in zip(totals,counts)]
    print('total',*totals, 'uncovered',len(failures))
    assert not failures, failures[:10]
    assert totals[0]==28262 and totals[1]==32
    print('PASS')
if __name__=='__main__':main()
