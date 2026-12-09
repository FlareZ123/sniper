#!/usr/bin/env python3
"""Exact certificate: simultaneous identification of G and its odd x-translate costs 1/3.
Only the Python standard library is needed; no optimizer or float arithmetic.
"""
from base64 import b64decode
from zlib import decompress
from struct import unpack
from pathlib import Path
from fractions import Fraction
from math import gcd,lcm
from collections import defaultdict
from full_overlap_gluing_agent30 import PHASE, neighbors,closed,ball,g

SHIFTS=[(-1,0),(1,-1),(0,-1),(2,-1),(-2,0),(0,-2),(-1,-2),(-1,-1),(-1,2),(3,-1),(-3,0),(-2,-2),(-2,2),(1,-3),(-2,-1),(0,-3),(2,-3),(4,-1)]
N=646
D_EXPECTED=24921654388239494818856442971610672015127

def move(v,u):
    x,y=v; a,b=u
    return x+(-a if y%2 else a),y+b

def clauses(S):
    centers=set().union(*(ball(v,2) for v in S)); out=set()
    for v in centers:
        a=closed(v)
        if a<=S:out.add(a)
        for w in ball(v,2)-{v}:
            b=a^closed(w)
            if b<=S:assert b;out.add(b)
    return {a for a in out if not any(b<a for b in out)}

def projector(points,idx):
    w=[0]*16
    for i,u in enumerate(points):w[idx[u]]=1<<i
    def tab(weights):
        a=[0]*(1<<len(weights))
        for p in range(1,len(a)):
            b=p&-p;a[p]=a[p^b]|weights[b.bit_length()-1]
        return a
    return tab(w[:8]),tab(w[8:])

def solve_exact(rows,n):
    """Integer primitive-row elimination, then exact rational back substitution."""
    R={i:r.copy() for i,r in enumerate(rows)};cols=defaultdict(set)
    for i,r in R.items():
        for j in r:
            if j<n:cols[j].add(i)
    piv=[]
    while R:
        ri=min(R,key=lambda k:len(R[k]));p=R[ri]
        if len(p)==1:
            assert p[n]==0;del R[ri];continue
        candidates=sorted(R,key=lambda k:len(R[k]))[:30]
        ri,j=min(((i,j) for i in candidates for j in R[i] if j<n),key=lambda q:((len(R[q[0]])-2)*(len(cols[q[1]])-1),abs(R[q[0]][q[1]])!=1,len(R[q[0]]),abs(R[q[0]][q[1]])))
        p=R.pop(ri);z=p[j];piv.append((j,p));other=tuple(cols[j]-{ri})
        for k in p:
            if k<n:cols[k].remove(ri)
        for i in other:
            q=R[i];w=q[j];gg=gcd(z,w);a=z//gg;b=w//gg;new={k:a*x for k,x in q.items()}
            for k,x in p.items():new[k]=new.get(k,0)-b*x
            new={k:x for k,x in new.items() if x or k==n};d=gcd(*new.values())
            if d>1:new={k:x//d for k,x in new.items()}
            for k in q.keys()-new.keys():
                if k<n:cols[k].remove(i)
            for k in new.keys()-q.keys():
                if k<n:cols[k].add(i)
            R[i]=new
    assert len(piv)==n
    X=[Fraction(0) for _ in range(n)]
    for j,p in reversed(piv):X[j]=(Fraction(p[n])-sum(x*X[k] for k,x in p.items() if k!=j and k<n))/p[j]
    return X

def verify():
    # Translation by 2 in x and the glide F=move((0,1),.) preserve G.
    # Their finite parity checks suffice because all neighbor offsets are 2-periodic.
    for v in PHASE:
        for t in ((2,0),(0,1)):
            assert {move(t,u) for u in neighbors(v)}==neighbors(move(t,v))
    # The 90-degree graph automorphism used for vertical periods.
    for v in PHASE:
        assert {g((0,1),u) for u in neighbors(v)}==neighbors(g((0,1),v))
    S={(x,y) for x in range(-1,3) for y in range(-1,3)};vs=sorted(S);idx={v:i for i,v in enumerate(vs)}
    cs=clauses(S)|{frozenset((x+1,y) for x,y in a) for a in clauses({(x-1,y) for x,y in S})}
    cm=[sum(1<<idx[v] for v in a) for a in cs];assert len(cm)==20
    patterns=[p for p in range(1<<16) if all(p&m for m in cm)];assert len(patterns)==53276
    maps=[];off=0
    for t in SHIFTS:
        A=tuple(u for u in vs if move(t,u) in S);B=tuple(move(t,u) for u in A)
        maps.append((off,projector(A,idx),projector(B,idx)));off+=1<<len(A)
    assert off==10080
    data=unpack('<'+'H'*(2*N),decompress(b64decode(Path(__file__).with_suffix('.b64').read_text())))
    support,eq=data[:N],data[N:];assert len(set(support))==len(set(eq))==N and all(k<off for k in support)
    ind={k:j for j,k in enumerate(support)};valid=set(patterns);rows=[];root=1<<idx[(0,0)]
    for p in eq:
        assert p in valid
        r={N:3*bool(p&root)-1}
        for o,(al,ah),(bl,bh) in maps:
            for k,z in ((o+(al[p&255]|ah[p>>8]),1),(o+(bl[p&255]|bh[p>>8]),-1)):
                if k in ind:
                    j=ind[k];r[j]=r.get(j,0)+z
        rows.append({j:z for j,z in r.items() if z or j==N})
    X=solve_exact(rows,N);D=lcm(*(x.denominator for x in X));assert D==D_EXPECTED
    Z=[0]*off
    for j,x in zip(support,X):Z[j]=int(x*D)
    assert all(x*D==Z[j] for j,x in zip(support,X))
    minimum=None;tight=0
    for p in patterns:
        q=D*(3*bool(p&root)-1)
        for o,(al,ah),(bl,bh) in maps:q-=Z[o+(al[p&255]|ah[p>>8])]-Z[o+(bl[p&255]|bh[p>>8])]
        minimum=q if minimum is None else min(minimum,q);tight+=q==0
    assert (minimum,tight)==(0,935)
    # The y=0 mod 3 stripe is an identifying code for G; its horizontal
    # translation invariance also makes it a code for the shifted graph.
    for x in range(2):
        for y in range(6):
            v=(x,y);a={u for u in closed(v) if u[1]%3==0};assert a
            for w in ball(v,2)-{v}:assert a!={u for u in closed(w) if u[1]%3==0}
    print('Exact 1/3 certificate:',len(patterns),'patterns,',N,'coefficients,',tight,'tight; D =',D)

if __name__=='__main__':verify()
