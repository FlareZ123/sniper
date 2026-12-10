#!/usr/bin/env python3
"""Exact replay of the PSL(2,7) sextic derivative certificate. Python 3, stdlib only.
No solver or floating-point sign/feasibility decision is used.
"""
import itertools as it, json, math, sys
from collections import defaultdict, Counter
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

n=7
zero=(0,)*n
I8=tuple(range(8))
I7=tuple(range(7))
def comp(a,b): return tuple(a[i] for i in b)
def closure(gens,identity):
    seen={identity};todo=[identity]
    while todo:
        g=todo.pop()
        for h in gens:
            k=comp(g,h)
            if k not in seen:seen.add(k);todo.append(k)
    return sorted(seen)
a=tuple((x+1)%7 if x<7 else 7 for x in I8)
b=tuple((-pow(x,-1,7))%7 if 0<x<7 else 7 if x==0 else 0 for x in I8)
G=closure((a,b),I8);assert len(G)==168
lab=(0,1,2,4,3,7,5,6);inv=tuple(lab.index(i) for i in I8)
H=tuple(tuple((-1)**((u&lab[i]).bit_count()%2) for i in I8) for u in range(1,8))
def dot(x,y):return sum(a*b for a,b in zip(x,y))
assert all(sum(h)==0 for h in H)
assert all(dot(h,k)==8*(i==j) for i,h in enumerate(H) for j,k in enumerate(H))
S=[]
for g in G:
    # Compute H P_g H^t / 8 exactly, using the pullback permutation.
    h=comp(lab,comp(g,inv));t=h[0];cols=tuple(h[1<<i]^t for i in range(3))
    assert all(h[v]==(t^(cols[0] if v&1 else 0)^(cols[1] if v&2 else 0)^(cols[2] if v&4 else 0)) for v in I8)
    p=tuple(sum(((u&c).bit_count()%2)<<j for j,c in enumerate(cols))-1 for u in range(1,8))
    s=tuple((-1)**((u&t).bit_count()%2) for u in range(1,8))
    assert sorted(p)==list(I7)
    assert all(H[i][g[j]]==s[i]*H[p[i]][j] for i in I7 for j in I8)
    S.append((p,s))
S=sorted(S);assert len(set(S))==168 and len({p for p,s in S})==168

def exps(d,k=n):
    if k==1:yield (d,);return
    for i in range(d+1):
        for e in exps(d-i,k-1):yield (i,)+e

def action(e,p,s):
    o=[0]*n;sgn=1
    for i,k in enumerate(e):o[p[i]]=k;sgn*=s[i]**k
    return tuple(o),sgn

def basis(d):
    rem=set(exps(d));O=[]
    while rem:
        e=max(rem);orb={};bad=False
        for p,s in S:
            f,t=action(e,p,s)
            if f in orb and orb[f]!=t:bad=True
            orb[f]=t
        rem-=orb.keys()
        if not bad:O.append(orb)
    return O
B2,B4,B6=map(basis,(2,4,6));assert list(map(len,(B2,B4,B6)))==[1,4,10]
assert [max(o) for o in B4]==[(4,0,0,0,0,0,0),(2,2,0,0,0,0,0),(2,1,0,1,0,0,0),(1,1,0,1,0,0,1)]
assert [max(o) for o in B6]==[(6,0,0,0,0,0,0),(4,2,0,0,0,0,0),(4,1,0,1,0,0,0),(3,2,0,1,0,0,0),(3,1,0,1,0,0,1),(2,2,2,0,0,0,0),(2,2,0,2,0,0,0),(2,2,0,1,1,0,0),(2,2,0,1,0,0,1),(2,1,1,1,1,0,0)]

def clean(a):return {e:c for e,c in a.items() if c}
def lin(terms):
    d=defaultdict(int)
    for w,p in terms:
        for e,c in p.items():d[e]+=w*c
    return clean(d)
