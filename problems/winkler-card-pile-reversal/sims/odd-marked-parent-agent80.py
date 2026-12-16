#!/usr/bin/env python3
"""Closed outer mark formulas and small parent certificates for odd lift."""
from pathlib import Path
import runpy
F=runpy.run_path(str(Path(__file__).with_name('full-prefix-agent80.py')))
MARKS={
32:[(246,(20,35,18)),(568,(36,38,16)),(620,(45,23,37)),(621,(43,21,25)),(369,(26,28,22)),(590,(34,17,24)),(647,(33,40,27)),(660,(32,42,31)),(671,(41,44,39)),(564,(46,19,29))],
38:[(81,(55,50,53)),(949,(49,52,47)),(298,(24,39,22)),(753,(34,38,20)),(883,(26,46,21)),(865,(28,42,19)),(367,(32,51,30)),(821,(54,35,45)),(896,(33,43,25)),(895,(37,41,27)),(902,(44,48,31)),(876,(40,23,29))],
44:[(988,(56,22,24)),(427,(32,51,30)),(962,(38,64,26)),(961,(52,62,28)),(1268,(36,29,34)),(927,(47,55,43)),(933,(45,61,41)),(955,(63,37,39)),(1200,(44,48,31)),(1231,(40,46,23)),(1090,(59,33,57)),(1166,(54,35,50)),(1172,(49,58,27)),(1173,(53,60,25))]
}
def formulas(k):
    assert k>=8 and k%3==2
    h=k//2;n=2*k-1
    rows=[('P',t,n-2*t+2,(4*k-1-2*t,2*t-2,4*t-5)) for t in range(2,h+1)]
    rows.append(('S',2*k-2,k-1,(4*k-6,4*k-4,2*k-3)))
    if k%2==0:
        rows.append(('P',h+1,h+1,(3*k-3,2*k-4,3*k-5)))
        rows.extend(('S',2*k-2-l,k-3+l,(4*k-4-2*l,2*k+1-4*l,2*k-5+2*l)) for l in range(2,h))
        W=set(range(h,k-2))|set(range(k-1,3*h-1))
    else:
        rows.extend([('P',h+1,k-1,(3*k-2,k+1,2*k-1)),('P',h+2,k-1,(2*k+1,3*k-4,k-1)),('S',2*k-4,k+2,(2*k+3,4*k-8,2*k-13)),('S',2*k-5,k+3,(2*k+5,4*k-10,2*k-17)),('S',2*k-6,k-2,(2*k-5,4*k-12,2*k-9))])
        rows.extend(('S',v,3*k-4-v,(2*v,4*v-6*k+7,6*k-7-2*v)) for v in range((3*k-1)//2,2*k-6))
        W=set(range((k+3)//2,(3*k-3)//2+1))
    assert len(rows)==k-1 and len(W)==k-2
    used=[r for *_,tri in rows for r in tri]
    assert len(set(used))==len(used)
    assert set(used)|{2*r for r in W}==set(range(2,4*k-3)) and not(set(used)&{2*r for r in W})
    return rows,W
def check_outer(k):
    rows,W=formulas(k);n=2*k-1;p=list(range(4*k-2,0,-1));need=set(rows)
    def mv(side,t,j):
        a,b,c,d=p[2*j-2:2*j+2];F['step'](p,j)
        if max(a,b,c,d)<4*k-3:
            need.discard((side,t,j,(a,b,c)));need.discard((side,t,j,(b,c,d)))
    for t in range(1,k):
        for j in range(t,n+1-t):mv('P',t,j)
    p[:2*k]=[2*r if r<2*k-1 else 2*k-1 if r==2*k-1 else 4*k-2 for r in range(1,2*k+1)]
    for v in range(n,1,-1):
        for j in range((v+1)//2,v):mv('S',v,j)
    assert not need and p==list(range(1,4*k-1))
def marked_odd(k,w,parent_marks):
    rows,W=formulas(k);n=2*k-1;p=list(range(2*k,0,-1));seen=set();m=dict(parent_marks)
    assert len(m)==len(parent_marks)
    for i,j in enumerate(w,1):
        a,b,c,d=p[2*j-2:2*j+2]
        if i in m:
            t=tuple(m[i]);assert i>=k and max(a,b,c,d)<2*k and t in ((a,b,c),(b,c,d))
            assert set(t)<=W-seen;seen.update(t)
        F['step'](p,j)
    assert seen==W and p==list(range(1,2*k+1))
    P=k*(k-1);mid=P+len(w)-(k-1);marks=[]
    for side,t,j,tri in rows:
        i=(t-1)*(2*k-t)+j-t+1 if side=='P' else mid+sum(v//2 for v in range(t+1,n+1))+j-(t+1)//2+1
        marks.append((i,tri))
    marks.extend((P+i-(k-1),tuple(2*r for r in t)) for i,t in parent_marks)
    q=F['odd_lift'](k,w);F['checkmarks'](n,q,marks)
    return q,marks
if __name__=='__main__':
    for k in range(8,201,3):check_outer(k)
    for k,marks in MARKS.items():
        w=F['make'](k//2);q,ms=marked_odd(k,w,marks)
        print('PASS',k,'->',2*k-1,len(q),'marks',len(ms))
