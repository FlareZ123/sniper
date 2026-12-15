#!/usr/bin/env python3
"""Exact shadow rich-pencil and compressed-depth regressions (Agent 31)."""
from fractions import Fraction as F
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
from halfspace_depth31 import add, sub, scale, dot, direction, arcs, pencil_circle, norm2

PROJECTIONS=[((F(1),F(0),F(0)),(F(0),F(1),F(0))),
             ((F(1),F(0),F(0)),(F(0),F(0),F(1))),
             ((F(0),F(1),F(0)),(F(0),F(0),F(1))),
             ((F(1),F(1),F(0)),(F(0),F(1),F(1)))]
NORMALS=[(F(1),F(0)),(F(0),F(1)),(F(1),F(1)),(F(1),F(-1))]
def pi(p,M): return tuple(dot(r,p) for r in M)
def chart(p,v):
    d=1+dot(v,p)
    assert d
    return scale(p,1/d)
def chart_dir(p,d,v):
    return sub(scale(d,1+dot(v,p)),scale(p,dot(v,d)))
def line_key(p,d):
    assert any(d)
    a,b=d[1],-d[0]
    c=-a*p[0]-b*p[1]
    t=a if a else b
    return a/t,b/t,c/t
def on_line(l,p): return l[0]*p[0]+l[1]*p[1]+l[2]==0

def test_tail(C,marks,params,v,M):
    shadow={c:pi(params[c],M) for c in C}
    weights=Counter(shadow.values())
    Y=set(weights)
    S=sum(min(a,b) for a in weights.values() for b in weights.values())
    assert len(C)<=S<=len(C)*len(Y)
    levels=[{z for z,w in weights.items() if w>=t} for t in range(1,max(weights.values())+1)]
    assert S==sum(len(Z)**2 for Z in levels)
    pencils=defaultdict(list)
    collapsed=0
    per=Counter()
    for c in C:
        lost=0
        for pq in marks[c]:
            d=pi(chart_dir(c,direction(pq),v),M)
            if not any(d):
                lost+=1
                continue
            l=line_key(shadow[c],d)
            pencils[pq].append((c,l))
            per[c,l]+=1
        assert lost<=1
        collapsed+=lost
    assert collapsed<=len(C)
    assert all(n<=2 for n in per.values())
    by=defaultdict(list)
    for pq,cl in pencils.items():
        assert len(set(l for c,l in cl))==1
        assert len(set(shadow[c] for c,l in cl))==len(cl)
        l=cl[0][1]
        assert all(on_line(l,shadow[c]) for c,_ in cl)
        by[l].append([c for c,_ in cl])
    tests=0
    for k in range(2,8):
        h=k//2
        R=0
        T=0
        Tlayer=0
        for l,lists in by.items():
            rich=[L for L in lists if len(L)>=k]
            if not rich: continue
            Z=sorted((z for z in Y if on_line(l,z)),key=lambda z:(-weights[z],z))
            assert len(Z)>=k
            top=set(Z[:h])
            tail=set(Z[h:])
            W=sum(weights[z] for z in tail)
            Rl=sum(len(L) for L in rich)
            bottom=Counter(c for L in rich for c in L if shadow[c] not in top)
            assert all(len(L)<=2*sum(shadow[c] in tail for c in L) for L in rich)
            assert all(w<=2 for w in bottom.values())
            assert sum(bottom.values())<=2*W
            assert Rl<=4*W
            Llayer=sum(max(0,sum(on_line(l,z) for z in ZZ)-h) for ZZ in levels)
            assert Llayer==W
            R+=Rl
            T+=W
            Tlayer+=Llayer
        assert R<=4*T and T==Tlayer
        tests+=1
    return len(Y),S,collapsed,tests

def choose_side(c,C,marks,params,v):
    best=None
    for M in PROJECTIONS:
        y=pi(params[c],M)
        Y={pi(params[d],M) for d in C}
        cand=list(NORMALS)
        for pq in marks[c]:
            d=pi(chart_dir(c,direction(pq),v),M)
            if any(d): cand.append((-d[1],d[0]))
        for n in cand:
            for sg in (-1,1):
                N=scale(n,sg)
                W={z for z in Y if dot(N,sub(z,y))>0}
                if best is None or len(W)<best[0]:
                    best=len(W),M,N,W
    return best