def mul(a,b):
    d=defaultdict(int)
    for e,c in a.items():
        for f,t in b.items():d[tuple(x+y for x,y in zip(e,f))]+=c*t
    return clean(d)
def unit(i,k=1):return tuple(k*(j==i) for j in I7)
def evalp(p,x):return sum(c*math.prod(v**k for v,k in zip(x,e)) for e,c in p.items())
def delta(p):
    d=defaultdict(int)
    for e,c in p.items():
        for i,k in enumerate(e):
            if k>=2:
                f=list(e);f[i]-=2;d[tuple(f)]+=c*k*(k-1)
    return clean(d)
L=[tuple(delta(p).get(max(o),0) for o in B4) for p in B6]
assert L==[(30,0,0,0),(12,24,0,0),(0,0,12,0),(0,0,-12,0),(0,0,0,24),(0,2,0,0),(0,8,0,0),(0,0,-2,0),(0,0,2,0),(0,0,0,6)]
for p,row in zip(B6,L):assert delta(p)==lin(zip(row,B4))
A,B,C,D=B4;R=B2[0];R2=mul(R,R);assert R2==lin(((1,A),(2,B)))
assert mul(R,R2)==lin(zip((1,3,0,0,0,6,6,0,0,0),B6))
F4=(R2,A,C,D)

def qpoly(q):return lin(zip(q,F4))

