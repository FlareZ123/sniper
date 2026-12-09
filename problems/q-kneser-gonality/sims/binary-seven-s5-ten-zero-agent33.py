"""Exact second-moment obstruction for the binary m=10,s=5,6/10 profile."""
from collections import Counter
from itertools import combinations
A = (102,156,250,375,397,491)
B = (115,142,253,354,415,492)
TYPES = A+B
I = 273

def ev(M,x):
    z=0
    for i in range(3):
        if x>>i&1: z ^= (M>>(3*i))&7
    return z

def comp(a,b):
    return sum(ev(a,ev(b,1<<i))<<(3*i) for i in range(3))

def span(xs):
    s={0}
    for x in xs: s |= {x^y for y in s}
    return frozenset(s)

assert len({ev(86,x) for x in range(8)})==8
assert {comp(86,a) for a in A}=={comp(b,86) for b in B}
V=span([I,A[0],A[1]]); W=span([I,B[0],B[1]])
assert V==frozenset((0,I)+A) and W==frozenset((0,I)+B)
H=span(V|W); assert len(H)==32
edges=[]
for x in range(1,8):
    for a,t in enumerate(A):
        bs=[b+6 for b,u in enumerate(B) if ev(t^u,x)==0]
        assert len(bs)==1
        edges.append((a,bs[0],x-1))
assert len(edges)==42
# Enumerate all candidate U by condition (1) and projected geometry of Agent12.
US={span(rs) for rs in combinations(sorted(H-{0}),3)}
US={U for U in US if len(U)==8 and all(len({ev(t,x)^j for t in U for j in (0,x)})==8 for x in range(1,8))}
bins=[]
for U in sorted(US,key=lambda x:sorted(x)):
    un=set(H); cs=[]
    while un:
        x=min(un); c={x^u for u in U}; un-=c; cs.append(c)
    bs=[[i for i,t in enumerate(TYPES) if t in c] for c in cs]
    f=[32-sum(10 if i<6 else 6 for i in z) for z in bs]
    # full-projection constituent contributes 4 to each coset;
    # other contributes 8 to an affine line of the binary 2-space.
    if sorted(f)!=[4,4,12,12]: continue
    assert sorted(map(len,bs))==[2,2,4,4]
    assert I not in U
    bins.append(bs)
assert len(bins)==24

def quotient_coords(n,rel):
    tab={x:0 for x in span(rel)}; k=0
    for i in range(n):
        x=1<<i
        if x not in tab:
            tab.update({x^y:z^(1<<k) for y,z in list(tab.items())});k+=1
    return [tab[1<<i] for i in range(n)]

def patterns():
    # Five distinct: one collapsed projective line and four singletons.
    for x,y in combinations(range(1,8),2):
        line=tuple(sorted((x,y,x^y)))
        if (x,y)!=line[:2]: continue
        cl=[0 if i in line else 1+sum(j not in line for j in range(1,i)) for i in range(1,8)]
        for rel in [()] + [(31^(1<<i),) for i in range(5)]:
            c=quotient_coords(5,rel); yield tuple(c[i] for i in cl),5-len(rel),5
    # Seven distinct: all even relation spaces without weight-two words.
    good=[i for i in range(1,128) if i.bit_count() in (4,6)]
    for r in (2,3):
        seen=set()
        for rs in combinations(good,r):
            s=span(rs)
            if len(s)!=1<<r or any(i and i not in good for i in s) or s in seen: continue
            seen.add(s); yield tuple(quotient_coords(7,rs)),7-r,7

def add(b,x):
    while x:
        i=x.bit_length()-1
        if i not in b: b[i]=x;return
        x^=b[i]

def nullspace(b,n):
    for i in range(n):
        if i in b: continue
        x=1<<i
        for j,row in sorted(b.items()):
            if (row&x).bit_count()%2: x^=1<<j
        yield x

pairs=list(combinations(range(5),2)); d=10

def wedge(x,y):
    return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(pairs))
planes={wedge(x,y) for x,y in combinations(range(1,32),2)}
assert len(planes)==155

def hull(B):
    cols=[0]*5
    for k,(i,j) in enumerate(pairs):
        if B>>k&1: cols[i]^=1<<j;cols[j]^=1<<i
    return span(cols)
rank4={b:hull(b) for b in range(1024) if len(hull(b))==16}
assert len(rank4)==31*28

def high_space(t):
    b={}
    for i in range(d):add(b,1<<i) # subtract common moment Q_0
    for a,c,x in edges:
        T=t[x]
        for i,j,k in combinations(range(5),3):
            row=((T>>i&1)<<pairs.index((j,k)))^((T>>j&1)<<pairs.index((i,k)))^((T>>k&1)<<pairs.index((i,j)))
            add(b,(row<<(a*d))|(row<<(c*d)))
    return list(nullspace(b,12*d))

def low_candidates(q):
    vals=[(q>>(10*i))&1023 for i in range(12)]
    out=set()
    for bs in bins:
        z=[]
        for c in bs:
            x=0
            for i in c:x^=vals[i]
            z.append(x)
        if len(set(z))==1 and z[0] in planes:out.add(z[0])
    return out

pat=Counter(); moments=Counter(); feasible=Counter()
for t,r,n in patterns():
    pat[n,r]+=1
    ns=high_space(t);assert len(ns)<=3
    for q in span(ns):
        ps=low_candidates(q);moments[n,r,len(ns),len(ps)]+=1
        if not ps:continue
        vals=[(q>>(10*i))&1023 for i in range(12)]
        for h in rank4:
            hs=[rank4.get(h^v) for v in vals]
            if any(p is None or any(T in p for T in t) for p in hs): continue
            feasible[n,r,len(ps),len(set(hs))]+=1
            assert len(ps)==1 # only one fixed plane can ever occur
assert pat=={(5,4):35,(5,5):7,(7,4):30,(7,5):175}
assert feasible=={(5,4,1,2):480}
print('kernel pattern counts',sorted(pat.items()))
print('moment counts',sorted(moments.items()))
print('final feasible counts',sorted(feasible.items()))
print('PASS: all nonconstant zero-sum cases have no plane or a single fixed plane.')
