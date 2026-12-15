"""Exact peak-block gains and twenty-point residual certificate.
Read with twenty-point-40-52-agent90.md. No solver or external dependencies.
"""
from itertools import combinations,product
from functools import lru_cache
from collections import Counter
from peak_energy_agent90 import profiles,surviving_rows

def H(z):
    t=2*((z+1)//2)
    return t*(t-2)

@lru_cache(None)
def gain(lows,cap):
    # Independent relaxation at one output. All possible actual local
    # E-values are included, even if they violate other output constraints.
    return min(H(sum(x))-sum(map(H,x))
               for x in product(*(range(v,cap+1) for v in lows)))

def peak_cases(k):
    for d in range(1,k):
        base=[0]+[1<<i for i in range(d)]
        left=[x for x in range(1<<d) if x not in base]
        for extra in combinations(left,k-d-1):
            C=base+list(extra)
            E=[0]*(1<<d)
            E[0]=k-1
            D=Counter(a^b for a,b in combinations(C,2))
            for v,n in D.items():
                E[v]=2*n-1
            if max(E)>k-1 or sum(E)>32:
                continue
            g=0
            for z in range(1<<d):
                lows=tuple(sorted(E[z^c] for c in C))
                g+=gain(lows,k-1)
            yield d,C,D,g

def main():
    mins={}
    for k in (3,4,5,6):
        cases=list(peak_cases(k))
        mins[k]=min(g for d,C,D,g in cases)
        print("peak",k,"normalized cases",len(cases),"gain",mins[k])
    assert mins=={3:32,4:96,5:280,6:496}
    # With at most three high coefficients (including the peak itself),
    # a six-set may have at most two repeated pair directions.
    sidon=[(d,C) for d,C,D,g in peak_cases(6)
           if sum(n>=2 for n in D.values())<=2]
    assert len(sidon)==2
    assert {d for d,C in sidon}=={4,5}
    assert all(len({a^b for a,b in combinations(C,2)})==15
               for d,C in sidon)
    counts={}
    for t,K,h,prof in profiles():
        if t!=20 or K<64:
            continue
        k=1+max(i+1 for i,n in enumerate(prof) if n)
        key=(K,h,k)
        if key not in counts:
            rows=list(surviving_rows(K,h,Mmax=8,block=mins[k],collision=True))
            counts[key]=len(rows)
        print(prof,"K",K,"h",h,"peak",k,"rows",counts[key])
    remaining={prof for t,K,h,prof in profiles() if t==20 and K>=64
               and counts[K,h,1+max(i+1 for i,n in enumerate(prof) if n)]}
    assert remaining=={(19,0,0,2,1),(18,0,0,1,2),(17,0,0,0,3)}
    assert {key:v for key,v in counts.items() if v}=={
        (76,40,6):1,(84,56,6):3,(92,72,6):9}
    print("PASS: exactly three residual profiles, all with six-point Sidon peaks")

if __name__=="__main__":
    main()