def rank_charge(C,marks,params,v):
    if not C: return 0,0,0,{}
    side={}
    E=0
    removed=0
    pencil=defaultdict(list)
    H=0
    for c in C:
        h,M,N,W=choose_side(c,C,marks,params,v)
        H+=h
        side[c]=M,N,W
        lost=0
        for pq in marks[c]:
            d=pi(chart_dir(c,direction(pq),v),M)
            if not dot(N,d):
                lost+=1
            else:
                pencil[pq].append(c)
                E+=1
        assert lost<=2
        removed+=lost
    assert removed<=2*len(C)
    charges=defaultdict(Counter)
    weights=Counter()
    M2=0
    counts={}
    for pq,L in pencil.items():
        c0=L[0]
        d=chart_dir(c0,direction(pq),v)
        L=sorted(L,key=lambda c:dot(params[c],d))
        assert len(set(dot(params[c],d) for c in L))==len(L)
        M2+=len(L)**2
        counts[pq]=len(L)
        for j,c in enumerate(L):
            M,N,W=side[c]
            y=pi(params[c],M)
            U={pi(params[a],M) for a in L if dot(N,sub(pi(params[a],M),y))>0}
            w=min(j,len(L)-j-1)
            assert len(U)>=w and U<=W
            charges[c].update(U)
            weights[c]+=w
        assert sum(min(j,len(L)-j-1) for j in range(len(L)))==(len(L)-1)**2//4
    for c in C:
        assert all(a<=2 for a in charges[c].values())
        assert weights[c]<=sum(charges[c].values())<=2*len(side[c][2])
    assert M2<=2*E+8*H
    return H,E,M2,counts

def check(P,C,v):
    C=sorted(set(C))
    marks={c:arcs(c,P) for c in C}
    params={c:chart(c,v) for c in C}
    assert len(set(params.values()))==len(C)
    stats=[test_tail(C,marks,params,v,M) for M in PROJECTIONS]
    H,E,M2,counts=rank_charge(C,marks,params,v)
    classes=[C[i::3] for i in range(3)]
    results=[rank_charge(L,marks,params,v) for L in classes]
    D=sum(r[0] for r in results)
    Ftot=sum(r[1] for r in results)
    S2=sum(r[2] for r in results)
    merged=Counter()
    support=Counter()
    for _,_,_,cs in results:
        merged.update(cs)
        support.update(cs.keys())
    T=max(support.values(),default=1)
    assert S2<=2*Ftot+8*D
    assert sum(s*s for s in merged.values())<=T*S2<=T*(2*Ftot+8*D)
    return len(C),sum(len(m) for m in marks.values()),stats,H,E,M2,D,T

def main():
    rng=Random(311215)
    grid=[(F(x),F(y)) for x in range(-2,3) for y in range(-2,3)]
    C=[]
    for a in grid[::3]:
        R={norm2(sub(p,a)) for p in grid if p!=a}
        C.extend(a+(norm2(a)-r,) for r in sorted(R))
    p,q=(F(-1),F(0)),(F(1),F(0))
    C.extend(pencil_circle(p,q,F(t,2)) for t in range(-5,6))
    arrangements=[(grid,C)]
    for _ in range(12):
        P=rng.sample(grid,10)
        C=[]
        for _ in range(22):
            p,q=rng.sample(P,2)
            C.append(pencil_circle(p,q,F(rng.randint(-4,4),2)))
        for a in rng.sample(grid,4):
            for r in {norm2(sub(p,a)) for p in P if p!=a}:
                C.append(a+(norm2(a)-r,))
        arrangements.append((P,C))
    totals=0
    for i,(P,C) in enumerate(arrangements):
        # Nontrivial projective chart; all finite by choosing a small denominator perturbation.
        v=(F(0),F(0),F(0)) if i%2==0 else (F(1,1009),F(-1,1031),F(1,1061))
        assert all(1+dot(v,c)!=0 for c in C)
        result=check(P,C,v)
        print("shadow arrangement",i,result,flush=True)
        totals+=result[1]
    print("PASS exact weighted rich-shadow and compressed rank charge; total marks",totals)

if __name__=="__main__": main()
