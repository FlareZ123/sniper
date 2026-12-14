#!/usr/bin/env python3
"""Independent exact checker for the OuyangRelation110 finite certificate.
Only Python standard library. Read packed nonnegative 17-bit tables from the
Lean source; reconstruct all geometry and verify all 8192 inequalities.
Optional --small checks the literal bitset census at p=19,23 (~seconds/minute).
"""
import gzip,itertools, pathlib,re,sys
sys.set_int_max_str_digits(100000)
source=pathlib.Path(__file__).with_name('OuyangRelation110.lean.gz')
if not source.exists(): source=pathlib.Path(__file__).with_name('OuyangRelation110.lean')
s=gzip.open(source,'rt').read() if source.suffix=='.gz' else source.read_text()
D=19968
S=[(0,0),(1,0),(0,1),(2,1)]
C=[(0,0)]+sorted({(a-c,b-d) for a,b in S for c,d in S}-{(0,0)})
idx={v:i for i,v in enumerate(C)}
assert len(C)==13
shifts=[(0,1),(0,2),(1,-1),(1,0),(2,0),(3,-1)]
tables=[]
for j,(dx,dy) in enumerate(shifts):
    pairs=[(i,idx[(x+dx,y+dy)]) for i,(x,y) in enumerate(C) if (x+dx,y+dy) in idx]
    q=1<<len(pairs)
    p=int(re.search(rf'def packed{j} : Nat := (\d+)',s).group(1))
    assert p>>(17*q)==0
    tables.append((pairs,[(p>>(17*i))&131071 for i in range(q)]))
M=[sum(1<<idx[(a-c,b-d)] for a,b in S if (a,b)!=(c,d)) for c,d in S]
L=[idx[(-x+y,y)] for x,y in C]
assert M==[4736,1072,2368,14] and [L[L[i]] for i in range(13)]==list(range(13))
def pack(z,ls): return sum(((z>>i)&1)<<j for j,i in enumerate(ls))
def pot(z):
    return sum(T[pack(z,[i for i,j in pairs])]-T[pack(z,[j for i,j in pairs])] for pairs,T in tables)
def reward(z):
    c=z&1;h=sum((z&m)==0 for m in M)
    return 4*c+4*c*(h>0)+(1-c)*h
tight=0
for z in range(8192):
    slack=4*D+2*(pot(z)+pot(pack(z,L)))-D*reward(z)
    assert slack>=0,(z,slack)
    tight+=(slack==0)
assert tight==1917
print('8192 exact inequalities; 1917 tight; all translation/reflection/mask geometry checked')
# Literal 47 witness, independent of the bitset score or heuristic search.
p=47;S4={0,1,3,12}
A={0,2,3,5,8,9,11,12,14,17,20,21,32,33,34,35,36,37,38,39,40,43,44,46}
B={2,5,6,17,18,19,20,21,22,23,24,25,28,29,31,32,34,35,37,40,41,43,44,46}
E={(a,b) for a in A for b in B if (a+b)%p in S4}
assert len(A)==len(B)==24 and len({a for a,b in E})==len(E)==len({b for a,b in E})==23
assert [sum((a+b)%p==s for a,b in E) for s in sorted(S4)]==[2,9,5,7]
print('p=47 literal witness: 24+24>47, 23 matching pairs')
# Complete target orbit enumeration for small primes. All dense witnesses with
# four labels satisfy Sidon (rectangle obstruction) and the new ratio-two test.
def targets(p):
    for c,d in itertools.combinations(range(2,p),2):
        S=(0,1,c,d)
        if len({(a-b)%p for a in S for b in S if a!=b})!=12:continue
        if any((2*(a-b)-(c-d))%p==0 for a,b,c,d in itertools.permutations(S)):continue
        if S==min(tuple(sorted((x-a)*pow((b-a)%p,-1,p)%p for x in S)) for a,b in itertools.permutations(S,2)):yield S
for p,want in [(13,[]),(17,[]),(19,[(0,1,3,8)]),(23,[(0,1,3,8),(0,1,3,10)])]:
    assert list(targets(p))==want
    print('p=',p,'surviving target orbits:',want)
if '--small' in sys.argv:
    for p in (19,23):
        full=(1<<p)-1
        def rot(a,s):
            s%=p;return ((a<<s)|(a>>(p-s)))&full if s else a
        for S in targets(p):
            best=0
            # Translation may put a selected point at zero, reducing the
            # census by half; empty A trivially has score p.
            for A in range(1,full+1,2):
                seen=multiple=0;rotations=[rot(A,-s) for s in S]
                for t in rotations:multiple|=seen&t;seen|=t
                priv=0
                for s,t in zip(S,rotations):priv|=rot(t&~multiple,s)
                score=A.bit_count()+(full&~seen).bit_count()+priv.bit_count()
                best=max(best,score)
                assert score<=p,(p,S,A,score)
            assert best==p
            print('exhaustive',p,S,'best',best)
