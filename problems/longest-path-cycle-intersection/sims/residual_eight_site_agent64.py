#!/usr/bin/env python3
"""Independent exact certificate: residual 8-site order 01675342.
No positivity of the artificial track, no split-tail enumeration, no LP.
All vectors are in the quotient by the two independent block equalities.
"""
from collections import Counter
from itertools import product, combinations, permutations
from math import factorial

R, B = "01234567", "01675342"
def edge(a,b): return "".join(sorted((a,b)))
def walk(s): return [edge(a,b) for a,b in zip(s,s[1:])]
def cycle(s): return walk(s+s[0])
red, blue = cycle(R), cycle(B)
mult=Counter(red+blue)
groups=set(mult)
D={"01","34","67"}
AR,AB={"07","12","56"},{"02","16","57"}
BR,BB={"23","45"},{"24","35"}
blocks=[({e},{e}) for e in sorted(D)]+[(AR,AB),(BR,BB)]
def tour(es):
    assert len(es)==8
    adj={a:[] for a in R}
    for a,b in es:
        adj[a].append(b); adj[b].append(a)
    assert all(len(v)==2 for v in adj.values())
    seen={"0"}; todo=["0"]
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen: seen.add(v); todo.append(v)
    assert len(seen)==8
for mask in product((0,1),repeat=5):
    tour([e for k,bit in enumerate(mask) for e in blocks[k][bit]])
assert Counter(red)==Counter(list(D)+list(AR)+list(BR))
assert Counter(blue)==Counter(list(D)+list(AB)+list(BB))

names=("01","34","67","07","16","12","56","02","23","45","d")
zero=(0,)*len(names)
def v(k): return tuple(int(k==x) for x in names)
def add(*xs): return tuple(map(sum,zip(*xs))) if xs else zero
def mul(k,x): return tuple(k*a for a in x)
W={e:v(e) for e in groups if e in names}
W["57"]=add(W["07"],W["12"],W["56"],mul(-1,W["02"]),mul(-1,W["16"]))
W["24"]=add(W["23"],v("d"))
W["35"]=add(W["45"],mul(-1,v("d")))
assert set(W)==groups
def wt(es): return add(*(W[e] for e in es))
c=wt(red)
assert c==wt(blue)
def path(s,m):
    assert len(set(s))==len(s)
    assert not (Counter(walk(s))-m), (s,m)
    return wt(walk(s))
def checkpair(e,f,u,z,m):
    assert {u[0],z[0]}==set(e) and {u[-1],z[-1]}==set(f), (e,f,u,z)
    return add(path(u,m),path(z,m),W[e],W[f])

masked="""07 12 01675432 76543201 01675342 76534201
07 56 01234576 76102345 01243576 76102435
07 16 01234576 76543201 01243576 76534201
16 02 10765432 67543210 10765342 67534210
16 57 10234567 67012345 10243567 67012435"""
for line in masked.splitlines():
    e,f,*ps=line.split()
    for b,(u,z) in zip((BR,BB),zip(ps[::2],ps[1::2])):
        m=Counter(D|AR|AB|b)-Counter((e,f))
        assert checkpair(e,f,u,z,m)==mul(2,c)
covered={frozenset(line.split()[:2]) for line in masked.splitlines()}
shared={frozenset((e,f)) for e,f in product(AR,AB) if set(e)&set(f)}
targets={frozenset((e,f)) for e in ("07","16") for f in AR|AB if e!=f}
assert covered | (shared & targets)==targets and len(targets)==9

raw="""01 02 01675432 12435670
01 12 02435761 10765432
01 23 01675342 12076543
01 24 01675432 12076534
01 34 01675423 12076534
01 56 07612435 10243576
01 57 07612435 10243567
01 67 01243576 16543207
02 12 01675432 24356701
02 23 01675342 21076543
02 24 01675432 21076534
02 34 01675423 21076534
02 67 01243576 24356107
12 23 10765342 20167543
12 24 10765432 20167534
12 34 10765423 20167534
12 67 10243576 24356107
23 24 21076534 34576102
23 34 21076543 35761024
23 35 21076543 34210765
23 45 21076534 34210765
24 34 21076534 45761023
24 35 21076543 43210765
24 45 21076534 43210765
34 35 34210765 45761023
34 45 35761024 43210765
34 56 34201675 45321076
34 57 34210765 45320167
34 67 34210756 45320167
35 45 34210765 57610234
35 56 34201675 54321076
35 57 34210765 54320167
35 67 34210756 54320167
45 56 43201675 53421076
45 57 43210765 53420167
45 67 43210756 53420167
56 57 54320167 67012435
56 67 54321076 61024357
57 67 54320167 70124356"""
forbidden=set()
for line in raw.splitlines():
    e,f,u,z=line.split()
    assert checkpair(e,f,u,z,mult-Counter((e,f)))==mul(2,c)
    forbidden.add(frozenset((e,f)))
