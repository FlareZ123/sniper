#!/usr/bin/env python3
"""Exact two-carrier, multi-gap packed-run pole restrictions (Agent 13).

The 50-vector is in A104 order P,S,T,E,LA,LB,RA,RB,EP. All gates
are necessary for Mahonianity, not sufficient. No third-party dependencies.
"""
from functools import lru_cache
from itertools import permutations, product, combinations_with_replacement
from math import comb
import argparse

ORDERS=tuple(permutations(range(4)))
TYPES=tuple(permutations((1,2,3)))
TYPE={p:i for i,p in enumerate(TYPES)}
P,S,T,E,LA,LB,RA,RB=range(0,48,6)
Z=(0,)*51

def typ(a,b,c):
    assert len({a,b,c})==3
    return TYPE[(1+(b<a)+(c<a),1+(a<b)+(c<b),1+(a<c)+(b<c))]

def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def score(v,W): return v[0]+sum(x*y for x,y in zip(v[1:],W))

def standardize(w):
    rank={x:i+1 for i,x in enumerate(sorted(w))}
    assert len(rank)==len(w)
    return tuple(rank[x] for x in w)

def literal_features(w):
    """Constant MAK and exact counts of the 50 A104 columns."""
    a,b,c,d=w[0],w[1],w[-2],w[-1]
    n=len(w)
    v=[0]*50
    m=sum(1+sum(y<x for y in w[i+2:])+sum(y<z for y in w[:i])
          for i,(x,z) in enumerate(zip(w,w[1:])) if x>z)
    v[P+typ(*w[:3])]+=1
    v[S+typ(*w[-3:])]+=1
    v[48+(a>d)]+=1
    for i in range(1,n-3):v[T+typ(*w[i:i+3])]+=1
    for y in w[1:-1]:v[E+typ(a,y,d)]+=1
    for y in w[2:]:v[LA+typ(a,b,y)]+=1
    for y in w[:-2]:v[RA+typ(y,c,d)]+=1
    for i in range(1,n-1):v[LB+typ(a,w[i],w[i+1])]+=1
    for i in range(n-2):v[RB+typ(w[i],w[i+1],d)]+=1
    return (m,*v)

def homogeneous(o,g):
    a,b,c,d=(4*o.index(i)+2 for i in range(4))
    y=4*g
    v=[0]*50
    v[T]+=1
    v[E+typ(a,y,d)]+=1
    v[LA+typ(a,b,y)]+=1
    v[RA+typ(y,c,d)]+=1
    v[LB+typ(a,y,y+1)]+=1
    v[RB+typ(y,y+1,d)]+=1
    B=int(a>b and a>y)+int(c>d and d>y)+int(b>y)
    return (B,*v)

def reversed_negative(W):
    out=[0]*50
    for i,j in ((P,S),(S,P),(T,T),(E,E),(LA,RA),(RA,LA),(LB,RB),(RB,LB)):
        for k,p in enumerate(TYPES):out[i+k]=-W[j+TYPE[p[::-1]]]
    out[48],out[49]=-W[49],-W[48]
    return out

def templates():
    for o in ORDERS:
        for g in range(5):
            for left,right in product((False,True),repeat=2):
                if left and o.index(1)>=g:continue
                if right and o.index(2)<g:continue
                for s in range(maxgap(o,g,left,right)+1):yield o,g,left,right,s

def maxgap(o,g,left,right):
    return g if left else min(g,o.index(1))

def swapped(n,S):
    z=list(range(n));S=tuple(sorted(S))
    assert all(0<=i<n-1 for i in S) and all(j-i>=2 for i,j in zip(S,S[1:]))
    for i in S:z[i],z[i+1]=z[i+1],z[i]
    return z

