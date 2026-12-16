#!/usr/bin/env python3
"""Exact finite certificate for Theorem F (El Zein–Mortada Conj. 5).
The two profile transitions are defined in the accompanying manuscript.
No third-party dependencies; no graph order or chain length cutoff.
"""
from itertools import product

s=(2,2,2,2,3)
all_states=[t for t in product(*(range(r+1) for r in s)) if t.count(0)==1]
index={t:i for i,t in enumerate(all_states)}
e_rows,t_rows=[],[]
for t in all_states:
    d=[min(r,x+1) for r,x in zip(s,t)]
    eligible=[i for i in range(5) if t[i]==s[i]]
    e,z=set(),set()
    for c in eligible:
        u=d.copy();u[c]=0
        e.add(index[tuple(u)])
        for b in eligible:
            if b!=c:
                v=u.copy();v[b]=1
                z.add(index[tuple(v)])
    e_rows.append(e);t_rows.append(z)

qs=[tuple(0 if i==c else 1 if i in (0,1,2,4) else 2
          for i in range(5)) for c in range(3)]
reachable={index[tuple(0 if i==c else r for i,r in enumerate(s))]
           for c in range(5)} | {index[q] for q in qs}
queue=list(reachable)
for i in queue:
    for j in e_rows[i]|t_rows[i]:
        if j not in reachable:
            reachable.add(j);queue.append(j)
ids=sorted(reachable);renumber={j:i for i,j in enumerate(ids)}
S=[all_states[j] for j in ids]
index={t:i for i,t in enumerate(S)}
E,T=(tuple(sum(1<<renumber[j] for j in rows[i]) for i in ids)
     for rows in (e_rows,t_rows))
assert len(S)==82

def image(mask,relation):
    out=0
    while mask:
        p=mask&-mask
        out|=relation[p.bit_length()-1]
        mask^=p
    return out

def compose(A,B):
    return tuple(image(row,B) for row in A)

def diagonal(A):
    return sum(bool(row&(1<<i)) for i,row in enumerate(A))

D=[];a=E
while a not in D:
    D.append(a)
    a=compose(a,E)
assert len(D)==6 and a==D[-1] # E^7=E^6, induction covers all ell>=6.

# Path extension: E^ell T with ell>=2 for the first triangle, then
# E^ell T for ell>=1; E^ell with ell>=2 to the final boundary port.
P=[compose(a,T) for a in D]
initial={image(1<<index[q],a) for q in qs for a in P[1:]}
assert len(initial)==8
reach=set(initial);queue=list(initial)
for a in queue:
    for b in P:
        c=image(a,b)
        if c not in reach:
            reach.add(c);queue.append(c)
assert len(reach)==15
ends=[sum(1<<i for i,t in enumerate(S)
          if t[p]==0 and all(t[k]==2 for k in range(3) if k!=p)
          and t[4]==3) for p in range(3)]
assert all(image(a,b)&end for a in reach for b in D[1:] for end in ends)

# Cyclic chains: T E^ell; all nonempty products are exhausted by closure.
C=[compose(T,a) for a in D]
assert [diagonal(a) for a in C]==[0,12,32,20,32,32]
semigroup=set(C);queue=list(semigroup)
for a in queue:
    for b in C:
        c=compose(a,b)
        assert diagonal(c)>0  # also check products already in the set!
        if c not in semigroup:
            semigroup.add(c);queue.append(c)
assert len(semigroup)==12
print("PASS: 82 states, 6 edge powers, 8 initial/15 path subsets, 12 cycle relations")
print("Every boundary chain and every valid necklace is certified.")
