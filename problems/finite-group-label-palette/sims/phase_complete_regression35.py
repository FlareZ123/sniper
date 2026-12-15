"""Exact local arithmetic and explicit graph regressions for A35 analytic theorems.
No bounded-order graph census; all loops range over local response tables or one named fixture.
"""
from itertools import product
from functools import lru_cache
import random

def I(d): return frozenset((d//2+j)%4 for j in range(d+1))
def cos(g): return frozenset((x,y) for x,y in product(range(4),repeat=2) if (x+y)%2==g)
def B(d,e,g): return frozenset((x,y) for x,y in product(I(d),I(e)) if (x+y)%2==g)
@lru_cache(None)
def add(a,b): return frozenset(((x+u)%4,(y+v)%4) for x,y in a for u,v in b)
types=[(d,e,g,B(d,e,g)) for d,e,g in product(range(1,4),range(1,4),range(2))]
n3=n4=0
for a,b,c in product(types,repeat=3):
    nonthin=any((z[0],z[1])!=(1,1) for z in (a,b,c))
    s=add(add(a[3],b[3]),c[3])
    if nonthin: assert len(s)>=7
    n3+=1
    for d in types:
        if nonthin or (d[0],d[1])!=(1,1):
            assert add(s,d[3])==cos(a[2]^b[2]^c[2]^d[2])
        n4+=1
for a,b in product(range(9),repeat=2):
    if not(a+b):continue
    s=frozenset({(0,0)})
    for g,num in [(0,a),(1,b)]:
        for _ in range(num):s=add(s,B(1,1,g))
    want=(min(4,a+1) if b==0 else min(4,b+1) if a==0 else 8 if max(a,b)>=3 else 7 if a==b==2 else 6 if max(a,b)==2 else 4)
    assert len(s)==want,(a,b,s,want)
print("general sumsets",n3,n4,"thin counts 0..8")
table={(1,1):{1:{0},3:{1}},(1,2):{0:{1},1:{1}},(2,1):{0:{1},1:{0}},(2,2):{2:{1}}}
def P(a,b,z):return {v%2 for v in I(b) if (z-v-(a%2)*(b%2))%4 in I(a)}
for a,b in product(range(1,7),repeat=2):
    for z in I(a+b):assert P(a,b,z)==table.get((a,b),{}).get(z,{0,1}),(a,b,z,P(a,b,z))
n=0
for a,b,c,d,g in product(range(1,5),range(1,5),range(1,5),range(1,5),range(2)):
    rect=frozenset(product(I(a),I(c)));base=B(b,d,g);carry=((a%2)*(b%2),(c%2)*(d%2))
    exact=frozenset(((x+carry[0])%4,(y+carry[1])%4) for x,y in add(rect,base))
    expected=frozenset((x,y) for x,y in product(I(a+b),I(c+d)) if any((u+v)%2==g for u,v in product(P(a,b,x),P(c,d,y))))
    assert exact==expected
    if min(a,b,c,d)>=2:assert exact==frozenset(product(I(a+b),I(c+d)))-({(2,2)} if a==b==c==d==2 and g else set())
    n+=1
print("binary rectangle cases",n)

# Compare wire formulas against literal physical edge words.
def literal(k,L,s,t):
    out={}
    for bits in product(range(2),repeat=k+1):
        R=[(1+L+bits[i]+bits[i+1])%4 for i in range(k)]
        if s==R[0] or t==R[-1] or any(a==b for a,b in zip(R,R[1:])):continue
        out.setdefault((bits[0],bits[-1]),[]).append(R)
    return out
def formula(k,L,s,t):
    out=set()
    for x,y in product(range(2),repeat=2):
        if k%2==0:
            sigma=(k//2)%2
            if y!=x^sigma:continue
            if s%2!=t%2:out.add((x,y));continue
            if s%2==0:
                if not(s==t==(2+L)%4):out.add((x,y))
            elif not(s==(1+L+2*x)%4 and t==(1+L+2*y)%4):out.add((x,y))
        else:
            if k%4==1:a=b=(1+L+x+y)%4
            else:a,b=(2+L+x-y)%4,(2+L-x+y)%4
            if s!=a and t!=b:out.add((x,y))
    return out
for k,L,s,t in product(range(1,11),(0,2),range(4),range(4)):
    assert set(literal(k,L,s,t))==formula(k,L,s,t),(k,L,s,t)
print("literal rigid-wire rows",10*2*16)

# Count DP for hub-star: exact run tables (formula already compared to physical words).
# State carries hub red count mod4, two pole red parities, and defect parity.
rng=random.Random(3505768)
def hub_states(groups,rw,rs,rt,Lw):
    # hub color 0; pole color opposite for even k, same for odd k.
    h=(rw%2)^1
    states={(0,0,0,1)}
    for side,group in enumerate(groups):
        rp=(rs,rt)[side]
        for k,L in group:
            opts=[]
            for x,y in formula(k,L,rp,rw):
                # reconstruct first interior bit q from a literal alternating word.
                # even k contributes zero mod2. odd k has unique q = y xor floor(k/2)%2.
                defect=0 if k%2==0 else ((1+L+x+(y^((k//2)%2)))%2)^((1^(k%2==0))^h)
                # interior vertex adjacent to pole has color 1 xor pole color.
                opts.append((x,y,defect))
            states={((j+y)%4,a^(x if side==0 else 0),b^(x if side==1 else 0),q^e) for j,a,b,q in states for x,y,e in opts}
    need=(rw-sum(map(len,groups))//2-Lw)%4
    return {(a,b) for j,a,b,q in states if j==need and q==1}
def trial(ms,mt,ks,kt):
    groups=[[((rng.randrange(1,6)*2) if parity==0 else rng.randrange(0,6)*2+1,rng.choice((0,2))) for _ in range(n)] for n,parity in ((ms,ks),(mt,kt))]
    d=ms+mt;Lw=rng.randrange(4)
    if not(ks or kt):
        ok=False
        for rw in (0,2):
            R=hub_states(groups,rw,(rw+2)%4,(rw+2)%4,Lw)
            ok|=any((a^1,b^1) in R for a,b in R)
        assert ok;return
    if d<8:return
    two=ks==kt==1 and d>=10 or ks!=kt and d>=12 and (ms if ks else mt)>=3
    found=False
    for rw in (1,3):
        for rs,rt in product((0,2) if ks else (1,3),(0,2) if kt else (1,3)):
            R=hub_states(groups,rw,rs,rt,Lw)
            if R and (not two or any((a^1,b^1) in R for a,b in R)):found=True
    assert found,(groups,Lw,two)
tests=0
for d in range(4,27,2):
    for ms in range(1,d):
        for ks,kt in product(range(2),repeat=2):
            for _ in range(3):trial(ms,d-ms,ks,kt);tests+=1
print("hub-star exact local-state trials",tests)

# Literal 24-vertex fixture's branch response and complete witness.
edges=[(0,5),(5,2),(0,6),(6,2),(2,7),(7,3),(2,8),(8,3),(3,4),(3,9),(9,10),(10,4),(4,11),(11,1),(4,12),(12,1)]
deg=[sum(v in e for e in edges) for v in range(13)]
L=[2 if v in (5,11) else 0 for v in range(13)]
def residues(mask):
    R=[deg[v]//2+L[v] for v in range(13)]
    for i,(u,v) in enumerate(edges):
        z=mask>>i&1;R[u]+=z;R[v]+=z
    return [x%4 for x in R]
rows={(s,t):set() for s,t in product(range(4),repeat=2)}
for mask in range(1<<16):
    R=residues(mask)
    if any(R[u]==R[v] for u,v in edges if min(u,v)>=2):continue
    for s,t in rows:
        if s in (R[5],R[6]) or t in (R[11],R[12]):continue
        rows[s,t].add((R[0],R[1]))
assert all(row==set(product(I(2),repeat=2)) for row in rows.values())
a,b=residues(512),residues(45624)
assert ((a[0]+b[0]+2)%4,(a[1]+b[1])%4)==(0,0)
for R in (a,b):
    R[0]=R[1]=0;assert all(R[u]!=R[v] for u,v in edges)
print("24-vertex fixture full 16x9 response; explicit global witness PASS")
print("A35 PHASE COMPLETE REGRESSION PASS")
