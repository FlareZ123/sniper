"""Binary self-mated rail search, restricted to the existing cube-pole library.
Build and run nearhalf-cube-closure.cpp, pass its stdout file as argv[1].
No dependency outside Python standard library. A finite architecture test only.
"""
from itertools import permutations, product, combinations
from collections import defaultdict, Counter
import re,sys
m=lambda x:(4-x)%5-2
L=range(-2,3)
base=[[(0,0,0)]+sorted({p for r in (1,2) for p in permutations((r,-r,-r))}),[(-1,-1,0),(2,2,2)],[(-2,-2,1),(-1,0,-1)],[(-2,-2,1),(-2,1,-2)],[(1,1,1)]]
def variants(rows):
    return sorted({tuple(sorted(tuple(x[i] for i in p) for x in rows)) for p in permutations(range(3))})
D=list(dict.fromkeys(t for s in base for t in variants(s)))
assert len(D)==14
for line in open(sys.argv[1]):
    if not line.startswith('new '):continue
    r=line[4:].split(' via ')[0]
    rows=tuple(tuple(map(int,x)) for x in re.findall(r'\((-?\d+),(-?\d+),(-?\d+)\)',r))
    for s in variants(rows):
        if s not in D:D.append(s)
assert len(D)==62
def mat(R):
    out=[0]*5
    for l,r,x in R:out[x+2]|=1<<(5*(m(l)+2)+r+2)
    return out
def mm(a,b):
    c=0
    for i in range(5):
        r=(a>>(5*i))&31; z=0
        while r:
            t=r&-r;j=t.bit_length()-1;z|=(b>>(5*j))&31;r^=t
        c|=z<<(5*i)
    return c
trace=lambda a:bool(a&sum(1<<(6*i) for i in range(5)))
MD=[mat(t) for t in D];blocks={}
for i,j in product(range(len(D)),repeat=2):
    B=tuple(mm(x,y) for x in MD[i] for y in MD[j])
    if any(B):blocks.setdefault(B,(i,j))
assert len(blocks)==346
U=[5*(x+2)+m(x)+2 for x in L]
def mask(X,Y,Z):
    return sum(1<<i for i in range(8) if trace(mm(mm(X[i&1],Y[(i>>1)&1]),Z[(i>>2)&1])))
def exact_eq(A,B,C,u,v):
    for i,x in enumerate(A):
        if not x:continue
        for j,y in enumerate(B):
            xy=mm(x,y)
            if not xy:continue
            for k,z in enumerate(C):
                if z and trace(mm(xy,z)) and not (i==j==k and i in (u,v)):return False
    return True
entries=[];eqcount=0
for B,w in blocks.items():
    s=[x for x,u in zip(L,U) if B[u]]
    if len(s)!=2 or sum(bool(x) for x in B)!=2:continue
    for x,y in [s,s[::-1]]:
        entries.append(((x,y),(B[U[x+2]],B[U[y+2]]),w))
encs={}
for A,B,C in product(entries,repeat=3):
    p=tuple(x[0] for x in (A,B,C))
    if p not in encs and mask(A[1],B[1],C[1])==129:encs[p]=[x[2] for x in (A,B,C)]
assert len(encs)==336
for x,y in combinations(L,2):
    u,v=U[x+2],U[y+2];groups=defaultdict(list)
    for B,w in blocks.items():
        if B[u] and B[v]:groups[B[u],B[v]].append((B,w))
    G=list(groups);eq=None;clauses=0
    for X,Y,Z in product(G,repeat=3):
        ma=mask(X,Y,Z)
        if ma in (22,104):clauses+=1
        if ma==129 and eq is None:
            for (A,wa),(B,wb),(C,wc) in product(groups[X],groups[Y],groups[Z]):
                if exact_eq(A,B,C,u,v):eq=[wa,wb,wc];break
    assert clauses==0
    if eq:eqcount+=1
    print('cycle',x,y,'exact equality',eq,'restricted clauses',clauses)
assert eqcount==6
print('nonuniform equality encodings',len(encs))
# Hexagonal prism with three alternating outer edges cut; each retained outer
# edge and its inner edge form a square block. A block spans adjacent bundles.
# For ordered pairs (false,true) test all permutations of the 5 physical labels.
def square_masks(x,y):
    ext=[5*(m(a)+2)+b+2 for a,b in product((x,y),repeat=2)]
    O={tuple(A[e] for e in ext):w for A,w in blocks.items() if all(A[e] for e in ext[:3])}
    blocks2={}
    for o,wo in O.items():
        idxs=[]
        for z in o:
            idx=[]
            while z:
                t=z&-z;z^=t;a,b=divmod(t.bit_length()-1,5);idx.append(5*a+m(b-2)+2)
            idxs.append(idx)
        for I,wi in blocks.items():
            v=[]
            for idx in idxs:
                q=0
                for k in idx:q|=I[k]
                v.append(q)
            v=tuple(v)
            if all(v[:3]):blocks2.setdefault(v,(wo,wi))
    return list(blocks2)
for x,y in permutations(L,2):
    G=square_masks(x,y);cnt=0
    for A,B,C in product(G,repeat=3):
        ma=sum(1<<s for s in range(8) if trace(mm(mm(A[2*(s&1)+((s>>1)&1)],B[2*((s>>1)&1)+((s>>2)&1)]),C[2*((s>>2)&1)+(s&1)])))
        if ma==22:cnt+=1
    print('prism',x,y,'blocks',len(G),'restricted clauses',cnt)
    assert cnt==0
