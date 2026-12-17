#!/usr/bin/env python3
"""One-star deletion with a swapped first two surviving labels.
Exact finite controls for arbitrary T={1,a,b}, 4<=a<b, plus the
aligned deterministic family T={2,3,b}. The proof is in the companion note.
"""
from itertools import combinations, product
from collections import defaultdict
from arbitrary_partial_agent138 import minslack

def pref(m,N):return [(m&((1<<q)-1)).bit_count() for q in range(N+1)]
def types(k,a,b):
    L=(a-4,b-a-1,3*k+4-b)
    for c in range(4):
        rem=k-c.bit_count()
        for x in range(min(L[0],max(0,rem))+1):
            for y in range(min(L[1],max(0,rem))+1):
                z=rem-x-y
                if 0<=z<=L[2]:yield(c,x,y,z)

def patterns(k,a,b):
    ts=list(types(k,a,b));O=[t for t in ts if t[0]==0];S=[t for t in ts if t[0]];A=[t for t in S if t[0]==1];B=[t for t in S if t[0]==2]
    for e in O:
        yield((e,3),)
        for s in S:yield((e,2),(s,1))
        for s in B:yield((e,1),(s,2))
        for x in A:
            for y in B:yield((e,1),(x,1),(y,1))

def cap(k,a,b,row):
    L=(a-4,b-a-1,3*k+4-b)
    if sum(m*bool(t[0]&1) for t,m in row)>1:return None
    s=2-sum(m*t[0].bit_count() for t,m in row)
    if s<0:return None
    for j,length in enumerate(L):
        if j==1:v=minslack(s,length,tuple((m,t[j+1]) for t,m in row)) if s+length>=sum(m*t[j+1] for t,m in row) else None
        s+=length-sum(m*t[j+1] for t,m in row)
        if s<0:return None
    return min(3,2+v)

def verify(k,a,b,D,P):
    assert D>0 and set(P)==set(types(k,a,b))
    for t,(early,active) in P.items():
        assert 0<=early<=active<=D
        if t[0]&1:assert (early,active)==(D,D)
        elif t[0]==2:assert active==D
    count=0
    for row in patterns(k,a,b):
        if cap(k,a,b,row)!=2:continue
        count+=1;e=row[0][0]
        if len(row)==1:assert P[e][0]==0
        elif len(row)==2:assert P[e][0]+P[row[1][0]][0]<=D
        else:assert P[e][0]+P[row[2][0]][0]<=D
    return count

def literal(k):
    N=3*k+1;n=N+3
    sets=[sum(1<<j for j in c) for c in combinations(range(N),k)];pf={m:pref(m,N) for m in sets}
    O=[m for m in sets if not m&3];S=[m for m in sets if m&3];A=[m for m in S if m&3==1];B=[m for m in S if m&3==2]
    rows=[]
    for e in O:
        rows.append(((e,3),));rows.extend(((e,2),(s,1)) for s in S);rows.extend(((e,1),(s,2)) for s in B);rows.extend(((e,1),(x,1),(y,1)) for x in A for y in B)
    valid=[]
    for row in rows:
        sl=[q-sum(m*pf[x][q] for x,m in row) for q in range(N+1)]
        if min(sl)>=0:valid.append((row,sl))
    lifts=typeschecked=other=0
    for a,b in combinations(range(4,n+1),2):
        labels=[3,2]+[i for i in range(4,n+1) if i not in(a,b)]
        lift={m:sum(1<<(labels[j]-1) for j in range(N) if m>>j&1) for m in sets}
        q0,q1=a-2,b-3
        ty={m:(m&3,pf[m][q0]-pf[m][2],pf[m][q1]-pf[m][q0],pf[m][N]-pf[m][q1]) for m in sets}
        expect={}
        for row,sl in valid:
            rr=tuple((ty[x],m) for x,m in row);v=min(sl[q0:q1+1]);expect[rr]=min(expect.get(rr,99),v)
            C=min(3,2+v)
            slots=[(1,) if x&1 else (a,b) for x,m in row]
            for j in product(*slots):
                R=[(lift[x]|(1<<(t-1)),m) for (x,m),t in zip(row,j)]
                good=all(sum(m*(x&((1<<u)-1)).bit_count() for x,m in R)<=u for u in range(n+1))
                assert good==(sum(m for (_,m),t in zip(row,j) if t!=b)<=C),(k,a,b,row,j,C)
                assert all(bool(x&3)==bool(y&3) for (x,_),(y,_) in zip(row,R));lifts+=1
        for row in patterns(k,a,b):
            got=cap(k,a,b,row);want=None if row not in expect else min(3,2+expect[row]);assert got==want,(k,a,b,row,got,want);typeschecked+=1
        P={t:(1,1) if t[0] else (0,1) for t in types(k,a,b)}
        verify(k,a,b,1,P)
    for b in range(5,n+1):
        labels=[1,4]+[i for i in range(5,n+1) if i!=b]
        lift={m:sum(1<<(labels[j]-1) for j in range(N) if m>>j&1) for m in sets}
        for row,sl in valid:
            R=[(lift[x]|(1<<((3 if x&1 else 2 if x&2 else b)-1)),m) for x,m in row]
            assert all(sum(m*(x&((1<<u)-1)).bit_count() for x,m in R)<=u for u in range(n+1))
            assert all(bool(x&3)==bool(y&3) for (x,_),(y,_) in zip(row,R));other+=1
    return typeschecked,lifts,other

if __name__=='__main__':
    for k in (1,2):print('ONE STAR EXACT',k,*literal(k),flush=True)
