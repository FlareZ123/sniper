#!/usr/bin/env python3
"""Exact finite certificate for A8's rank-six metric lift exclusion.
Only Python standard library. Coordinates and character indices are zero-based.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from math import gcd, lcm, prod, comb
from collections import Counter, defaultdict
from functools import reduce

N=6
I=set(range(N))
T=[frozenset(s) for s in combinations(range(N),3) if 0 in s]
idx={s:i for i,s in enumerate(T)}
def canon(s):
    s=frozenset(s)
    return s if 0 in s else frozenset(I-s)
def norm(r):
    r=tuple(map(int,r)); g=gcd(*r)
    if not g:return r
    if next(a for a in r if a)<0:g=-g
    return tuple(a//g for a in r)
def piv(r):return next(i for i,a in enumerate(r) if a)
def red(r,B):
    r=norm(r)
    for w in B:
        i=piv(w)
        if r[i]:r=norm(a*w[i]-b*r[i] for a,b in zip(r,w))
    return r
def add(B,r):
    r=red(r,B)
    if not any(r):return B
    i=piv(r)
    return tuple(sorted([norm(a*r[i]-b*w[i] for a,b in zip(w,r)) if w[i] else w for w in B]+[r],key=piv))
def echelon(rows):
    B=()
    for r in rows:B=add(B,r)
    return B
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def one_line(B):
    assert len(B)==9
    ps=[piv(r) for r in B]
    j=next(i for i in range(10) if i not in ps)
    L=lcm(*(abs(r[p]) for p,r in zip(ps,B)))
    c=[0]*10;c[j]=L
    for p,r in zip(ps,B):c[p]=-L*r[j]//r[p]
    return norm(c)

# Heights of the four pairs above each two-coordinate projection.
roots=[(i,j,e) for i,j in combinations(range(6),2) for e in (-1,1)]
def root(k):
    i,j,e=k
    return tuple(int(a==i)+e*int(a==j) for a in range(6))
def height_forms(k):
    i,j,e=k
    R=I-{i,j};a=min(R)
    V=[]
    for b in sorted(R-{a}):
        ab={a,b};cd=R-ab
        v=[0]*10
        v[idx[canon(ab|{i})]]=1
        v[idx[canon(cd|{i})]]=e
        V.append(v)
    return [tuple(sum(s*v[q] for s,v in zip(ss,V)) for q in range(10))
            for ss in product((-1,1),repeat=3) if prod(ss)==e]
HF={k:height_forms(k) for k in roots}
edges=list(combinations(range(4),2))
F={k:[norm(a-b for a,b in zip(HF[k][i],HF[k][j])) for i,j in edges] for k in roots}
tri=[tuple(k for k,(i,j) in enumerate(edges) if i in S and j in S) for S in combinations(range(4),3)]
matchings=[(0,5),(1,4),(2,3)]
def heights(c,k):return [dot(r,c) for r in HF[k]]
def branch(B,targets):
    choice=None
    for k in roots:
        rs=[red(r,B) for r in F[k]]
        zs=[i for i,r in enumerate(rs) if not any(r)]
        # Two incident equality edges force a forbidden triple of equal heights.
        if any(sum(i in zs for i in S)>=2 for S in tri):return "grid"
        if k not in targets:continue
        if targets[k]==3:
            if zs:continue
            children={add(B,r) for r in rs}
        else:
            if len(zs)==2:continue
            children=set()
            for a,b in matchings:
                if zs and zs[0] not in (a,b):continue
                B1=add(add(B,rs[a]),rs[b])
                if len(B1)<10:children.add(B1)
        if choice is None or len(children)<len(choice):choice=children
    return "leaf" if choice is None else choice
def scan(targets,start=()):
    seen=set(); leaves=set(); stack=[start]
    while stack:
        B=stack.pop()
        if B in seen:continue
        seen.add(B)
        if len(B)==10:continue
        ch=branch(B,targets)
        if ch=="grid":continue
        if ch=="leaf":leaves.add(B)
        else:stack.extend(sorted(ch))
    return leaves,len(seen)

perms=list(permutations(range(6)))
signs=[s for s in product((-1,1),repeat=6) if prod(s)==1]
pmaps=[tuple(idx[canon({p[j] for j in t})] for t in T) for p in perms]
def transf(c,p,s,pm):
    out=[0]*10
    for i,t in enumerate(T):out[pm[i]]=c[i]*prod(s[p[j]] for j in t)
    return tuple(out)
def orbit(c):
    return {norm(transf(c,p,s,pm)) for p,pm in zip(perms,pmaps) for s in signs}
A=(1,-1,-1,1,-1,1,1,1,1,1)
B=(1,-1,0,0,0,1,0,1,0,0)
OA,OB=orbit(A),orbit(B)
assert (len(OA),len(OB))==(96,60)
# For P6>0 every root has <=3 heights. By transitivity on the six pairs
# of complementary sign patterns above root (0,1,-1), fix its first equality.
L,visited=scan(dict.fromkeys(roots,3),(F[roots[0]][0],))
assert len(L)==420 and all(len(b)==9 for b in L)
compatible=set()
for b in L:
    c=one_line(b); lhs=[]; rhs=[]
    for k in roots:
        H=Counter(heights(c,k));assert max(H.values())<=2 and len(H)<=3
        if len(H)==3:
            lhs.append(root(k))
            rhs.append(2*next(h for h,n in H.items() if n==2))
    if len(echelon(lhs))==len(echelon([r+(h,) for r,h in zip(lhs,rhs)])):
        compatible.add(c)
assert len(compatible)==36 and compatible<=OA|OB
print("no four-height branch:",visited,"subspaces;",len(L),"lines;",len(compatible),"pass P5 compatibility")
# For P6=0, if roots with >=3 heights fail to span, some normal has k
# nonzero entries all ±1. Normalize by permutations and even sign flips.
for k in range(1,7):
    for minus in ([False,True] if k==6 else [False]):
        x=tuple((-1 if minus and j==5 else 1) if j<k else 0 for j in range(6))
        targets={r:2 for r in roots if dot(x,root(r))}
        L,n=scan(targets)
        assert all(len(b)==9 for b in L)
        C={one_line(b) for b in L}
        assert len(C)==(6 if k==6 and minus else 0) and C<=OA
        print("span branch",k,minus,":",n,"subspaces;",len(C),"lines")

# Signed-permutation averaging for the two exceptional lines.
def stabilizer(c):
    g=[]
    for p,pm in zip(perms,pmaps):
        for s in signs:
            r=transf(c,p,s,pm)
            if r==c:g.append((p,s,1))
            elif r==tuple(-a for a in c):g.append((p,s,-1))
    return g
def comps(n,k):
    if k==1:yield (n,)
    else:
        for i in range(n+1):
            for r in comps(n-i,k-1):yield (i,)+r
def mon_orbits(g):
    pending=set(comps(6,7));out=[]
    while pending:
        e=min(pending);o=defaultdict(set)
        for p,s,t in g:
            ee=[0]*7
            for i,j in enumerate(p):ee[j]=e[i]
            ee[6]=e[6];ee=tuple(ee)
            sg=prod(s[j]**ee[j] for j in range(6))*t**ee[6]
            o[ee].add(sg)
        pending-=set(o)
        if all(len(v)==1 for v in o.values()):
            out.append([(e,next(iter(v))) for e,v in sorted(o.items())])
    return out
def lift(c,u):return u+(sum(a*prod(u[j] for j in t) for a,t in zip(c,T)),)
def wz_pairs(c):
    out=[]
    for i,j,e in roots:
        R=sorted(I-{i,j})
        for s in product((-1,1),repeat=4):
            if s[0]!=1 or prod(s)!=e:continue
            u=[0]*6;v=[0]*6;u[i]=v[i]=1;u[j]=v[j]=e
            for k,sg in zip(R,s):u[k]=sg;v[k]=-sg
            u=lift(c,tuple(u));v=lift(c,tuple(v))
            out.append((tuple((a+b)//2 for a,b in zip(u,v)),
                        tuple((a-b)//2 for a,b in zip(u,v))))
    return out
def act(x,g):
    p,s,t=g;r=[0]*7
    for i,j in enumerate(p):r[j]=s[j]*x[i]
    r[6]=t*x[6]
    return tuple(r)
def pairkey(w,z):return norm(w),norm(z)
def reps(c,g):
    pending={pairkey(w,z):(w,z) for w,z in wz_pairs(c)}
    out=[]
    while pending:
        w,z=pending[min(pending)];out.append((w,z))
        for gg in g:pending.pop(pairkey(act(w,gg),act(z,gg)),None)
    return out
def deval(e,x,dd):
    p=1
    for n,a,d in zip(e,x,dd):
        if n<d:return 0
        for j in range(d):p*=n-j
        p*=a**(n-d)
    return p
def orow(O,x,dd=(0,)*7):
    return [sum(s*deval(e,x,dd) for e,s in o) for o in O]
def brow(O,w,z,k):
    out=[]
    for o in O:
        a0=0
        for e,sg in o:
            p=[1]
            for a,b,n in zip(w,z,e):
                terms=[comb(n,j)*a**(n-j)*b**j for j in range(n+1)]
                p=[sum(p[j]*terms[t-j] for j in range(max(0,t-n),min(t+1,len(p))))
                   for t in range(min(k,len(p)-1+n)+1)]
            if k<len(p):a0+=sg*p[k]
        out.append(a0)
    return out
def eqs(c,g,O):
    rows=[]
    for w,z in reps(c,g):
        for x in (w,z):
            for i in range(7):
                rows.append(orow(O,x,[int(j==i) for j in range(7)])+[0])
        for k in range(7):rows.append(brow(O,w,z,k)+[int(k==4)])
        # Hessian at the order-four zero w kills z for PSD P.
        for i in range(7):
            r=[0]*len(O)
            for k in range(7):
                if z[k]:
                    rr=orow(O,w,[int(j==i)+int(j==k) for j in range(7)])
                    r=[a+z[k]*b for a,b in zip(r,rr)]
            rows.append(r+[0])
    return rows

# Sparse rational polynomial arithmetic (Fraction coefficients).
from fractions import Fraction as Q
def plus(*polys):
    r=defaultdict(Q)
    for p in polys:
        for e,a in p.items():r[e]+=a
    return {e:a for e,a in r.items() if a}
def scale(p,a):return {e:Q(a)*b for e,b in p.items() if a*b}
def mul(p,q):
    r=defaultdict(Q)
    for e,a in p.items():
        for f,b in q.items():r[tuple(i+j for i,j in zip(e,f))]+=a*b
    return {e:a for e,a in r.items() if a}
def pw(p,n):
    r={(0,)*7:Q(1)}
    for _ in range(n):r=mul(r,p)
    return r
def var(i,a=1):return {tuple(int(j==i) for j in range(7)):Q(a)}
def sumprod(factors):return reduce(mul,factors,{(0,)*7:Q(1)})
def orcoeff(p,O):
    c=[];seen=set()
    for o in O:
        a=p.get(o[0][0],0)*o[0][1]
        assert all(p.get(e,0)==a*s for e,s in o)
        c.append(a);seen.update(e for e,s in o)
    assert set(p)<=seen
    return c
gA=stabilizer(A);gB=stabilizer(B);oA=mon_orbits(gA);oB=mon_orbits(gB)
assert (len(gA),len(gB),len(oA),len(oB))==(240,384,24,15)
eA=eqs(A,gA,oA);eB=eqs(B,gB,oB)
bA=echelon(eA);bB=echelon(eB)
assert (len(bA),len(bB))==(21,13)
assert all(piv(r)<len(oA) for r in bA) and all(piv(r)<len(oB) for r in bB)
# Case B: an exact negative positive-weight combination of two evaluations.
x1=(0,0,1,1,-1,0,0);x2=(1,1,1,-1,1,1,0)
r=[32*a+b for a,b in zip(orow(oB,x1),orow(oB,x2))]
assert not any(red(r+[-1],bB))
# Case A: y_i=n_i*x_i, z=t/2. Define S,F,H and a basis for its
# three-dimensional affine solution space.
n=(-1,1,-1,1,-1,1)
y=[var(i,n[i]) for i in range(6)];z=var(6,Q(1,2))
p1=plus(*y);p2=plus(*(pw(a,2) for a in y));p3=plus(*(pw(a,3) for a in y))
S=plus(*(pw(a,6) for a in y),
       *(scale(mul(pw(y[i],4),pw(y[j],2)),-1) for i in I for j in I if i!=j),
       *(scale(sumprod([pw(y[i],2) for i in t]),2) for t in combinations(range(6),3)))
P0=scale(S,Q(1,16));W=scale(plus(P0,sumprod(y)),-1)
Fc=plus(scale(p3,16),scale(pw(p1,3),-1),scale(mul(p1,pw(z,2)),-12))
Ds=[]
for a,t in zip(A,T):
    q=-a*prod(n[i] for i in t)
    Ds.append(scale(sumprod([y[i] for i in sorted(t)]),q))
    Ds.append(scale(sumprod([y[i] for i in sorted(I-t)]),-q))
D=plus(*Ds)
Hc=plus(mul(z,plus(scale(p2,8),scale(pw(p1,2),-3),scale(pw(z,2),-4))),scale(D,8))
vectors=[orcoeff(p,oA) for p in (P0,W,pw(Fc,2),pw(Hc,2))]
for j,v in enumerate(vectors):
    assert all(dot(row[:-1],v)==(row[-1] if j==0 else 0) for row in eA)
# Independence by exact integer rank after clearing row denominators.
def clear(r):
    L=lcm(*(Q(a).denominator for a in r))
    return tuple(int(a*L) for a in r)
assert len(echelon([clear(v) for v in vectors[1:]]))==3
print("exception A: exact affine family; exception B: exact -1 evaluation certificate")