def packed(o,g,left,right,s,gaps=(),first_swaps=(),open_swaps=(),close_swaps=()):
    """Literal carrier template with three independent matching variations."""
    assert (not left or o.index(1)<g) and (not right or o.index(2)>=g)
    x0=s
    assert 0<=s<=maxgap(o,g,left,right)
    assert tuple(gaps)==tuple(sorted(gaps,reverse=True))
    assert all(0<=x<=x0 for x in gaps)
    a,b,c,d=((2*o.index(i)+1,0,0) for i in range(4));Y=2*g
    L=[[a,b]] if a<b else [[a],[b]];C=[[] for _ in range(1+len(gaps))]
    assert all(gaps[i]==gaps[i+1] for i in first_swaps)
    for rank,j in enumerate(reversed([0]+[i+1 for i in swapped(len(gaps),first_swaps)]),1):
        x=(x0,*gaps)[j];C[j].append((2*x,2*rank,0))
    if right:
        R=[[(0,-100,0)]]
        if c>d:R.append([d])
    else:
        z=(Y,-10,0)
        if c>(Y,0,0):R=[[z,c,d]] if c<d else [[z,c],[d]]
        else:R=[[c,d]] if c<d else [[c],[d]]
    k=2*(len(C)+2)
    def fresh():
        nonlocal k;k+=2;return (Y,k,0)
    core=([L[-1]] if left else [])+C+([R[0]] if right else [])
    remaining=core[:];eligible=set();slots=[]
    def slot():
        active=[]
        for row in remaining:
            if id(row) not in eligible:break
            active.append(row)
        if active:slots.append(((Y,k+1,0),tuple(active)))
    if left:
        if a>b or b<d<(Y,0,0):L[-1].append(fresh())
        eligible.add(id(L[-1]));slot()
    for row in [C[0]]+[C[i+1] for i in swapped(len(gaps),open_swaps)]+([R[0]] if right else []):
        row.append(fresh());eligible.add(id(row));slot()
    m=len(core)
    for row in ([L[-1]] if left else [])+[C[0]]+[C[i+1] for i in swapped(len(gaps),close_swaps)]:
        row.append(fresh());eligible.remove(id(row));slot()
        row.append(fresh());remaining.remove(row);slot()
    if right:
        assert remaining==[R[0]]
        if c<d:R[0].extend((c,d))
        else:R[0].extend((fresh(),c))
    rows=L+C+R
    assert sum(len(rs) for _,rs in slots)==m*m-len(open_swaps)+len(close_swaps)
    assert max(len(rs) for _,rs in slots)==m and sum(len(rs)==m for _,rs in slots)==1
    assert all(row==sorted(row) for row in rows)
    assert all(x[-1]>y[0] for x,y in zip(rows,rows[1:]))
    return rows,slots,m

def word(rows):
    return standardize([x for row in rows for x in row])

def defect(template,gaps=()):
    rows,_,m=packed(*template,gaps)
    v=literal_features(word(rows))
    return (v[0]-m*(m-1),*v[1:])

@lru_cache(None)
def parameters(template):
    C=defect(template)
    A=tuple(sub(defect(template,(x,)),C) for x in range(template[-1]+1))
    return C,A

def analysis(W):
    """Return exact violations, critical templates, and saturated counts."""
    out=[];zero=[];ties=[]
    for t in templates():
        o,g,left,right,s=t
        if score(homogeneous(o,g),W)!=0:continue
        Cv,Av=parameters(t);c=score(Cv,W)
        alphas=[score(a,W) for a in Av]
        if c<0:out.append((t,"constant",c))
        for x,a in enumerate(alphas):
            if a<0:out.append((t,"slope",x,a))
        zs=[x for x,a in enumerate(alphas) if a==0]
        if zs and c<len(zs)-1:out.append((t,"multiplicity",c,zs))
        if zs and c==len(zs)-1:ties.append((t,c,zs))
        if c==0 and zs:
            zero.extend((t,x) for x in zs)
    if len(zero)>1:out.append(("distinct-zero-defect-packs",len(zero),zero[:2]))
    if len(zero)==1:
        for t,c,zs in ties:
            if c>0:out.append((t,"critical-pack-strict-multiplicity",c,zs))
    counts=[sum(c==k for _,c,_ in ties) for k in range(5)]
    # For rational positive t, sum N_k t^k/k! <= exp(t). The geometric
    # tail estimate below is a rational upper bound on exp(t).
    from fractions import Fraction
    from math import factorial
    for t in [Fraction(i,4) for i in range(1,41)]:
        u=sum((t**k/factorial(k) for k in range(41)),Fraction(0))
        u+=t**41/factorial(41)/(1-t/42)
        lhs=sum((counts[k]*t**k/factorial(k) for k in range(5)),Fraction(0))
        if lhs>u:
            out.append(("global-saturated-budget",str(t),counts,str(lhs),str(u)));break
    return out,zero,counts

def exclusions(W,both=True):
    return [(sign,*e) for sign,V in [(1,W)]+([(-1,reversed_negative(W))] if both else []) for e in analysis(V)[0]]

def trace(rows,W):
    """Independent literal rank trace; rejects any non-mandatory
    interior event whose two marker tags do not change."""
    a,b,c,d=rows[0][0],None,None,rows[-1][-1]
    w=[x for row in rows for x in row];a,b,c,d=w[0],w[1],w[-2],w[-1]
    marks=(a,b,c,d);o=tuple(sorted(range(4),key=marks.__getitem__))
    events=sorted((x,i,j) for i,row in enumerate(rows) for j,x in enumerate(row))
    n=len(events);at=[0]*len(rows);mex=[];Ws=[]
    tag=lambda x:(x>a,x>d)
    for x,i,j in events+[(None,None,None)]:
        if x is None:
            Ws.append(set());mex.append(0);break
        # The slot just before a marker uses the gap below that marker.
        g=sum(z<x for z in marks);u=sum(k==0 for k in at)
        h=score(homogeneous(o,g),W)-homogeneous(o,g)[0]
        S=set();active=0
        for row,k in zip(rows,at):
            if 2<=k<=len(row)-2 and len(row)>=4:
                # Any inserted point in the current marker gap.
                if (o.index(0)<g,o.index(3)<g)==tag(row[k-1]):
                    S.add(h+u+active)
            if 0<k<len(row):active+=1
        e=0
        while e in S:e+=1
        Ws.append(S);mex.append(e)
        if 2<=j<len(rows[i])-2:
            assert tag(rows[i][j-1])!=tag(x),("not loop-erased",rows,i,j)
        at[i]+=1
    return mex,Ws

