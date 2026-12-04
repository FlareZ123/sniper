"""Exact nine-pair obstruction for four-color matching/independent-leaf graphs.
A strict 7/4 counterexample with nine pairs must have profile (2,2,2,3).
Project away one two-pair color. This checker proves the resulting necessary
signed incidence constraints are unsatisfiable, with integer bitset DPLL.
No external solver or floating point operations.
"""
from itertools import product, permutations, combinations
T=list(product(range(4),range(4),range(6)))
IDX={t:i for i,t in enumerate(T)}
N=len(T);NV=N+16
assert N==96
C=[];seen=set()
def add(lits):
    p=sum(1<<(x-1) for x in set(lits) if x>0)
    n=sum(1<<(-x-1) for x in set(lits) if x<0)
    assert not p&n
    if (p,n) not in seen:seen.add((p,n));C.append((p,n))
def x(a,b,d):return IDX[a,b,d]+1
def g(a,b):return N+4*a+b+1
# g(a,b) iff a triple occurs over the edge (a,b).
for a,b in product(range(4),repeat=2):
    add([-g(a,b)]+[x(a,b,d) for d in range(6)])
    for d in range(6):add([-x(a,b,d),g(a,b)])
tr2=[tuple(2*i+q for i,q in enumerate(s)) for s in product(range(2),repeat=2)]
tr3=[tuple(2*i+q for i,q in enumerate(s)) for s in product(range(2),repeat=3)]
# A one-double endpoint selection cannot hit all present types.
for a in range(4):
    for Bs,Ds in product(tr2,tr3):add([x(a,b,d) for b in Bs for d in Ds])
for b in range(4):
    for As,Ds in product(tr2,tr3):add([x(a,b,d) for a in As for d in Ds])
for p in range(3):
    for As,Bs,Ds in product(tr2,tr2,tr3):add([x(a,b,d) for a in As for b in Bs for d in Ds if d//2!=p])
# A perfect matching across A,B whose representatives include opposite D
# signs gives a dominating set of size 10 by doubling the fourth color.
for perm in permutations(range(4)):
    for a,b in combinations(range(4),2):
        rest=[-g(c,perm[c]) for c in range(4) if c not in (a,b)]
        for d in range(6):add([-x(a,perm[a],d),-x(b,perm[b],d^1)]+rest)
add([x(0,0,0)]) # normalize any present triple
assert len(C)==1425

# Zero-based indices of a sufficient unsatisfiable subset. The subset is
# only a proof-size aid; every included clause is regenerated above.
CORE=[1, 23, 24, 26, 38, 39, 40, 41, 44, 46, 47, 48, 52, 54, 55, 58, 65, 66, 68, 69, 78, 79, 80, 81, 82, 83, 86, 87, 88, 90, 95, 96, 97, 99, 100, 101, 102, 103, 104, 106, 108, 109, 110, 111, 166, 172, 173, 188, 191, 200, 204, 206, 211, 219, 221, 223, 230, 231, 237, 293, 294, 303, 333, 334, 335, 337, 344, 346, 348, 349, 351, 356, 357, 367, 372, 386, 478, 479, 491, 542, 555, 596, 602, 608, 617, 619, 622, 624, 625, 628, 630, 631, 632, 638, 641, 644, 653, 655, 659, 660, 664, 666, 668, 670, 674, 680, 684, 689, 690, 691, 694, 695, 696, 700, 701, 702, 704, 708, 710, 716, 724, 725, 727, 730, 732, 733, 736, 738, 739, 1176, 1181, 1366, 1368, 1373, 1374, 1385, 1386, 1388, 1390, 1392, 1393, 1394, 1397, 1399, 1400, 1401, 1402, 1404, 1407, 1409, 1411, 1413, 1415, 1416, 1417, 1418, 1420, 1422, 1424]
assert len(CORE)==159 and len(set(CORE))==159 and all(0<=i<len(C) for i in CORE)

ALL=(1<<NV)-1
stats=[0,0,0,0]
def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def dpll(yes,no,todo,depth=0):
    stats[0]+=1;stats[3]=max(stats[3],depth)
    assert not yes&no
    while True:
        rest=[];uy=un=0
        for p,n in todo:
            if p&yes or n&no:continue
            p&=~no;n&=~yes
            if not (p|n):stats[1]+=1;return None
            if (p|n).bit_count()==1:uy|=p;un|=n
            rest.append((p,n))
        if not rest:return yes
        if uy&un:stats[1]+=1;return None
        todo=rest
        if not (uy|un):break
        yes|=uy;no|=un;stats[2]+=(uy|un).bit_count()
    # Branch on the first true literal of a shortest remaining clause.
    least=min((p|n).bit_count() for p,n in todo)
    # ties by total occurrences; prefer mixed / positive constraint
    pos=[0]*NV;neg=[0]*NV
    for p,n in todo:
        for i in bits(p):pos[i]+=1
        for i in bits(n):neg[i]+=1
    p,n=max((c for c in todo if (c[0]|c[1]).bit_count()==least),key=lambda c:sum(pos[i]+neg[i] for i in bits(c[0]|c[1])))
    literals=[(pos[i],i,True) for i in bits(p)]+[(neg[i],i,False) for i in bits(n)]
    for score,i,sign in sorted(literals,reverse=True):
        b=1<<i
        r=dpll(yes|b,no,todo,depth+1) if sign else dpll(yes,no|b,todo,depth+1)
        if r is not None:return r
        if sign:no|=b
        else:yes|=b
    return None

if __name__=='__main__':
    result=dpll(0,0,[C[i] for i in CORE])
    print('SAT' if result is not None else 'UNSAT', 'clauses',len(C),'core',len(CORE),'nodes/dead/units/depth',stats,flush=True)
    assert result is None and stats==[381,191,1771,13]
