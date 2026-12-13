# Enumerate realizable lower-layer relation patterns after Frobenius normalization.
# Patterns from the exact lower_class30.cpp output, as lists of canonical type IDs.
from collections import Counter
from functools import lru_cache
import sys

def canonical(r,j):
    r%=11; j%=20; assert r
    if r>5:r,j=11-r,(-j)%20
    return 20*(r-1)+j

def conj(p,a):
    return tuple(sorted(canonical((x//20+1)*a,x%20) for x in p))

def dist(r,j):
    v=[canonical(r,j+4*a) for a in range(5)]
    z=canonical(5*r,5*j);v.append(z//20*20+(z%20+10)%20)
    return tuple(sorted(v))

patterns6=sorted({dist(r,j) for r in range(1,6) for j in range(4)})
patterns10=set()
for l in open(sys.argv[1]):
    if l.startswith('NEW '):patterns10.add(tuple(map(int,l.split()[1:])))
assert len(patterns10)==34
patterns10=sorted({conj(p,a) for p in patterns10 for a in range(1,11)})
assert len(patterns6)==20
print('PATTERNS',len(patterns6),len(patterns10),flush=True)
# For a fixed actual lower cut mass and leaf count, list the two possible types.
ms=[m for m in range(11,726,11) if m%121]
rows=[(m,[[canonical((1089*(l-s)-m)//11,1089*(l-s)-m) for s in (0,1)] for l in range(1,5)]) for m in ms]

def solve(p):
    c=Counter(p); types=list(c); n=len(types); radix=[c[t]+1 for t in types]
    stride=[1]*n
    for i in range(1,n):stride[i]=stride[i-1]*radix[i-1]
    goal=sum(c[t]*stride[i] for i,t in enumerate(types)); assert goal+1==__import__('math').prod(radix)
    lookup={t:i for i,t in enumerate(types)}
    # State (mixed-radix counts, leafcount) -> latest feasible first mass.
    # If two prefixes share a state at the same scanned mass, the later start dominates.
    dp={(0,0):0}; width=10**9; minl=10**9; witness=None
    for m,ts in rows:
        opts=[(l,lookup[t]) for l,tt in enumerate(ts,1) for t in set(tt) if t in lookup]
        if not opts:continue
        new={}
        for (code,l0),start in dp.items():
            for l,i in opts:
                if l<l0 or code//stride[i]%radix[i]>=radix[i]-1:continue
                cc=code+stride[i]; st=start or m
                if cc==goal:
                    if m-st<width: width=m-st; witness=(st,m)
                    continue
                if st>new.get((cc,l),-1):new[cc,l]=st
        for k,st in new.items():
            if st>dp.get(k,-1):dp[k]=st
    return width,witness
for k,patterns in [(6,patterns6),(10,patterns10)]:
    w=Counter();examples={}
    for p in patterns:
        z,ex=solve(p);w[z]+=1;examples.setdefault(z,(p,ex))
    print('WIDTHS',k,sorted(w.items()),flush=True)
    print('EXAMPLES',k,examples,flush=True)
