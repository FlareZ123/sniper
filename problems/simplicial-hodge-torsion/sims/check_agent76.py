#!/usr/bin/env python3
"""Independent exact audit of A56's eight-sheet example and A76's exponent family."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import gcd

U=(1,3,5,7)
k={1:0,3:4,5:4,7:0}
G=tuple(product(U,range(8)))
I=(1,0)
def mul(g,h):
    u,b=g; v,c=h
    return u*v%8,(b+u*c)%8

def inv(g):
    u,b=g
    return u,-u*b%8

def act(g,i,twisted=False):
    u,b=g
    return (u*i+b-(k[u] if twisted else 0))%8

w=(2,1,0,0,2,0,0,1)
z=(7,10,1,-14,7,-14,1,10)
M=lambda i,j:w[(i-j)%8]
N=lambda i,j:z[(i-j)%8]
assert all(sum(M(i,l)*N(l,j) for l in range(8))==48*(i==j) for i,j in product(range(8),repeat=2))
assert all(M(i,act(g,j))==M(act(inv(g),i,True),j) for g,i,j in product(G,range(8),range(8)))
# Distinct check: group relations evaluated in 7-dimensional F2 module.
def perm_bits(g,bits):
    return sum(1<<act(g,i) for i in range(8) if bits>>i&1)
def canon(bits):
    return min(bits,bits^255)
def gamul(a,b):
    u,g=a; v,h=b
    return canon(u^perm_bits(g,v)),mul(g,h)
def gainv(a):
    u,g=a; h=inv(g)
    return canon(perm_bits(h,u)),h

gens={1:(0,(1,1)),2:(0,(3,0)),3:(0,(5,0)),4:(1,I)}
def wi(a): return [-x for x in reversed(a)]
def cm(a,b): return a+b+wi(a)+wi(b)
t,r,s,x=([i] for i in range(1,5))
rels=[t*8,r*2,s*2,x*2,cm(r,s),cm(r,x),cm(s,x),r+t+wi(r)+wi(t)*3,s+t+wi(s)+t*3]
rels += [cm(x,t*j+x+wi(t)*j) for j in (1,2,4)]
rels += [(x+t)*8]
assert len(rels)==13 and sum(map(len,rels))==94
for rel in rels:
    g=(0,I)
    for i in rel: g=gamul(g,gens[i] if i>0 else gainv(gens[-i]))
    assert g==(0,I),rel
seen={(0,I)}; frontier=list(seen)
while frontier:
    a=frontier.pop()
    for g in gens.values():
        b=gamul(a,g)
        if b not in seen: seen.add(b); frontier.append(b)
assert len(seen)==4096

def orbits(group,universe,action):
    remain=set(universe); result=[]
    while remain:
        a=min(remain); orbit={action(g,a) for g in group}
        assert orbit<=remain
        remain-=orbit; result.append(sorted(orbit))
    return result
H=[(u,0) for u in U]; K=[(u,k[u]) for u in U]
oh=orbits(H,range(8),act); ok=orbits(K,range(8),act)
assert oh==[[0],[1,3,5,7],[2,6],[4]]
assert ok==[[0,4],[1,7],[2,6],[3,5]]
assert gcd(*map(len,oh))==1 and gcd(*map(len,ok))==2

# Build base independently, recording directed edge voltages. Transport is a
# left permutation action; each forward generator loop has inverse voltage.
E={}; T=set(); n=9

def edge(a,b,g):
    assert a!=b
    for u,v,h in [(a,b,g),(b,a,inv(g))]:
        if (u,v) in E: assert E[u,v]==h
        E[u,v]=h

def tri(a,b,c):
    assert len({a,b,c})==3
    assert mul(E[b,c],E[a,b])==E[a,c]
    f=tuple(sorted((a,b,c)))
    assert f not in T
    T.add(f)
loops={}
for i in range(1,5):
    a,b=2*i-1,2*i
    loops[i]=[0,a,b,0]
    edge(0,a,I); edge(a,b,I); edge(b,0,inv(gens[i][1]))
for rel in rels:
    walk=[0]
    for j in rel:
        seg=loops[abs(j)] if j>0 else list(reversed(loops[-j]))
        assert walk[-1]==seg[0]
        walk+=seg[1:]
    m=len(walk)-1
    assert walk[0]==walk[-1]==0
    top=list(range(n,n+m)); c=n+m; n+=m+1
    path=I
    for j in range(m):
        a,b=walk[j],walk[j+1]; u,v=top[j],top[(j+1)%m]; g=E[a,b]
        edge(a,u,I); edge(b,v,I); edge(u,b,g); edge(u,v,g)
        edge(c,u,path); path=mul(g,path)
        tri(u,a,b); tri(u,v,b)
    assert path==I
    for j in range(m): tri(c,top[j],top[(j+1)%m])
base_edges=sorted((a,b) for a,b in E if a<b)
assert (n,len(base_edges),len(T))==(304,1140,846)

# Lift from every least vertex with every sheet and verify all incidences,
# including the adjoint intertwining. Independently compute mod-2 rank via
# sparse Python integer elimination in the actual lifted D2 matrix.
face_blocks=set()
for f in [*base_edges,*sorted(T)]:
    for omit in range(len(f)):
        sub=f[:omit]+f[omit+1:]
        g=I if omit else E[f[0],sub[0]]
        face_blocks.add((g,(-1)**omit))
        for i,j in product(range(8),repeat=2):
            assert M(i,act(g,j))==M(act(inv(g),i,True),j)
            assert M(i,act(inv(g),j))==M(act(g,i,True),j)

def rank2(cols):
    piv={}
    for col in cols:
        while col:
            h=col.bit_length()-1
            if h in piv: col^=piv[h]
            else: piv[h]=col; break
    return len(piv)

def check_cover(twist):
    def lift(face,i):
        a=face[0]
        return tuple(v*8+(i if v==a else act(E[a,v],i,twist)) for v in face)
    ee=[lift(e,i) for e in base_edges for i in range(8)]
    tt=[lift(f,i) for f in sorted(T) for i in range(8)]
    assert len(set(ee))==9120 and len(set(tt))==6768
    idx={e:i for i,e in enumerate(ee)}
    neighbors=defaultdict(set)
    for a,b in ee: neighbors[a].add(b); neighbors[b].add(a)
    visited={0}; stack=[0]
    while stack:
        for v in neighbors[stack.pop()]:
            if v not in visited: visited.add(v); stack.append(v)
    assert len(visited)==n*8
    columns=[]
    for f in tt:
        es=list(combinations(f,2))
        assert len(set(es))==3 and all(e in idx for e in es)
        columns.append(sum(1<<idx[e] for e in es))
    rank=rank2(columns)
    return rank,len(ee)-n*8+1-rank
assert check_cover(False)==(6684,5)
assert check_cover(True)==(6683,6)
print('A56 exact independent reconstruction PASS: group 4096, base (304,1140,846), covers (2432,9120,6768), mod2 ranks 6684/6683, b1=5/6')

# A76 family over F_{p^2}; multiplication in a quadratic extension using a
# deterministically chosen irreducible monic polynomial.
def field_test(p):
    c0,c1=next((a,b) for a,b in product(range(p),repeat=2) if all((t*t+b*t+a)%p for t in range(p)))
    els=tuple(product(range(p),repeat=2)); zero=(0,0); one=(1,0)
    def add(a,b):return tuple((a[i]+b[i])%p for i in range(2))
    def neg(a):return tuple(-t%p for t in a)
    def times(a,b):
        x,y=a; z,w=b
        return (x*z-c0*y*w)%p,(x*w+y*z-c1*y*w)%p
    def power(a,e):
        out=one
        while e:
            if e&1:out=times(out,a)
            a=times(a,a); e>>=1
        return out
    frob={a:power(a,p) for a in els}
    assert all(frob[add(a,b)]==add(frob[a],frob[b]) for a,b in product(els,repeat=2))
    assert all(times(a,power(a,p*p-2))==one for a in els if a!=zero)
    # conjugation by (v,0,0) sends (0,0,u) to (0,-uv,u)
    for u in els:
        if u!=zero:
            v=neg(power(u,p-1))
            assert neg(times(u,v))==frob[u]
    assert not any(all(neg(times(u,v))==frob[u] for u in els) for v in els)
    szH=[]; szK=[]
    for v in els:
        for twisted,sizes in [(False,szH),(True,szK)]:
            image={add(times(u,v),frob[u] if twisted else zero) for u in els}
            assert p*p%len(image)==0
            sizes.extend([len(image)]*(p*p//len(image)))
    assert len(szH)==len(szK)==2*p*p-1
    assert Counter(szH)=={1:p*p,p*p:p*p-1}
    assert Counter(szK)=={p:p*(p+1),p*p:p*p-p-1}
    assert gcd(*szH)==1 and gcd(*szK)==p
    for m in (1,2,3):
        # gcd over all products: no need to enumerate r^m copies.
        assert gcd(*(a**m for a in set(szK)))==p**m
    print('p=%d: H orbit sizes %s; K orbit sizes %s; gcd 1/%d' %(p,dict(Counter(szH)),dict(Counter(szK)),p))
for p in (2,3,5,7,11):field_test(p)
print('A76 finite-field cocycle/orbit checks PASS (analytic proof covers all primes and exponents)')
