#!/usr/bin/env python3
"""Exact rectangular high-profile and nine-direction coupled projected cover obstruction."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

# 4x3 matrices have 3 four-bit columns. Fix p as the standard injection.
p=1|(2<<4)|(4<<8)
def ev(m,x):
    return ((m&15) if x&1 else 0)^((m>>4&15) if x&2 else 0)^((m>>8&15) if x&4 else 0)
def span(bases):
    S=[0]
    for b in bases:S += [x^b for x in S]
    return S
def basis(S):
    b=[];s={0}
    for x in S:
        if x not in s:b.append(x);s|={x^y for y in s}
    assert s==set(S)
    return b
M=range(4096)
vals=[tuple(ev(m,x) for x in range(1,8)) for m in M]
full=[0 not in v for v in vals]
cosets=[m for m in M if m<(m^p) and full[m] and full[m^p]]
cs=set(cosets);assert len(cs)==752
space=defaultdict(list)
ann3={}
for a,b,c in combinations(range(1,16),3):
    if a^b^c==0:continue
    l=next(l for l in range(1,16) if not ((l&a).bit_count()&1 or (l&b).bit_count()&1 or (l&c).bit_count()&1))
    for x in permutations((a,b,c)):ann3[x]=l
for a,b in combinations(cosets,2):
    c=min(a^b,a^b^p)
    if c not in cs or c<=b:continue
    key=tuple(ann3[vals[p][x],vals[a][x],vals[b][x]] for x in range(7))
    space[key].append((a,b,c))
assert sum(map(len,space.values()))==30304 and len(space)==29653
keys=[];paircount=0
for key,ls in space.items():
    if len(ls)<2:continue
    ps=[(a,b) for a,b in combinations(ls,2) if not(set(a)&set(b))]
    if not ps:continue
    ext=[m for m in M if all((l&v).bit_count()&1 for l,v in zip(key,vals[m]))]
    if not ext:continue
    keys.append((key,ls,ps,ext));paircount+=len(ps)
assert len(keys)==paircount==196 and all(len(x[3])==64 for x in keys)
reps={};counts=Counter();ranks=[(sum(x==0 for x in v)+1).bit_length()-1 for v in vals]
for key,ls,ps,ext in keys:
    for a,b in ps:
        for a,b in [(a,b),(b,a)]:
            for aa in permutations(a):
                for bb in permutations(b):
                    for sa in range(4):
                        A=(aa[0]^((sa&1)*p),aa[1]^((sa>>1)*p));A=A+(A[0]^A[1],)
                        for sb in range(4):
                            B=(bb[0]^((sb&1)*p),bb[1]^((sb>>1)*p));B=B+(B[0]^B[1],)
                            h=tuple(ranks[a^b^(s*p)] for a in A for b in B for s in range(2))
                            assert (h.count(2),h.count(1),h.count(0))==(3,12,3)
                            assert sum(i%2 for i,x in enumerate(h) if x==2)%2==0
                            reps.setdefault(h,([A[0],A[1],B[0],B[1]],ext))
                            counts[h]+=1
assert len(reps)==168 and set(counts.values())=={1344}

import json
const=set(tuple(3 if b==perm[a-1] and s==((lin&a).bit_count()&1) else 0 for a in range(1,4) for b in range(1,4) for s in range(2)) for perm in permutations(range(1,4)) for lin in range(4));assert len(const)==24
json.dump([sorted(reps),sorted(const)],open('high-profiles.json','w'));print(len(reps),len(const))
