#!/usr/bin/env python3
"""Exact local certificate for the pentagon-factor theorem (Python 3, stdlib).
No graph-order bound is used.  See the accompanying analytic manuscript.
"""
from itertools import product
from collections import Counter

V=range(5)
def dist(i,j): return min((i-j)%5,(j-i)%5)

# 2 denotes an inactive portal; only weights 0 and 1 are active.
def profile(w):
    if 0 not in w: return None
    f,p=[],[]
    for j in V:
        a=[(w[i]+dist(i,j),i) for i in V if w[i]!=2]
        v=min(x for x,i in a)
        wins=[i for x,i in a if x==v]
        if len(wins)!=1: return None
        f.append(v); p.append(wins[0])
    if any(w[i]!=2 and p[i]!=i for i in V): return None
    return tuple(f),tuple(p)

allstates={}
for typ in 'GBCDA':
    for i in range(1 if typ=='A' else 5):
        w=[2]*5
        if typ=='G': w[i]=0
        if typ=='B': w[i]=w[(i+1)%5]=w[(i+2)%5]=0
        if typ=='C': w[i]=w[(i+1)%5]=0; w[(i+3)%5]=1
        if typ=='D': w[i]=0; w[(i+2)%5]=w[(i+3)%5]=1
        if typ=='A': w=[0]*5
        fp=profile(w); assert fp is not None
        allstates[typ,i]=tuple(w),*fp
assert {tuple(w) for w in product(range(3),repeat=5) if profile(w) is not None} == {v[0] for v in allstates.values()}

# Adjacent heights differ by -1,0,1. A move records precisely the
# targets for which it can be the first edge of the unique geodesic.
def moves(states):
    M={}
    for a,b,d in product(states,states,range(-1,2)):
        _,f,p=states[a]; _,g,q=states[b]
        diff=[d+g[t]-f[t] for t in V]
        if all(abs(x)<=1 and (not x or p[t]==q[t]) for t,x in enumerate(diff)):
            M[a,b,d]=sum(1<<t for t,x in enumerate(diff) if x==-1)
    return M

def triples(M,a):
    z=[(b,d,m) for (aa,b,d),m in M.items() if aa==a]
    for x,y,w in product(z,repeat=3):
        i,j,k=x[2],y[2],w[2]
        if i|j|k==31 and not (i&j or i&k or j&k): yield x,y,w

M0=moves(allstates)
for i in V:
    assert all((('B',i),-1,31) in t for t in triples(M0,('B',i)))
# At height one all vertices external to a pentagon are G (hypothesis),
# so choosing a B vertex of minimum height excludes every B state.
S={a:v for a,v in allstates.items() if a[0]!='B'}
M=moves(S)
F={v[1]:a for a,v in S.items()}; assert len(F)==len(S)
assert all(m!=31 or (a==b and d==-1) for (a,b,d),m in M.items())

def md(a,b): return M.get((a[0],b[0],b[1]-a[1]))
def ext(a,b,c):
    x,y=md(b,a),md(b,c)
    if x is None or y is None or x&y: return []
    z=31^(x|y)
    return [(s,b[1]+d) for (t,s,d),m in M.items() if t==b[0] and m==z]

# Rotate both pentagons so a globally closest pair is at (0,0).
# Each relative row height then belongs to 0,1,2.
def enumerate_rows(rows):
    if len(rows)==5:
        if not all(ext(rows[(i-1)%5],rows[i],rows[(i+1)%5]) for i in V): return
        mat=tuple(tuple(h+x for x in S[s][1]) for s,h in rows)
        cols=[]
        for col in zip(*mat):
            m=min(col); f=tuple(x-m for x in col); s=F.get(f)
            if s is None: return
            cols.append((s,m))
        if all(ext(cols[(i-1)%5],cols[i],cols[(i+1)%5]) for i in V):
            yield rows,cols,mat
        return
    for s,h in product(S,range(3)):
        b=s,h
        if md(rows[-1],b) is not None and (len(rows)<2 or ext(rows[-2],rows[-1],b)):
            yield from enumerate_rows(rows+[b])

C=[v for s in S if S[s][1][0]==0 for v in enumerate_rows([(s,0)])]
assert len(C)==28
counts=Counter()
for rows,cols,mat in C:
    if len(set(s for s,h in rows))==1:
        assert len(set(s for s,h in cols))==1
        counts['additive']+=1
    elif rows==[(('G',0),0),(('G',0),1),(('D',0),2),(('D',0),2),(('G',0),1)]:
        assert ext(rows[1],rows[2],rows[3])==[(('C',2),2)]
        assert ext(rows[2],rows[3],rows[4])==[(('C',2),2)]
        counts['mixed']+=1
    else:
        assert all(s[0]=='D' and h==0 for s,h in rows)
        p=[s[1] for s,h in rows]; assert len(set(p))==5
        assert all(dist(p[i],p[(i+1)%5])==2 for i in V)
        assert all(ext(rows[(i-1)%5],rows[i],rows[(i+1)%5])==[(('G',p[i]),-1)] for i in V)
        counts['permutation']+=1
assert counts==Counter(additive=25,mixed=1,permutation=2),counts

GD={a:v for a,v in S.items() if a[0] in 'GD'}
N=moves(GD)
for i in V:
    assert all((('D',i),-1,31) in t or set(t)=={
        (('G',i),-1, sum(1<<j for j in V if dist(i,j)<=1)),
        (('D',(i+2)%5),0,1<<((i+2)%5)),
        (('D',(i+3)%5),0,1<<((i+3)%5))} for t in triples(N,('D',i)))
assert all(a[1]==b[1] or (a[0]==b[0]=='D' and d==0 and dist(a[1],b[1])==2) for a,b,d in N)
print('PASS: 21 profiles; B excluded by descent; 16 remaining profiles;',len(M),'moves;',dict(counts),'; D births and sector transitions checked.')
