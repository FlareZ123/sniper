#!/usr/bin/env python3
# Exact finite lemmas used by review-b35-and-upper78.md. Python stdlib only.
from itertools import combinations
from collections import Counter

# Lemma 1: a separator for <=6 other even words on nine coordinates.
def matchings(S):
    if not S:
        yield ()
        return
    a, *R = S
    for j,b in enumerate(R):
        for m in matchings(R[:j]+R[j+1:]):
            yield ((a,b),)+m

Ms=[(S,m) for S in combinations(range(9),6) for m in matchings(list(S))]
assert len(Ms)==1260
W=[x for x in range(1,512) if x.bit_count() in (2,4,6)]
expected=[(1260,210),(840,150),(525,105),(300,72),(150,48),(60,30),(15,15)]
for m,(expected_n,expected_max) in enumerate(expected):
    residual=[a for S,a in Ms if all(i in S for i in range(m))]
    counts=[sum(all(((x>>a)^(x>>b))&1==0 for a,b in u) for u in residual) for x in W]
    assert (len(residual),max(counts))==(expected_n,expected_max)
    if m: assert (6-m)*max(counts)<len(residual)
    else:
        assert all(c==210 if x.bit_count()==2 else c<210 for x,c in zip(W,counts))
        W2=[x for x in W if x.bit_count()==2]
        bad=[sum(1<<j for j,(_,u) in enumerate(Ms) if all(((x>>a)^(x>>b))&1==0 for a,b in u)) for x in W2]
        assert all(a&b for a,b in combinations(bad,2))
    print('separator',m,len(residual),max(counts))

# Lemma 2: signed graphs with sum (2u^2-u)<=8, sum u=0 mod 4,
# and all vertex parities the same; t(cut)=baseline-sum(u)/2+cut_u.
N=10
cuts=[(sum(1<<i for i in S),9 if len(S)==0 else 5 if len(S)==2 else 3) for k in (0,2,4) for S in combinations(range(N),k)]
assert len(cuts)==256

def degseq(n,s,parity,cap=9):
    if n==0:
        if s==0: yield ()
        return
    for d in range(min(cap,s),-1,-1):
        if d%2!=parity or s-d>(n-1)*d or s-d<(n-1)*parity: continue
        for rest in degseq(n-1,s-d,parity,d): yield (d,)+rest

def graphs(deg):
    if not any(deg):
        yield ()
        return
    i=next(i for i,d in enumerate(deg) if d)
    d=deg[i];pos=[j for j in range(i+1,N) if deg[j]]
    if d>len(pos): return
    for S in combinations(pos,d):
        r=list(deg);r[i]=0
        for j in S:r[j]-=1
        if any(k>sum(t>0 for t in r)-1 for k in r if k):continue
        for rest in graphs(r):yield tuple((i,j) for j in S)+rest

def t_counts(E,neg):
    U=len(E)-2*len(neg)
    ts=[]
    for x,b in cuts:
        z=b-U//2+sum((-1 if j in neg else 1) for j,(a,c) in enumerate(E) if ((x>>a)^(x>>c))&1)
        assert z%2
        ts.append(z)
    return min(ts),sum(t>=7 for t in ts)

for (m,kneg),expected in zip(((0,0),(4,0),(8,0),(6,1),(4,2)),((1,1,1),(3,3,3),(7452,5136,9),(7998,7998,8),(18,18,7))):
    maxh=-1;count=0;valid=0
    for par in (0,1):
        for ds in degseq(N,2*m,par):
            for E in graphs(ds):
                assert len(E)==m and len(set(E))==m
                for neg in combinations(range(m),kneg):
                    count+=1
                    mn,h=t_counts(E,neg)
                    if mn<1:continue
                    valid+=1
                    maxh=max(maxh,h)
    assert (count,valid,maxh)==expected and maxh<=9
    print('signed graph',m,kneg,count,valid,maxh)

# Independent direct-ball check of Agent18's lower witness (not optimizer output).
C72=[0,4,5,10,11,14,18,21,27,28,32,35,45,46,51,54,55,56,57,61,70,72,80,82,85,91,92,94,97,102,103,104,105,111,113,127,129,143,145,150,151,152,153,159,160,162,165,171,172,174,182,184,195,198,199,200,201,205,208,211,221,222,226,229,235,236,240,244,245,250,251,254]
assert len(C72)==len(set(C72))==72 and all(0<=c<256 for c in C72)
hist=Counter(sum((a^c).bit_count()<=1 for c in C72) for a in range(256))
assert hist=={1:32,2:56,3:168}
print('lower witness PASS',sorted(hist.items()))
print('upper78 finite certificate PASS')