assert len(forbidden)==39
remaining=groups-{"07","16"}
allowed={frozenset((e,f)) for e,f in combinations(remaining,2)}-forbidden
expected={frozenset((e,f)) for es,fs in [
    (("01","02","12"),("35","45")),
    (("02","12"),("56","57")),
    (("23","24"),("56","57","67"))] for e,f in product(es,fs)}
assert allowed==expected and len(allowed)==16
central=BR|BB
assert all("34" not in p for p in allowed)

# Repeated central attachment: 6 representatives and reflections.
repeated="""01 35 3 01675423 12076543 1
01 45 4 01675324 12076534 -1
02 35 3 01675423 21076543 1
02 45 4 01675324 21076534 -1
12 35 3 10765423 20167543 1
12 45 4 10765324 20167534 -1"""
def reflect(s): return "".join(str(7-int(x)) for x in s)
def refl_edge(s): return "".join(sorted(reflect(s)))
assert {refl_edge(e) for e in red}==set(red)
assert {refl_edge(e) for e in blue}==set(blue)
seen=set()
for line in repeated.splitlines():
    e,f,s,u,z,sign=line.split(); sign=int(sign)
    for flip in (False,True):
        E,F,S,U,Z,sig=(refl_edge(e),refl_edge(f),reflect(s),reflect(u),reflect(z),-sign) if flip else (e,f,s,u,z,sign)
        assert S in F and S in "34" and U[-1]==Z[-1]==S
        assert {U[0],Z[0]}==set(E)
        m=mult-Counter((E,F))
        assert add(W[E],path(U,m),path(Z,m))==add(mul(2,c),mul(-1,W["34"]),mul(sig,v("d")))
        seen.add(frozenset((E,F)))
assert seen=={p for p in allowed if p&central} and len(seen)==12
assert wt(cycle("0167532"))==add(c,mul(-1,W["34"]),mul(-1,v("d")))
assert wt(cycle("0167542"))==add(c,mul(-1,W["34"]),v("d"))
assert wt(cycle("021657"))==mul(2,wt(AR))
# Empty F12 exception: with 01,02,16,23,24,56,57 unit,
# A/B equalities imply w07+w12=2 and w35=w45.
def subst(x,vals):
    return sum(a*vals[k] for a,k in zip(x,names))
u,z="02345761","76534201"
m=mult-Counter(("07",))
assert u[0]=="0" and z[0]=="7" and u[-1]==z[-1]=="1"
diff=add(W["07"],path(u,m),path(z,m),mul(-2,c),W["12"])
# Symbolically substitute only the premises: independent remaining vars 12,34,45,67.
def affine_basis():
    for k in ("constant","12","34","45","67"):
        vals={x:0 for x in names}
        if k=="constant":
            for x in ("01","02","16","23","56"): vals[x]=1
            vals["07"]=2
        else:
            vals[k]=1
            if k=="12": vals["07"]=-1
        yield vals
assert all(subst(diff,vals)==0 for vals in affine_basis())
# Independent dihedral normalization, rather than trusting packet counts.
def norm(s):
    k=s.index("0"); s=s[k:]+s[:k]
    return min(s,"0"+s[:0:-1])
def canon(s):
    return min(norm("".join(str((sgn*int(x)+k)%8) for x in s)) for sgn in (1,-1) for k in range(8))
orders={"0"+"".join(p) for p in permutations("1234567") if p[0]<p[-1]}
orbits={canon(s) for s in orders}
assert len(orders)==factorial(7)//2==2520 and len(orbits)==202 and canon(B)==B
print("PASS: 32 switch selections; 9 distinguished targets; 39 exact raw forbidden pairs; 16 remaining pairs; 12 repeated-central identities (6 by reflection); empty-tail F12 exception; 202 orbit representatives / 2520 normalized orders.")