# PGL normalizer swaps the two Fourier frames; exact quartic pullback.
W=((32,0,0,0),(12,-4,24,-48),(-12,36,8,48),(1,-3,2,28))
H1=tuple(tuple(h[(3*i)%7] if i<7 else h[7] for i in I8) for h in H)
assert all(dot(h,k)%4==0 for h in H1 for k in H)
U=tuple(tuple(dot(h,k)//4 for k in H) for h in H1) # 2 times orthogonal matrix
assert all(dot(h,k)==4*(i==j) for i,h in enumerate(U) for j,k in enumerate(U))
xs=[{unit(j):v for j,v in enumerate(row) if v} for row in U]
powers=[[{zero:1},x] for x in xs]
for i in I7:
    for k in range(2,5):powers[i].append(mul(powers[i][-1],xs[i]))
def subst(p):
    terms=[]
    for e,c in p.items():
        z={zero:1}
        for i,k in enumerate(e):
            if k:z=mul(z,powers[i][k])
        terms.append((c,z))
    return lin(terms)
for i,p in enumerate(F4):assert lin(((2,subst(p)),))==qpoly(W[i])

def primitive(q):
    g=math.gcd(*q);assert g
    return tuple(x//g for x in q)
def swapped(q):return primitive(tuple(dot(q,col) for col in zip(*W)))

# Explicit SOS and Bessel cuts, including the continuous two-by-two Gram family.
f=[lin(((1,{unit(i,2):1}),(-F(1,7),R))) for i in I7]
g=[]
for i in I7:
    z={}
    for e,c in C.items():
        if e[i]==2:
            k=list(e);k[i]=0;z[tuple(k)]=c
    g.append(z)
h=[]
for k in range(1,8):
    h.append({tuple(int(i==a-1 or i==b-1) for i in I7):1 for a,b in it.combinations(range(1,8),2) if a^b==k})
assert not lin((1,z) for z in g)
assert C==lin((1,mul(x,y)) for x,y in zip(f,g))
assert lin((1,mul(x,x)) for x in f)==qpoly((-F(1,7),1,0,0))
assert lin((1,mul(x,x)) for x in g)==qpoly((2,-2,4,-12))
assert lin((1,mul(x,x)) for x in h)==qpoly((F(1,2),-F(1,2),0,6))
assert all(sum(x.get(e,0)*y.get(e,0) for e in set(x)|set(y))==14*(i==j)-2 for i,x in enumerate(g) for j,y in enumerate(g))
assert all(sum(x.get(e,0)*y.get(e,0) for e in set(x)|set(y))==3*(i==j) for i,x in enumerate(h) for j,y in enumerate(h))
assert all(sum(x.get(e,0)*y.get(e,0) for e in set(x)|set(y))==0 for x in g for y in h)
# The Gram row identities imply B >= sum(g_i^2)/14+sum(h_i^2)/3 (orthogonal projections).
assert lin(((1,B),(-F(1,14),qpoly((2,-2,4,-12))),(-F(1,3),qpoly((F(1,2),-F(1,2),0,6)))))==lin(((F(2,21),qpoly((2,-2,-3,-12))),))
sos={(-1,7,0,0),(1,-1,0,12),(2,-2,-3,-12)}
for r in (F(-2),F(-1),F(-1,2),F(-1,4),F(0),F(1),F(2)):
    q=(2-7*r*r,49*r*r-2,4-14*r,-12);den=math.lcm(*(x.denominator for x in q));iq=primitive(tuple(int(x*den) for x in q));sos.add(iq)
    assert lin((1,mul(z,z)) for z in [lin(((1,y),(-7*r,x))) for x,y in zip(f,g)])==qpoly(q)
sos|={swapped(q) for q in list(sos)}

# Data: vertex coordinates z=(den,a,c,d) and strictly positive weights on integer atoms.
path=Path(__file__).with_name('psl7_agent105_data.json')
D0=json.loads(path.read_text())
cuts=[tuple(t) for t in D0['cuts']];assert len(cuts)==32 and len(set(cuts))==32
bern=[(-7,109,-22,60),(-22,315,-22,400),(57,192,20,1600),(94,-63,272,-400),(121,-121,151,400),(48,-48,31,400),(81,-81,88,400),(56,-56,45,400)]
assert set(cuts)<=sos|set(bern)|{swapped(q) for q in bern}
assert all(q in cuts for q in bern)

# Exact boundedness certificates: positive combinations of inequality normals bound each coordinate.
def det3(a):return a[0][0]*(a[1][1]*a[2][2]-a[1][2]*a[2][1])-a[0][1]*(a[1][0]*a[2][2]-a[1][2]*a[2][0])+a[0][2]*(a[1][0]*a[2][1]-a[1][1]*a[2][0])
for i in range(3):
    for sign in (-1,1):
        target=[sign*(j==i) for j in range(3)];found=False
        for rows in it.combinations(cuts,3):
            mat=list(zip(*(q[1:] for q in rows)));det=det3(mat)
            if not det:continue
            w=[F(det3([[target[k] if j==l else mat[k][j] for j in range(3)] for k in range(3)]),det) for l in range(3)]
            if min(w)>=0:
                assert [sum(t*q[j+1] for t,q in zip(w,rows)) for j in range(3)]==target;found=True;break
        assert found
assert all(dot(q,(10,3,0,0))>0 for q in cuts)
V=set()
for rows in it.combinations(cuts,3):
    z=tuple((-1)**i*det3([[x for k,x in enumerate(row) if k!=i] for row in rows]) for i in range(4))
    if not z[0]:continue
    if z[0]<0:z=tuple(-x for x in z)
    z=primitive(z)
    if all(dot(q,z)>=0 for q in cuts):V.add(z)
assert len(V)==37 and V=={tuple(v['z']) for v in D0['vertices']}
# Recover unnormalized positive weights by exact rational elimination from each listed support.
def solve_columns(cols,target):
    n=len(cols);m=len(target);assert n<=m
    rows=[[F(x) for x in row]+[F(t)] for row,t in zip(zip(*cols),target)]
    for i in range(n):
        pivot=next(k for k in range(i,m) if rows[k][i])
        rows[i],rows[pivot]=rows[pivot],rows[i]
        d=rows[i][i];rows[i]=[x/d for x in rows[i]]
        for j in range(m):
            if i!=j and rows[j][i]:
                d=rows[j][i];rows[j]=[x-d*y for x,y in zip(rows[j],rows[i])]
    assert all(not any(row) for row in rows[n:])
    w=[rows[i][-1] for i in range(n)]
    assert all(v>0 for v in w)
    assert [dot(w,row) for row in zip(*cols)]==target
    return w
natoms=0;certs=[]
for v in D0['vertices']:
    den,a,c,d=v['z'];q=(F(a,den),F(den-a,2*den),F(c,den),F(d,den));t=[dot(row,q)/66 for row in L]
    atoms=[tuple(x) for x in v['atoms']];assert all(len(x)==7 and any(x) for x in atoms)
    cols=[[evalp(p,x) for p in B6] for x in atoms];w=solve_columns(cols,t)
    assert sum(u*dot(x,x)**3 for u,x in zip(w,atoms))==1
    natoms+=len(atoms);certs.append((v['z'],atoms,cols,w,t))
assert natoms==344
print('PASS exact group, invariant bases, Laplacian, SOS/PGL identities, 32 cuts, 37 bounded polytope vertices, 370 rational moment equations, 344 positive weights',flush=True)

# Signed ordered chambers. Each direction is in one chamber, modulo the signed group and global sign.
# For a symmetric 4-linear polarization T, store 24*T(ray_i,ray_j,ray_k,ray_l).
# The coefficient of the corresponding gap monomial is this integer / product multiplicity factorials.
M=list(it.combinations_with_replacement(I7,4));assert len(M)==210
MI={m:i for i,m in enumerate(M)};pure=[MI[(i,)*4] for i in I7]
rem=set(it.permutations(I7));orders=[];proj=[p for p,s in S]
while rem:
    o=min(rem);orders.append(o);rem-={tuple(p[i] for i in o) for p in proj}
assert len(orders)==30
signs=[(1,)+s for s in it.product((-1,1),repeat=6)]
# Expand monomials in canonical nested positive rays once, with exact integer coefficients.
E=list(exps(4));EI={e:i for i,e in enumerate(E)}
canon=[]
for e in E:
    fac=[j for j,k in enumerate(e) for _ in range(k)];acc=Counter()
    for js in it.product(*(range(j+1) for j in fac)):acc[MI[tuple(sorted(js))]]+=1
    canon.append(tuple((i,c*math.prod(math.factorial(m.count(k)) for k in I7)) for i,c in acc.items() for m in (M[i],)))
trans={}
for u in I7:
    for v in I7:
        if u==v:continue
        rows=[]
        for m in M:
            r=m.count(u);a=[]
            for k in range(r+1):
                l=list(m)
                for _ in range(k):l[l.index(u)]=v
                a.append((MI[tuple(sorted(l))],math.comb(r,k)*(1<<(4-r))))
            rows.append(tuple(a))
        trans[u,v]=rows

# A deterministic exact midpoint subdivision; both children cover the parent simplex.
# Vertex coordinates share a power-of-two denominator, irrelevant for comparing edge lengths.
def child(B,u,v):return [sum(B[j]*k for j,k in row) for row in trans[u,v]]
def childcell(C,u,v):return tuple(tuple(a+b for a,b in zip(p,C[v])) if i==u else tuple(2*a for a in p) for i,p in enumerate(C))
def dist(a,b):return sum((x-y)**2 for x,y in zip(a,b))
def prove(B,C,dep,stats):
    stats[0]+=1;stats[2]=max(stats[2],dep);assert dep<=12
    neg=[i for i,b in enumerate(B) if b<0]
    if not neg:stats[1]+=1;return
    assert all(B[i]>=0 for i in pure)
    ed=set()
    for i in neg:ed.update((u,v) for u,v in it.combinations(M[i],2) if u!=v)
    # C++ discovery used first longest edge in lexicographic order, reproduced exactly here.
    u,v=max(sorted(ed,reverse=True),key=lambda p:(dist(C[p[0]],C[p[1]]),-p[0],-p[1]))
    prove(child(B,u,v),childcell(C,u,v),dep+1,stats)
    prove(child(B,v,u),childcell(C,v,u),dep+1,stats)

# Generate each chamber's coefficients using sparse exact nested expansion. A separate proof per cut.
expected=[(1920,1920,0),(4368,3144,3),(7138,4529,5),(16222,9071,12),(2540,2230,4),(3352,2636,4),(2740,2330,4),(2828,2374,3)]
polys=[qpoly(q) for q in bern];stats=[[0,0,0] for _ in bern]
# Combine all eight cut coefficients in a vector for each x^e to reuse chamber expansion.
cp={e:tuple(p.get(e,0) for p in polys) for e in E};cp={e:v for e,v in cp.items() if any(v)}
for o in orders:
    # x_{o[k]}=s_{o[k]} sum_{j<=k} gap_j. Rays indexed by gap j.
    rows=[(e,cs,canon[EI[tuple(e[j] for j in o)]]) for e,cs in cp.items()]
    rank={j:k for k,j in enumerate(o)}
    for s in signs:
        C0=tuple(tuple(s[j] if rank[j]>=k else 0 for j in I7) for k in I7)
        BB=[[0]*210 for _ in bern]
        for e,cs,rr in rows:
            sg=math.prod(s[j]**e[j] for j in I7)
            for k,c in enumerate(cs):
                if c:
                    w=c*sg;dst=BB[k]
                    for i,t in rr:dst[i]+=w*t
        for k,B0 in enumerate(BB):prove(B0,C0,0,stats[k])
print('PASS exact ordered-chamber Bernstein counts:',stats,flush=True)
assert [tuple(s) for s in stats]==expected

# Optional but cheap: exhaustive overgroups of a fixed 7-cycle in S7.
# Every transitive subgroup contains a 7-cycle (Cauchy); adding generators reaches every overgroup.
P=list(it.permutations(I7));PI={p:i for i,p in enumerate(P)}
@lru_cache(None)
def left(g):return tuple(PI[comp(P[g],h)] for h in P)
@lru_cache(None)
def right(g):return tuple(PI[comp(h,P[g])] for h in P)
def cl(gens):
    maps=[right(g) for g in gens];H={0};todo=[0]
    while todo:
        x=todo.pop()
        for m in maps:
            y=m[x]
            if y not in H:H.add(y);todo.append(y)
    return frozenset(H)
def double(gens):
    maps=[m for g in gens for m in (left(g),right(g))];rem=set(range(len(P)))
    while rem:
        g=min(rem);rem.remove(g);todo=[g]
        while todo:
            x=todo.pop()
            for m in maps:
                y=m[x]
                if y in rem:rem.remove(y);todo.append(y)
        yield g
c=PI[tuple((x+1)%7 for x in I7)];H0=cl((c,));seen={H0:(c,)};todo=[H0];ncl=0
while todo:
    K=todo.pop();gens=seen[K]
    if len(K)==len(P):continue
    for g in double(gens):
        if g in K:continue
        J=cl(gens+(g,));ncl+=1
        if J not in seen:seen[J]=gens+(g,);todo.append(J)
assert sorted(map(len,seen))==[7,14,21,42,168,168,2520,5040] and ncl==177
std={tuple(i-1 for i in t) for t in it.combinations(range(1,8),3) if t[0]^t[1]^t[2]==0};assert len(std)==7
for K in seen:
    if len(K)<168:assert all(comp(P[g],comp(P[c],tuple(P[g].index(i) for i in I7))) in [P[j] for j in H0] for g in seen[K])
    if len(K)==168:
        T=set(it.combinations(I7,3));orbs=[]
        while T:
            t=min(T);O={tuple(sorted(P[g][i] for i in t)) for g in K};T-=O;orbs.append(O)
        fano=[O for O in orbs if len(O)==7];assert len(fano)==1
        assert any({tuple(sorted(p[i] for i in t)) for t in fano[0]}==std for p in P)
    if len(K)==2520:assert all(sum(p[i]>p[j] for i in I7 for j in range(i+1,7))%2==0 for p in (P[g] for g in K))
print('PASS 8 overgroups of fixed 7-cycle, 177 closures, both order-168 groups conjugate to GL(3,2)',flush=True)
