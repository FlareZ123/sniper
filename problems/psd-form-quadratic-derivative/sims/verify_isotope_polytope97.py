"""Finite exact vertex certificate for the K7 fractional triangle polytope."""
from itertools import combinations
from fractions import Fraction as F
import json
from pathlib import Path
T=list(combinations(range(7),3));P=list(combinations(range(7),2))
M=[sum(1<<P.index(p) for p in combinations(t,2)) for t in T]
byP=[[j for j,m in enumerate(M) if m>>i&1] for i in range(21)]
planes=[]
def rec(covered, mask):
    if covered==(1<<21)-1:planes.append(mask);return
    p=next(i for i in range(21) if not covered>>i&1)
    for j in byP[p]:
        if not covered&M[j]:rec(covered|M[j],mask|1<<j)
rec(0,0)
assert len(planes)==len(set(planes))==30
hits={0}
for Fano in planes:
    keep={h for h in hits if h&Fano}
    new={h|1<<j for h in hits if not h&Fano for j in range(35) if Fano>>j&1}
    for h in sorted(new,key=int.bit_count):
        s=h;valid=True
        while s:
            s=(s-1)&h
            if s in keep:valid=False;break
        if valid:keep.add(h)
    hits=keep
assert len(hits)==53187
assert {n:sum(h.bit_count()==n for h in hits) for n in {h.bit_count() for h in hits}}=={5:56,6:210,7:4200,8:20265,9:10360,10:15456,11:2520,14:120}
perm_maps=[]
for i in range(6):
    p=list(range(7));p[i],p[i+1]=p[i+1],p[i]
    perm_maps.append([1<<T.index(tuple(sorted(p[k] for k in t))) for t in T])
def orbit(h):
    out={h};queue=[h]
    for x in queue:
        idx=[j for j in range(35) if x>>j&1]
        for p in perm_maps:
            y=sum(p[j] for j in idx)
            if y not in out:out.add(y);queue.append(y)
    return out
certs=json.loads(Path(__file__).with_name('isotope_polytope97_data.json').read_text())
covered=set();checks=0
for h,expected,y in certs:
    assert len(y)==21 and sum(y)<0
    O=orbit(h);assert len(O)==expected and O<=hits and not covered&O
    covered|=O
    for j in range(35):
        if not h>>j&1:
            assert sum(y[i] for i in range(21) if M[j]>>i&1)>=0
            checks+=1
assert len(certs)==36
h=2908840579;O=orbit(h);assert len(O)==120 and O<=hits and not O&covered
assert covered|O==hits
idx=[j for j in range(35) if not h>>j&1]
A=[[int(M[j]>>i&1) for j in idx]for i in range(21)]
assert len(idx)==21 and all(sum(row)==3 for row in A)
a=[[F(x) for x in row]for row in A];det=F(1)
for j in range(21):
    i=next(i for i in range(j,21) if a[i][j])
    if i!=j:a[i],a[j]=a[j],a[i];det=-det
    d=a[j][j];det*=d;a[j]=[x/d for x in a[j]]
    for i in range(j+1,21):
        c=a[i][j];a[i]=[x-c*y for x,y in zip(a[i],a[j])]
assert det==576
assert all(h&f for f in planes)
print(f'PASS: 30 Fano systems; 53187 minimal transversals in 37 orbits; {checks} exact Farkas inequalities; 120 exceptional complements, determinant 576; 150 vertices')
