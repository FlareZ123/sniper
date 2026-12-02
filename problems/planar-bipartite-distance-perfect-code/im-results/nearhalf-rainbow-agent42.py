#!/usr/bin/env python3
"""Exact h=2 local automaton and joint cap closure. Python 3, stdlib only."""
from itertools import product, permutations, combinations
from collections import defaultdict, deque
Q = [(0,0,0)] + [tuple(r if j==i else -r for j in range(3))
                  for r in (1,2) for i in range(3)]
def m(x): return 2-x if x>=0 else -3-x
def mate(x): return tuple(map(m,x))
rows = set(tuple(zip(*a)) for a in product(Q, repeat=3))
R=set(); T=set(); Y=set()
for row in rows:
    k=sorted(len(set(p)) for p in row)
    if k==[2,3,3]: R.add(row)
    if k==[3,3,3]: T.add(row)
    if k==[2,2,2] and len(set(zip(*row)))==3: Y.add(row)
assert (len(rows),len(R),len(T),len(Y))==(343,144,54,12)
trans=defaultdict(set)
for row in R:
    z=next(p for p in row if len(set(p))==2)
    a,b=[p for p in row if len(set(p))==3]
    trans[a].add((mate(b),z)); trans[b].add((mate(a),z))
assert len(trans)==36 and sum(map(len,trans.values()))==48
a=(0,-1,-2); b=(0,1,-2); c=(0,-1,2); d=(0,1,2)
expected={
 a: {(2,-2,-1):{((-1,0,-2),(-2,-2,1)),((-1,0,1),(-2,-2,-1))},
     (-1,0,1):{((1,2,-2),(-1,0,-1))}, (1,2,-2):{((-2,-1,0),(-1,-2,-2))}},
 b: {(2,1,-1):{((-1,-2,1),(-2,-1,-1))},
     (-1,-2,1):{((1,-1,-2),(-1,2,-1)),((1,0,-2),(-1,-2,-1))},
     (1,-1,-2):{((-2,1,-1),(-1,-1,2)),((-2,1,0),(-1,-1,-2))},
     (-2,1,-1):{((-1,-2,1),(2,-1,-1)),((0,-2,1),(-2,-1,-1))}},
 c: {(2,-2,0):{((-1,0,2),(-2,-2,0))}}, d:{} }
TP={p for t in T for p in t}
for x,ex in expected.items():
    seen=set(); todo=[mate(x)]; actual={}
    while todo:
        u=todo.pop()
        if u in seen: continue
        seen.add(u)
        if trans.get(u):
            actual[u]=trans[u]; todo += [v for v,z in trans[u]]
        else: assert u in TP
    assert actual==ex, (x,actual)
def reaches(a,b):
    seen={a};todo=[a]
    while todo:
        x=todo.pop()
        for y,z in trans.get(x,()):
            if y not in seen: seen.add(y);todo.append(y)
    return b in seen
cyc=[(x,y,z) for x,rs in trans.items() for y,z in rs if reaches(y,x)]
assert len(cyc)==6
for x,y,z in cyc:
    assert sorted(z)==[-1,-1,2]
    nxt=[w for v,w in trans[y] if reaches(v,y)]
    assert len(nxt)==1 and z.index(2)!=nxt[0].index(2)
    assert len({z.index(2),nxt[0].index(2),
                next(w.index(2) for v,w in trans[next(v for v,w in trans[y] if reaches(v,y))] if sorted(w)==[-1,-1,2])})==3
fl=dict(zip(combinations(range(-2,3),2),[(0,1),(1,0),(-1,-1),(0,-1),(0,1),(1,1),(-1,0),(0,2),(2,0),(0,2)]))
def f(x,y):
    if x==y:return (0,0)
    if x<y:return fl[x,y]
    return tuple(-t for t in fl[y,x])
for x,y in product(range(-2,3),repeat=2): assert f(m(x),m(y))==tuple(-t for t in f(x,y))
for u,v in product(Q,repeat=2):
    assert all(sum(f(x,y)[i] for x,y in zip(u,v))==0 for i in range(2))
    assert sum((x<0)!=(y<0) for x,y in zip(u,v))%2==0