def selftest():
    nt=na=ni=ns=0
    for t in templates():
        o,g,left,right,s=t
        Cv,Av=parameters(t)
        h=homogeneous(o,g)
        nt+=1
        # Exact vector identities, independent of any W.
        for length in (0,1,2,3):
            for xs in combinations_with_replacement(range(len(Av)),length):
                xs=tuple(reversed(xs))
                got=defect(t,xs)
                want=Cv
                for x in xs:want=add(want,Av[x])
                assert got==want,(t,xs,got,want)
                na+=1
        # Every ideal insertion into each eligible row has exactly the
        # independent homogeneous vector plus the active-order index.
        for xs in [(),(0,), (len(Av)-1,0)]:
            rows,slots,m=packed(*t,xs)
            v=literal_features(word(rows))
            for key,rs in slots:
                for j,row in enumerate(rs):
                    i=next(i for i,R in enumerate(rows) if R is row)
                    R=[r[:] for r in rows]
                    R[i]=sorted(R[i]+[key])
                    want=(h[0]+j,*h[1:])
                    got=sub(literal_features(word(R)),v)
                    assert got==want,(t,xs,key,i,j,got,want)
                    ni+=1
        for x in range(len(Av)):
            xs=(x,)*4
            base,_,m=packed(*t,xs)
            v=literal_features(word(base))
            for f,o2,c in [((0,),(),()),((),(0,),()),((),(),(0,)),((0,2),(1,),(0,2))]:
                rows,slots,m=packed(*t,xs,f,o2,c)
                got=sub(literal_features(word(rows)),v)
                assert got==(len(f)+2*len(c),*([0]*50)),(t,x,f,o2,c,got)
                for key,rs in slots:
                    for j,row in enumerate(rs):
                        i=next(i for i,R in enumerate(rows) if R is row)
                        R=[r[:] for r in rows];R[i]=sorted(R[i]+[key])
                        assert sub(literal_features(word(R)),literal_features(word(rows)))==(h[0]+j,*h[1:])
                ns+=1
    assert not exclusions([0]*50),exclusions([0]*50)
    bad,zero,_=analysis([0]*50)
    assert len(zero)==1
    t,x=zero[0]
    for r in range(4,17):
        for f,o2,c in [((),(),()),((0,),(),()),((),(0,),()),((),(),(0,)),((0,2),(1,),(0,2))]:
            rows,_,m=packed(*t,(x,)*r,f,o2,c);p=m-1
            es,Ws=trace(rows,[0]*50)
            k=len(f)+len(o2)+len(c)
            assert max(es)==m and sum(e>p for e in es)==1
            assert score(literal_features(word(rows)),[0]*50)+p-sum(min(p,e) for e in es)==k
    W=[-2,-3,-3,-1,-3,-3,3,1,3,3,3,2,1,-1,0,1,0,-1,3,-2,0,2,0,-3,-3,-3,-3,-3,-2,-1,-2,-3,-3,-3,-2,-2,1,3,2,3,3,3,2,3,2,3,3,2,1,-1]
    assert any(e[2]=="slope" if len(e)>2 else False for e in exclusions(W))
    print("PASS matching variants",ns,"independent literal pure MAK traces",13*5)
    # Strictly distinguish the affine gate from merely nonnegative
    # homogeneous slopes. The known A148 separator is a baseline.
    print("PASS templates",nt,"exact affine vectors",na,"literal one-loop increments",ni)
    print("PASS pure MAK both tails")

def catalogue():
    import sys
    PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
    n=0;cover=[0,0];uncovered=[]
    for line in sys.stdin:
        if not line.strip():continue
        lab,code=line.strip().split("|");W=[0]*50
        assert len(code)==34
        for i,k in zip(PIV,code):W[i]=int(k,36)-12
        z=[]
        for j,V in enumerate((W,reversed_negative(W))):
            bad,zero,counts=analysis(V)
            assert not bad,(lab,j,bad)
            cover[j]+=bool(zero);z.append(bool(zero))
        if not all(z):uncovered.append((lab,z))
        n+=1
    assert n==186,n
    print("PASS catalogue both tails",n,"critical coverage",cover)
    print("uncovered labels",uncovered)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--vector",nargs=50,type=int)
    ap.add_argument("--selftest",action="store_true")
    ap.add_argument("--catalogue",action="store_true")
    x=ap.parse_args()
    if x.catalogue:catalogue()
    elif x.vector is None or x.selftest:selftest()
    if x.vector is not None:print(exclusions(x.vector))
