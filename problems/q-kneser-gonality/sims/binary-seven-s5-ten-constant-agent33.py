"""Exact constant-kernel obstruction for binary k=7,m=10,s=5,6/10."""
from itertools import combinations,product
from collections import Counter
A=(102,156,250,375,397,491)
B=(115,142,253,354,415,492)
I=273

def span(xs):
    s={0}
    for x in xs:s|={x^y for y in s}
    return frozenset(s)
def rank(xs):return len(span(xs)).bit_length()-1
# rank of equation rows (avoid materializing a 20-dimensional span)
def rowrank(xs):
    rows={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in rows:x^=rows[j]
            else:rows[j]=x;break
    return len(rows)
def ev(M,x):
    v=0
    for i in range(3):
        if x>>i&1:v^=(M>>(3*i))&7
    return v
def comp(a,b):return sum(ev(a,ev(b,1<<i))<<(3*i) for i in range(3))
V=span([I,A[0],A[1]]);W=span([I,B[0],B[1]]);H=span(V|W)
assert V==frozenset((0,I)+A) and W==frozenset((0,I)+B) and len(H)==32
assert len({ev(86,x) for x in range(8)})==8
assert {comp(86,a) for a in A}=={comp(b,86) for b in B}
assert all(A[i]^I==A[i+3] and B[i]^I==B[i+3] for i in range(3))

# Verify high-bin graph connectivity and scalar affine offset rank.
edges=[]
for x in range(1,8):
    for a,t in enumerate(A):
        bs=[b+6 for b,u in enumerate(B) if ev(t^u,x)==0]
        assert len(bs)==1
        edges.append((a,bs[0],x-1))
seen={0}
while True:
    old=len(seen)
    for a,b,x in edges:
        if a in seen or b in seen:seen.update((a,b))
    if len(seen)==old:break
assert len(seen)==12
rows=[]
for a,b,x in edges:
    ds=sorted({A[aa]^B[bb-6] for aa,bb,y in edges if x==y})
    assert len(ds)==3 and ds[0]^ds[1]==ds[2]
    assert set(ds)=={d for d in H if d and ev(d,x+1)==0}
    cf=ds.index(A[a]^B[b-6])+1
    r=0
    for k in (a,b):
        p=k//6*3+k%3;r^=1<<(5+p)
        if k%6>=3 and p>0:r^=1<<(p-1)
    if cf&1:r^=1<<(11+2*x)
    if cf&2:r^=1<<(12+2*x)
    rows.append(r)
assert rowrank(rows)==20
print('high graph connected; normalized scalar offset rank 20/25')

# Verify the compact list of low type-kernel images against the complete
# dimension-3 subspace census and the required 6/10 multiplicities.
Us=sorted({span([a,b,c]) for a in A for b,c in combinations(B,2) if b^c!=I},key=lambda s:sorted(s))
valid=set()
for U in {span(z) for z in combinations(H-{0},3)}:
    if len(U)!=8 or not all(len({ev(t,x)^j for t in U for j in (0,x)})==8 for x in range(1,8)):continue
    left=set(H);f=[]
    while left:
        t=min(left);C={t^x for x in U};left-=C
        f.append(32-10*len(C.intersection(A))-6*len(C.intersection(B)))
    if sorted(f)==[4,4,12,12]:valid.add(U)
assert set(Us)==valid and len(Us)==24 and all(I not in U for U in Us)

# All translation classes of six-sets in the four-dimensional quotient;
# elementary transvections generate GL(4,2), so BFS gives all AGL classes.
def elems(m):return [i for i in range(16) if m>>i&1]
def mask(xs):return sum(1<<x for x in set(xs))
def sh(m,t):return mask(x^t for x in elems(m))
def canon(m):return min(sh(m,t) for t in range(16))
def transvection(m,i,j):return mask(x^(((x>>j)&1)<<i) for x in elems(m))
all_shapes={canon(mask(c)) for c in combinations(range(16),6)}
reps=[]
while all_shapes:
    s=min(all_shapes);orb={s};todo=[s]
    while todo:
        m=todo.pop()
        for i in range(4):
            for j in range(4):
                if i==j:continue
                h=canon(transvection(m,i,j))
                if h not in orb:orb.add(h);todo.append(h)
    all_shapes-=orb;reps.append((s,len(orb)))
assert reps==[(63,105),(287,420),(854,28)]
print('AGL classes:',reps)

# Projected constituent intersections with a W0-bin are weighted affine
# subspaces, with weight two exactly when the original direction contains T(y).
spaces={d:sorted({span(c) for c in combinations(range(1,16),d) if rank(c)==d},key=lambda x:sorted(x)) for d in (1,2,3)}
flats={}
for d in (2,3):
    ff={}
    for w in (1,2):
        for S in spaces[d-(w==2)]:
            for p in range(16):
                if p!=min(x^p for x in S):continue
                f=tuple(w if x^p in S else 0 for x in range(16));ff[f]=(w,S,p)
    flats[d]=ff
R=flats[2]; L=flats[3]

def getcoords(U):
    bas=[];s={0}
    for x in sorted(U):
        if x not in s:bas.append(x);s|={x^a for a in s}
    for x in sorted(H):
        if x not in s:bas.append(x);s|={x^a for a in s}
    assert len(bas)==5
    tab={0:0}
    for i,b in enumerate(bas):tab.update({x^b:k^(1<<i) for x,k in list(tab.items())})
    return tab

def run(L0):
    shifts={x:tuple((L0>>(j^x))&1 for j in range(16)) for x in range(16)}
    # Mixed bins contain one heavy complement and three light sets;
    # heavy-heavy bins contain two heavy complements.  Capacity is two.
    hh={};mix={}
    for b in range(16):
        f=tuple(x+y for x,y in zip(shifts[0],shifts[b]));out=[]
        for rf,r in R.items():
            g=tuple(x-y for x,y in zip(f,rf))
            if g in L:out.append((r,L[g]))
        hh[b]=out
    for b,c,d in product(range(16),repeat=3):
        f=tuple(1+v-x-y-z for v,x,y,z in zip(shifts[0],shifts[b],shifts[c],shifts[d]))
        if f in R:mix[b,c,d]=R[f]
    hist=Counter();count=0;perU=Counter()
    v=0
    for z in elems(L0):v^=z
    for U in Us:
        tab=getcoords(U)
        bins=[[] for _ in range(4)]
        for t in A+B:bins[tab[t]>>3].append((t in A,tab[t]&7))
        for b in bins:b.sort(reverse=True)
        assert sorted(map(len,bins))==[2,2,4,4]
        assert all(sum(h for h,t in b)==(2 if len(b)==2 else 1) for b in bins)
        # Every graph of a linear U -> W0/<T> is represented by (a,b,c).
        for a,b,c in product(range(16),repeat=3):
            off=(0,a,b,a^b,c,a^c,b^c,a^b^c)
            opts=[None]*4;good=True
            for q,bs in enumerate(bins):
                base=off[bs[0][1]]
                ds=[off[t]^base for h,t in bs[1:]]
                if len(bs)==4:
                    if tuple(ds) not in mix:good=False;break
                    w,S,p=mix[tuple(ds)];opts[q]=[((w,S,p^base),None)]
                else:
                    opts[q]=[((w,S,p^base),(ww,SS,pp^base)) for (w,S,p),(ww,SS,pp) in hh[ds[0]]]
                    if not opts[q]:good=False;break
            if not good:continue
            poss=set()
            for opts4 in product(*opts):
                rs,ls=zip(*opts4);ls=[(q,l) for q,l in enumerate(ls) if l is not None]
                w,S,p=rs[0]
                if any((wr,Sr)!=(w,S) for wr,Sr,pr in rs):continue
                if rs[0][2]^rs[1][2]^rs[2][2]^rs[3][2] not in S:continue
                (q0,(ww,SS,pp)),(q1,(w2,S2,p2))=ls
                if (ww,SS)!=(w2,S2):continue
                Rdir=span(list(S)+[(1<<4)|(rs[0][2]^rs[1][2]),(2<<4)|(rs[0][2]^rs[2][2])])
                Ldir=span(list(SS)+[((q0^q1)<<4)|(pp^p2)])
                inter=len(Rdir&Ldir).bit_length()-1
                if w==ww==1:
                    if inter not in (2,3):continue
                elif w==ww==2:
                    if inter!=1:continue
                elif inter!=2:continue
                # The same two abstract directions (type I and the light sum)
                # project into BOTH constituent directions in every survivor.
                Iv=(tab[I]>>3)*16+off[tab[I]&7]
                assert Iv in Rdir and Iv in Ldir
                assert v and v in Rdir and v in Ldir
                poss.add((w,ww,inter))
            if not poss:continue
            hist.update(poss);count+=1;perU[U]+=1
    print('shape',elems(L0),'kernels',count,'patterns',dict(hist))
    return count,dict(hist),set(perU.values())

assert run(63)==(16128,{(1,1,3):16128},{672})
assert run(287)==(4104,{(1,1,3):3672,(2,1,2):432},{171})
assert run(854)==(0,{},set())
print('PASS: every projected low possibility has both fixed projected directions, or none exists.')
