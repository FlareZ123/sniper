#!/usr/bin/env python3
"""Exact leading binary cubics; no universal discriminant assertion."""
from common_exposure68 import *

def cubic(u,v,h,ds,i,j):
    D={}
    for a,b,d in ds:
        sg=-1 if d[i]>0 else 1
        D[a*sg,b*sg]=tuple(max(0,sg*x) for x in d)
    terms=[(1,(p,)) for p in D]
    for p,q in itertools.combinations(D,2):
        if abs(det(p,q))!=1:continue
        terms.append((-1,(p,q)))
        s=tuple(x+y for x,y in zip(p,q))
        if s in D:terms.append((1,(p,q,s)))
    C=[0,0,0,0]
    for sg,J in terms:
        m=sum(max(D[p][k] for p in J) for k in range(4))
        if m>h+1:continue
        p=max(J,key=lambda p:D[p][j]);a,b=p if D[p][j]>0 else (0,0)
        for k,x in enumerate((a**3,3*a*a*b,3*a*b*b,b**3)):C[k]-=sg*x
    return tuple(C)

def cubic_type(C):
    a,b,c,d=C
    if C==(0,0,0,0):return 'zero'
    disc=b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d
    if disc:return 'squarefree'
    if b*b==3*a*c and c*c==3*b*d and b*c==9*a*d:return 'triple'
    return 'double'

def run(h,trials):
    rng=random.Random(222);stats=Counter();examples={};ctype=Counter()
    for _ in range(trials):
        u=tuple(rng.randint(-h,h) for _ in range(3));u+=(-sum(u),)
        v=tuple(rng.randint(-h,h) for _ in range(3));v+=(-sum(v),)
        if max(weight(u),weight(v))>h:continue
        normal=cross(u[:3],v[:3])
        if math.gcd(*normal)!=1 or len(set(normal+(0,)))!=4:continue
        ds=directions(u,v,h)
        if not generic(ds):continue
        E=exposed(u,v,h,ds); results=[]
        for (i,j),S in E.items():
            if len(S)<2:continue
            C=cubic(u,v,h,ds,i,j); typ=cubic_type(C);ctype[typ]+=1
            results.append((i,j,typ,C))
        assert results
        types=tuple(sorted(set(r[2] for r in results)))
        stats[types]+=1;examples.setdefault(types,(u,v,normal,ds,results))
    print(h,stats,ctype)
    if ('double',) in examples:print('ALL DOUBLE EXAMPLE:',examples[('double',)])
if __name__=='__main__':
    for h in (20,40,80):run(h,100000)
