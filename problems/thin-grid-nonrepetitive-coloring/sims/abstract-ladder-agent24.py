"""Exact abstract finite certificate for the all-length ladder construction."""
from collections import defaultdict
from itertools import permutations

C = ['01123024','02214213','30412443']
D = ['0120212012102120210','1201020120210201021','2012101201021012102']

def factors(L):
    words = D[:]
    while len(words[0]) < L:
        words = [''.join(D[int(c)] for c in w) for w in words]
    return sorted({w[i:i+L] for a,b in permutations(range(3),2)
                   for w in [words[a]+words[b]] for i in range(len(w)-L+1)})

r=3
ctx=factors(7)
assert len(ctx)==54
col=[C[int(s[r])][p] for s in ctx for p in range(8)]
adj=[[] for _ in col]
by=defaultdict(list)
for i,s in enumerate(ctx):
    by[s[:-1]].append(i)
for i,s in enumerate(ctx):
    for p in range(8):
        x=8*i+p
        adj[x].append((8*i+(p^1),0))
        if p>=2: adj[x].append((x-2,0))
        if p<6: adj[x].append((x+2,0))
        if p>=6:
            for j in by[s[1:]]:
                y=8*j+p-6
                adj[x].append((y,1))
                adj[y].append((x,-1))

def neighbors(z):
    a,b=z
    for u,da in adj[a]:
        for v,db in adj[b]:
            if col[u]==col[v]:
                yield (u,v),da,db

seen=set()
comps=[]
for a in range(len(col)):
    for b in range(len(col)):
        z=(a,b)
        if col[a]!=col[b] or z in seen: continue
        q=[z]; seen.add(z); val={z:(0,0)}; goodsum=True
        for z in q:
            p,s=val[z]
            for w,da,db in neighbors(z):
                vv=(p+db-da,s+db+da)
                if w in val:
                    assert val[w][0]==vv[0]
                    if val[w][1]!=vv[1]: goodsum=False
                else:
                    val[w]=vv
                    seen.add(w)
                    q.append(w)
        comps.append((val,goodsum))
assert len(seen)==38232 and len(comps)==5321
exceptional=[v for v,good in comps if not good]
assert len(exceptional)==1
for val,good in comps:
    if good:
        assert all((s-p)%2==0 for p,s in val.values())
        for sign in [-1,1]:
            V=[(s+sign*p)//2 for p,s in val.values()]
            assert max(V)-min(V)<=4
G=exceptional[0]
assert len(G)==12348
diag={G[(a,a)][0] for a in range(len(col)) if (a,a) in G}
assert len(diag)==1
offset=diag.pop()
P={z:v[0]-offset for z,v in G.items()}
assert min(P.values())==-3 and max(P.values())==3

for x,y in permutations('012',2):
    def ok(h,z):
        a,b=z
        k=h+P[z]
        return (abs(h)>r or ctx[a//8][r-h]==x) and (abs(k)>r or ctx[b//8][r-k]==y)
    q=[(-2,z) for z in P if ok(-2,z)]
    visited=set(q)
    for h,z in q:
        assert h!=2, (x,y,z)
        for w,da,db in neighbors(z):
            hh=h+da
            if -2<=hh<=2 and w in P and (hh,w) not in visited and ok(hh,w):
                visited.add((hh,w))
                q.append((hh,w))
    print('barrier',x,y,len(visited))

def legal(z):
    a,b=z
    p=P[z]
    A,B=ctx[a//8],ctx[b//8]
    ok=A[p:]==B[:7-p] if p>=0 else B[-p:]==A[:7+p]
    return ok and not (p==0 and a%8==b%8)
Z={z for z in P if legal(z)}
assert len(Z)==1444
seen=set(); count=0
for z in Z:
    if z in seen: continue
    count+=1
    q=[z];seen.add(z);val={z:0}
    for v in q:
        for w,da,db in neighbors(v):
            if w not in Z: continue
            if w in val:
                assert val[w]==val[v]+da
            else:
                val[w]=val[v]+da
                seen.add(w);q.append(w)
    assert max(val.values())-min(val.values())<=2
assert count==306
assert len(factors(56))==330
print('PASS: 54 contexts, 38232 pair states, 5321 components, six barriers, 1444 compatible states/306 components, 330 length-56 factors')