print('local automaton: 343 rows, 48 transitions, 6 cyclic transitions; PASS')
# Explicit 62 oriented support library (Agent22 cube closure; row counts then triples).
LIB='''
1 -2 -2 0
1 -2 -2 1
1 -2 -2 2
1 -2 0 -2
1 -2 1 -2
1 -2 2 -2
1 -1 -1 0
1 -1 -1 1
1 -1 -1 2
1 -1 0 -1
1 -1 1 -1
1 -1 2 -1
1 0 -2 -2
1 0 -1 -1
1 0 0 0
1 0 0 1
1 0 1 0
1 0 1 1
1 1 -2 -2
1 1 -1 -1
1 1 0 0
1 1 0 1
1 1 1 0
1 1 1 1
1 1 1 2
1 1 2 1
1 1 2 2
1 2 -2 -2
1 2 -1 -1
1 2 1 1
1 2 1 2
1 2 2 1
1 2 2 2
2 -2 -2 1 -2 1 -2
2 -2 -2 1 -1 0 -1
2 -2 -2 1 0 -1 -1
2 -2 -2 1 1 -2 -2
2 -2 -2 2 -1 -1 1
2 -2 -2 2 -1 1 -1
2 -2 -2 2 0 0 0
2 -2 -2 2 1 -1 -1
2 -2 1 -2 -1 -1 0
2 -2 1 -2 0 -1 -1
2 -2 1 -2 1 -2 -2
2 -2 2 -2 -1 -1 1
2 -2 2 -2 -1 1 -1
2 -2 2 -2 0 0 0
2 -2 2 -2 1 -1 -1
2 -1 -1 0 1 -2 -2
2 -1 -1 0 2 2 2
2 -1 -1 1 -1 1 -1
2 -1 -1 1 1 -1 -1
2 -1 -1 1 2 -2 -2
2 -1 0 -1 1 -2 -2
2 -1 0 -1 2 2 2
2 -1 1 -1 1 -1 -1
2 -1 1 -1 2 -2 -2
2 0 -1 -1 2 2 2
2 0 0 0 2 -2 -2
2 1 -1 -1 2 -2 -2
3 -1 -1 1 -1 1 -1 1 -1 -1
7 -2 -2 2 -2 2 -2 -1 -1 1 -1 1 -1 0 0 0 1 -1 -1 2 -2 -2
'''
N=125
def enc(t): return (t[0]+2)*25+(t[1]+2)*5+t[2]+2
def dec(x): return (x//25-2,x//5%5-2,x%5-2)
M=[enc(mate(dec(x))) for x in range(N)]
D=set();lib=[]
for line in LIB.strip().splitlines():
    k,*a=map(int,line.split()); assert len(a)==3*k
    rs=tuple(tuple(a[i:i+3]) for i in range(0,len(a),3));lib.append(rs)
    D.update(tuple(enc(p) for p in zip(*rr)) for rr in product(rs,repeat=3))
assert len(lib)==62 and len(D)==441
assert all(tuple(t[i] for i in p) in D for t in D for p in permutations(range(3)))
def cube(D):
    U=defaultdict(list);P=defaultdict(list);out=set();count=0
    for a,b,c in D:
        U[M[a]].append((M[b],M[c]));P[a,b].append(c)
    for c in D:
        for a,b in product(U[c[0]],U[c[1]]):
            p=P.get((a[0],b[1]),())
            if not p:continue
            for d in U[c[2]]:
                q=P.get((b[0],d[1]),());r=P.get((d[0],a[1]),())
                if q and r:
                    count+=len(p)*len(q)*len(r);out.update(product(p,q,r))
    return out,count
out,n=cube(D);new=out-D
assert n==44859 and len(new)==12 and all(len(set(dec(x)))==1 for t in new for x in t)
D |= out
out,n=cube(D)
assert n==639255 and out<=D and len(D)==453
assert not any(tuple(M[enc(p)] for p in t) in D for t in T)
print('cube joint closure: 441 -> 453 -> 453; 54 forbidden caps absent; PASS')
by=defaultdict(list)
for t in D:by[t[2]].append(t)
E=defaultdict(set)
for t in D:
    for b in by[M[t[2]]]: E[(M[t[0]],M[b[0]])].add((t[1],b[1]))
assert len(E)==1789 and sum(map(len,E.values()))==2371
cache={}
def reach(s):
    if s in cache:return cache[s]
    todo=deque([(s,0)]);seen={(s,0)};ans=[]
    while todo:
        a,k=todo.popleft()
        if k==3:ans.append(a)
        kk=k+1 if k<3 else 2
        for b in E.get(a,()):
            z=b,kk
            if z not in seen:seen.add(z);todo.append(z)
    cache[s]=ans;return ans
out=set();count=0
for l,r,b in D:
    for a in range(N):
        src=M[a],r
        if src not in E:continue
        for x,y in reach(src):
            if y!=M[l]:continue
            count+=1;out.update(permutations((x,a,b)))
assert count==1227 and len(out)==213 and out<=D
print('all even prisms: 1789 states, 2371 edges, 213 cap rows, 0 new; PASS')
