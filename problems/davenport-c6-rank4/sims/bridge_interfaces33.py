#!/usr/bin/env python3
"""Independent exact combinatorial replay for the original C10^4 proof interfaces.

Uses literal binary type columns, not the original character class generator.
All enumeration is standard-library Python, exact integers or mod-5 arithmetic.
"""
from collections import Counter
from itertools import combinations, permutations
from functools import reduce
from operator import xor

def parity(a): return a.bit_count() & 1
def rowmask(a, cols):
    return sum(1 << i for i,g in enumerate(cols) if parity(a & g))

def symxor(xs): return reduce(xor,xs,0)

def bits(xs): return sum(1 << i for i in xs)

# 1. Independent literal A48 sign witness replay, including forbidden even types.
nonzero=list(range(1,16))
R=[rowmask(a,nonzero) for a in range(16)]
H={bits(i for i,g in enumerate(nonzero) if parity(a&g)) for a in range(1,16)}
P={bits([a-1,b-1,(a^b)-1]) for a,b in combinations(nonzero,2)}
assert len(H)==15 and len(P)==35
signs=[127,427,694,797,467,2191,2362,2668,2977]
counts=Counter()
exceptions=Counter()
for s in range(1<<15):
    n=s.bit_count()
    v=min(max(n-2*(s&(g^ra)).bit_count() for ra in R) for g in signs)
    counts[v]+=1
    if v>4:
        assert v==5
        A=n==7 and any(s&h==s for h in H)
        B=n==11 and any(s&p==0 for p in P)
        assert A != B
        exceptions['A' if A else 'B']+=1
assert counts=={0:1,1:66,2:1738,3:15778,4:14645,5:540}
assert exceptions=={'A':120,'B':420}
for s,corrections in [(32512,[(32256,-2),(32000,-2),(31744,-2),(30464,-2),(30208,-2),(29952,-2),(29696,2)]),(32752,[(32752,-2)]*3)]:
    for i,(g,c) in enumerate(corrections,1):
        assert not(s>>(i-1)&1)
        assert max(s.bit_count()-2*(s&(g^R[a])).bit_count()+c*(-1 if parity(a&i) else 1) for a in range(16))<=3
print('Binary sign witnesses:',dict(sorted(counts.items())),dict(exceptions),'forbidden-type corrections PASS')

# 2. Family A actual seven-singleton binary incidence, not assumed rank.
a_cols=[8+i for i in range(1,8)]
kerA=[m for m in range(1<<7) if symxor(g for i,g in enumerate(a_cols) if m>>i&1)==0]
A=[rowmask(f,list(range(1,8))) for f in range(1,8)]
assert set(kerA)=={0,*A}
assert all((a&b).bit_count()==(4 if a==b else 2) for a in A for b in A)
# Explicit inverse over F5 for AA^t = 2I+2J: (1/2)I-(1/16)J.
G=[[(a&b).bit_count()%5 for b in A] for a in A]
Ginv=[[(3*(i==j)-1)%5 for j in range(7)] for i in range(7)]
assert all(sum(G[i][k]*Ginv[k][j] for k in range(7))%5==(i==j) for i in range(7) for j in range(7))
print('Family A: literal 8 masks, incidence inverse PASS')

# 3. Family B literal character classes and their translations.
cols=list(range(4,16))
D=[rowmask(a,cols) for a in range(16)]
assert Counter(m.bit_count() for m in D)=={0:1,6:12,8:3}
K=[m for m in range(1<<12) if symxor(g for i,g in enumerate(cols) if m>>i&1)==0]
assert len(K)==256 and 4095 in K
assert set(K)=={m for m in range(1<<12) if all(not parity(m&d) for d in D)}
triples=[bits(t) for t in combinations(range(12),3)]
classes={}
for t in triples:
    assert min((t^d).bit_count() for d in D)==3
    k=min(t^d for d in D)
    classes.setdefault(k,set()).add(t)
assert Counter(map(len,classes.values()))=={1:28,2:72,3:16}
assert all(len({(1<<i)^d for d in D if ((1<<i)^d).bit_count()<=3})==1 for i in range(12))

def charclass(t): return classes[min(t^d for d in D)]

for x in range(3):
    for t in combinations(range(4*x,4*x+4),3):
        z=bits(t);assert charclass(z)=={z}
for i,j in [(i,j) for i in range(4) for j in range(4)]:
    z=bits([i,4+j,8+(i^j)]);assert charclass(z)=={z}
for i,j,k in [(i,j,k) for i in range(4) for j in range(4) for k in range(4)]:
    orbit={bits([i^h,4+(j^h),8+(k^h)]) for h in range(4)}
    t=i^j^k
    good=bits([i^t,4+(j^t),8+(k^t)])
    assert charclass(good)=={good}
    for z in orbit-{good}: assert charclass(z)==orbit-{good}

def ell(d,i):return int(i not in (0,d))
def pairmask(row,d,s):
    a=next(i for i in range(4) if ell(d,i)==s)
    return bits([4*row+a,4*row+(a^d)])
for X,Y,Z in permutations(range(3)):
    for d in range(1,4):
        for s in range(2):
            for k in range(4):
                t=pairmask(X,d,s)|(1<<(4*Y+k))
                u=pairmask(Z,d,1^s^ell(d,k))|(1<<(4*Y+(k^d)))
                assert charclass(t)=={t,u}
assert (6*pow(8,-1,5)-2*pow(256,-1,5))%5==0
print('Family B:',len(triples),'triples;',len(classes),'classes',dict(Counter(map(len,classes.values()))),'G1-G4 PASS')

# 4. Every avoiding class lifts to exactly the required quartic class.
for g in range(12):
    avoiding=[C for C in classes.values() if all(not(t>>g&1) for t in C)]
    assert len(avoiding)==61
    D13=[rowmask(a,cols+[cols[g]]) for a in range(16)]
    assert len(set(D13))==16
    for C in avoiding:
        for rep in C:
            t=rep|(1<<12)
            observed={t^d for d in D13 if (t^d).bit_count()<=4}
            assert observed=={u|(1<<12) for u in C}
            # Swapping the two equal columns gives the literal old-singleton gate.
            def swap(x):return x^((1<<12)|(1<<g)) if ((x>>12)^(x>>g))&1 else x
            assert {swap(x) for x in observed}=={swap(t)^d for d in D13 if (swap(t)^d).bit_count()<=4}
    assert sum(not(m>>g&1) for m in K)==128
    assert all((4095^m) in K for m in K)
assert (16*pow(512,-1,5))%5==3 and 24*2%5==3
print('Quartic transport: 732 classes, both equal-column choices, PASS')

# 5. All binary automorphisms preserving the twelve types, verified by columns.
A4=[]
for c in permutations(nonzero,4):
    image=[symxor(c[i] for i in range(4) if n>>i&1) for n in range(16)]
    if len(set(image))!=16:continue
    A4.append(image)
assert len(A4)==20160
S=[im for im in A4 if set(im[4:])==set(cols)]
assert len(S)==576
# Exact 64 actions fixing the designated double row and matching direction.
S1=[im for im in S if set(im[4:8])==set(range(4,8)) and im[4]^im[5]==1]
assert len(S1)==64
print('Binary automorphisms: 20160; support 576; one-double alignment stabilizer 64 PASS')
