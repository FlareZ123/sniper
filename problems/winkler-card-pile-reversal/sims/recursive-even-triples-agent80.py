#!/usr/bin/env python3
"""Deterministic marked even doubling, with explicit four-word proof.
Usage: python recursive-even-triples-agent80.py [levels]
All boundary indices are one-based; marks use zero-based step indices.
The seed words are Strehler's Section 5 endpoints, reflected if needed.
"""
import sys

SEEDS={
9:'9-1 9-1 8-2 9-2 5-9 4-9 5-3 7-3 6-4 8-5 8-6',
12:'1-12 1-12 10-1 11-1 9-2 8-3 7-4 11-2 8-11 7-11 8-3 9-4 10-8 5-8 7-5 10-7',
15:'1-15 1-15 2-14 1-14 11-1 12-1 10-2 6-13 7-12 6-3 7-3 7-4 8-11 7-13 7-12 6-11 10-8 5-9 6-2 7-3 6-8 4-10',
21:'21-1 21-1 20-2 21-2 19-3 21-3 18-4 20-4 17-5 21-5 11-21 12-20 11-12 10-21 15-14 9-14 8-12 10-11 9-10 7-11 16-10 15-20 17-11 16-12 16-19 18-14 16-19 15-18 8-6 9-7 10-8 11-6 12-9 11-17 13-10 7-10 12-10 14-11 16-12 13-16',
}
MARKS={
9:[(20,4,9,15),(24,8,12,16),(31,2,6,13),(43,3,11,14),(49,5,7,10)],
12:[(23,2,4,7),(50,6,10,19),(55,8,12,22),(60,3,15,21),(74,5,11,20),(88,9,14,16),(91,13,17,18)],
15:[(38,4,9,27),(46,12,19,28),(63,2,22,26),(86,15,17,25),(90,6,21,23),(95,10,14,24),(129,11,13,18),(131,3,7,16),(137,5,8,20)],
21:[(56,4,9,39),(73,6,11,40),(85,14,23,37),(101,16,25,38),(112,22,33,35),(126,26,28,36),(161,8,27,34),(175,2,12,18),(203,3,21,29),(219,5,24,30),(232,17,19,32),(249,7,10,20),(250,13,15,31)],
}
# Four explicit local words, and which of ABC or BCD to mark at each step.
MACROS={0:((2,1,3,2),{}),1:((1,2,3,2,1),{1:0,4:0}),2:((3,2,1,2,3),{1:1,4:1}),3:((2,1,2),{2:1})}

def rank_step(p,j):
    assert 1<=j<len(p)//2
    i=2*j-2;a,b,c,d=p[i:i+4]
    assert a>c and b>c and b>d,(j,a,b,c,d)
    p[i:i+4]=c,a,d,b

def label_step(p,j):
    i=2*j-2;a,b,c,d=p[i:i+4]
    assert a>=c and b>=d and b>c
    assert not (a==b==j or c==d==j+1)
    assert a!=c or a==j;assert b!=d or b==j+1
    p[i:i+4]=c,a,d,b

def verify(k,w,marks):
    assert k>=3 and k%3==0
    assert len(w)==k*(2*k-1)//3 and w[:k-1]==list(range(1,k))
    assert sorted(r for t in marks.values() for r in t)==list(range(2,2*k-1))
    p=list(range(2*k,0,-1))
    for i,j in enumerate(w):
        a,b,c,d=p[2*j-2:2*j+2]
        if i in marks:
            assert i>=k-1 and max(a,b,c,d)<2*k-1
            assert marks[i] in (frozenset((a,b,c)),frozenset((b,c,d)))
        rank_step(p,j)
    assert p==list(range(1,2*k+1)) and all(0<=i<len(w) for i in marks)

def seed(k):
    w=[]
    for s in SEEDS[k].split():
        a,b=map(int,s.split('-'));w.extend(range(a,b) if a<b else range(a-1,b-1,-1))
    if w[0]==k-1:w=[k-j for j in w]
    m={i-1:frozenset((a,b,c)) for i,a,b,c in MARKS[k]}
    verify(k,w,m);return w,m

def block(r,s,bits,k,j):
    a=(r+1)//2;b=(s+1)//2
    if a==b:
        assert a==j and bits[r]==bits[s]==0
        return (2*a-1,2*a-1,2*a,2*a)
    assert a<b
    if s==2*k-1:
        assert r==1 and j==k
        return (1,2,2*k,2*k)
    if s==2*k:
        x=bits[r];return (2*a-1+x,2*k-1,2*a-x,2*k-1)
    x,y=bits[r],bits[s]
    return (2*a-1+x,2*b-1+y,2*a-x,2*b-y)

def lift(k,w,marks):
    verify(k,w,marks)
    p=list(range(2*k,0,-1));fine=list(range(4*k,0,-1));labels=[(r+1)//2 for r in fine]
    out=[];nextmarks={}
    for _ in range(2):
        for j in range(1,2*k):
            rank_step(fine,j);label_step(labels,j);out.append(j)
    for j in range(1,k):rank_step(p,j)
    bits={r:int(2<=r<=2*k-2) for r in range(1,2*k+1)}
    for j in range(1,k+1):assert tuple(labels[4*j-4:4*j])==block(*p[2*j-2:2*j],bits,k,j)
    for i,j in enumerate(w[k-1:],k-1):
        a,b,c,d=p[2*j-2:2*j+2]
        kind=0
        if i in marks:
            t=marks[i];kind=1 if t==frozenset((a,b,c)) else 2
            for r in t:assert bits[r];bits[r]=0
        if b==2*k and d==2*k-1:assert kind==0;kind=3
        assert (a+1)//2!=(c+1)//2 or bits[a]==bits[c]==0
        assert (b+1)//2!=(d+1)//2 or bits[b]==bits[d]==0
        rank_step(p,j)
        target=block(c,a,bits,k,j)+block(d,b,bits,k,j+1)
        macro,marked=MACROS[kind]
        for s,q in enumerate(macro):
            boundary=2*j-2+q
            if s in marked:
                x=fine[2*boundary-2:2*boundary+2];t=frozenset(x[marked[s]:marked[s]+3]);nextmarks[len(out)]=t
            rank_step(fine,boundary);label_step(labels,boundary);out.append(boundary)
        assert tuple(labels[4*j-4:4*j+4])==target
    assert not any(bits.values())
    assert fine==list(range(1,4*k+1))
    assert labels==[(r+1)//2 for r in fine]
    verify(2*k,out,nextmarks)
    return out,nextmarks

if __name__=='__main__':
    levels=int(sys.argv[1]) if len(sys.argv)>1 else 3
    for k0 in SEEDS:
        k=k0;w,m=seed(k)
        print('SEED',k,len(w),len(m),flush=True)
        for _ in range(levels):
            w,m=lift(k,w,m);k*=2
            print('PASS',k,len(w),len(m),flush=True)
