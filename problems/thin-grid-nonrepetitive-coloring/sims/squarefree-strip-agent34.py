#!/usr/bin/env python3
"""Independent abstract-graph reconstruction and squarefree-source certificate.
Run from anywhere: python3 squarefree-strip-agent34.py
Requires a C++17 compiler; uses temporary files, no external packages or search budget.
"""
from collections import defaultdict, Counter
from itertools import product, combinations
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

B = ("303132343010242101343230313424010242313034323101424010323431303242101324101232404143424010323401323010424143404232101323",
     "303132343010242101343230313424010242313034323101424310424101323034313242010423010232414340424101323010424341404232101323")
H = ("11011001", "11001001", "00011000")
L = 120
assert all(len(b) == L for b in B)
def twist(c,g): return str(7-int(c)) if g and c in '34' else c
def col(u): t,c,r=u; return B[t][3*c+r]
def nbr(u):
    t,c,r=u
    if r>0: yield (t,c,r-1),0
    if r<2: yield (t,c,r+1),0
    for d in (-1,1):
        q=c+d
        if 0<=q<40: yield (t,q,r),0
        else:
            for s in range(2): yield (s,q%40,r),d
verts=list(product(range(2), range(40), range(3)))
adj={u:list(nbr(u)) for u in verts}
mask=defaultdict(int)
for u in verts:
    for v,d in adj[u]:
        for g in (0,1):
            c1,c2=twist(col(u),g),twist(col(v),(g+d)%2)
            assert c1!=c2
            mask[''.join(sorted((c1,c2)))] |= 1 if d==0 and u[1]==v[1] else 2
assert ''.join(str(mask[''.join(p)]) for p in combinations('01234',2))=='1233233333'
assert len(set(H))==3
for a,b,c in product(H,repeat=3):
    for k in range(1,8): assert (a+b)[k:k+8]!=c
for a,b in combinations(H,2):
    eq=''.join('1' if x==y else '0' for x,y in zip(a,b))
    pre=len(eq)-len(eq.lstrip('1')); suf=len(eq)-len(eq.rstrip('1'))
    assert pre<=3 and suf<=4 and max(map(len,eq.split('0')))<=5
    if {a,b}==set(H[:2]): assert (pre,suf)==(3,4)
    else: assert pre==suf==0
print('proper, mask and synchronization PASS',flush=True)
# Abstract pair graph: independent tuple representation and two displacement coordinates.
G={}
for u,v,g in product(verts,verts,(0,1)):
    if col(u)!=twist(col(v),g): continue
    G[u,v,g]=[((u1,v1,(g+b-a)%2),a,b) for u1,a in adj[u] for v1,b in adj[v]
                if col(u1)==twist(col(v1),(g+b-a)%2)]
C={}; comps=[]; E=None
for z in G:
    if z in C: continue
    Q=[z]; coord={z:(0,0)}; C[z]=len(comps); periods=set()
    for w in Q:
        x,y=coord[w]
        for w1,a,b in G[w]:
            new=(x+a,y+b)
            if w1 not in coord: coord[w1]=new; C[w1]=C[z]; Q.append(w1)
            else: periods.add((new[0]-coord[w1][0],new[1]-coord[w1][1]))
    assert all(a==b for a,b in periods)
    if periods-{(0,0)}:
        assert E is None
        E=set(Q); P={w:y-x for w,(x,y) in coord.items()}
        offset=P[(verts[0],verts[0],0)]; P={w:p-offset for w,p in P.items()}
    else: assert all(max(x[k] for x in coord.values())-min(x[k] for x in coord.values())<=1 for k in (0,1))
    comps.append(Q)
assert len(E)==4012 and len(G)==23280 and len(comps)==2453
assert Counter(P.values())=={-1:156,0:3700,1:156}
assert all((u,u,0) in E and P[u,u,0]==0 for u in verts)
assert all(P[v,u,g]==-P[u,v,g] and g==P[u,v,g]%2 for u,v,g in E)
assert all(v[1]!=0 for u,v,g in E if P[u,v,g]==-1)
Z={z for z in E if P[z]!=0 or z[0][0]==z[1][0] and z[0]!=z[1]}
Zp={}; znum=0
for z in Z:
    if z in Zp: continue
    znum+=1; q=[z]; Zp[z]=0
    for w in q:
        for w1,a,b in G[w]:
            if w1 not in Z: continue
            if w1 not in Zp: Zp[w1]=Zp[w]+a; q.append(w1)
            else: assert Zp[w1]==Zp[w]+a
    assert max(Zp[w] for w in q)-min(Zp[w] for w in q)<=1
assert znum==110
print('abstract graph, parity, zero offset and sharper displacement PASS',flush=True)
# Independently verify the 128 mismatch cases using vertex-deletion reachability.
def no_path(graph,coords,starts,ends):
    calls=0; bfs_calls=0
    def find(banned):
        nonlocal bfs_calls
        bfs_calls+=1; parent={s:None for s in starts if s not in banned}; Q=list(parent)
        for s in Q:
            if s in ends:
                path=[]; x=s
                while x is not None: path.append(x); x=parent[x]
                return path
            for t in graph[s]:
                if t not in parent and t not in banned: parent[t]=s; Q.append(t)
        return None
    inc=defaultdict(set)
    for s,vs in coords.items():
        for v in vs: inc[v].add(s)
    def search(banned):
        nonlocal calls
        calls+=1; path=find(banned)
        if path is None: return True
        used=defaultdict(list)
        for s in path:
            for v in coords[s]: used[v].append(s)
        conflicts=[(v,ss) for v,ss in used.items() if len(ss)>1]
        if not conflicts:return False
        for v,ss in conflicts:
            for s in ss:
                if find(banned|{s}) is None:
                    avoid=set().union(*(inc[x] for x in coords[s]))-{s}
                    assert avoid-banned
                    return search(banned|avoid)
        _,ss=max(conflicts,key=lambda e:sum(len(inc[x]) for s in e[1] for x in coords[s]))
        a,b=ss[:2]
        return search(banned|{a}) and search(banned|{b})
    return search(set()),calls,bfs_calls
calls=visits=cases=0
for A,Q in product(product(range(2),repeat=3), product(range(2),repeat=5)):
    if A[1]==Q[2]: continue
    states={(i,z) for i in (-1,0,1) for z in E if z[0][0]==A[i+1] and z[1][0]==Q[i+P[z]+2] and (i!=-1 or z[0][1]==39) and (i!=1 or z[0][1]==0)}
    graph={(i,z):[(i+a,w) for w,a,b in G[z] if (i+a,w) in states] for i,z in states}
    coords={(i,z):((0,i,z[0][1],z[0][2]),(1,i+P[z],z[1][1],z[1][2])) for i,z in states}
    ok,c,v=no_path(graph,coords,sorted(s for s in states if s[0]==-1),{s for s in states if s[0]==1})
    assert ok,(A,Q)
    calls+=c; visits+=v; cases+=1
assert cases==128
print('mismatch barriers',cases,'recursive calls',calls,'reachability calls',visits,flush=True)
# All squarefree ternary words of lengths up to 6, no extendability assumption.
words=['']; images=[]
for n in range(1,7):
    old=words
    words=[w+c for w in old for c in '012' if all((w+c)[-2*p:-p]!=(w+c)[-p:] for p in range(1,n//2+1))]
    assert {w[:-1] for w in words}==set(old) # right extension through length five
    images.extend(''.join(H[int(c)] for c in w) for w in words)
    assert len(words)==(3,6,12,18,30,42)[n-1]
def factors(n):return {w[i:i+n] for w in images for i in range(len(w)-n+1)}
def encode(s): return ''.join(twist(c,i%2) for i,b in enumerate(s) for c in B[int(b)])
def real(i,u):return (i*40+u[1])*3+u[2]
def nbors(x):
    c,r=divmod(x,3)
    if r>0: yield x-1
    if r<2: yield x+1
    if x>=3: yield x-3
    yield x+3

def emit(f,xy,g):
    """Split components and enumerate all middle edges; each state is ordered."""
    seen=set(); comps=jobs=0
    for u in range(len(g)):
        if u in seen:continue
        Q=[u]; seen.add(u)
        for v in Q:
            for w in g[v]:
                if w not in seen: seen.add(w); Q.append(w)
        left={xy[v][0] for v in Q}-{ -1 }; right={xy[v][1] for v in Q}-{ -1 }
        mid=[(x,y) for x in sorted(left) for y in nbors(x) if y in right]
        if not mid:continue
        index={v:i for i,v in enumerate(Q)}
        print(len(Q),len(mid),file=f)
        for v in Q: print(*xy[v],len(g[v]),*(index[w] for w in g[v]),file=f)
        for x,y in mid: print(x,y,file=f)
        comps+=1; jobs+=len(mid)
    return comps,jobs

def full(f,s):
    color=encode(s); n=len(color); adjreal=[tuple(y for y in nbors(x) if 0<=y<n) for x in range(n)]
    states=[(x,y) for x in range(n) for y in range(n) if x!=y and color[x]==color[y]]
    ids={v:i for i,v in enumerate(states)}
    g=[[ids[u,v] for u in adjreal[x] for v in adjreal[y] if (u,v) in ids] for x,y in states]
    return emit(f,states,g)

def target(f,s,d,R):
    states=[(i,z) for i in range(R+1) for z in sorted(E) if z[0][0]==int(s[i]) and z[1][0]==int(s[i+d+P[z]])]
    ids={v:i for i,v in enumerate(states)}
    g=[[ids[i+a,w] for w,a,b in G[z] if (i+a,w) in ids] for i,z in states]
    xy=[(real(i,z[0]),real(i+d+P[z],z[1])) for i,z in states]
    return emit(f,xy,g)

def profile(f,a,r,offset):
    # Symbolic displacement 24; all real block labels in the three bands are relabelled by translations.
    d=24;R=d+r;lo=R-d+2;hi=d-2
    def bit(i):
        q,p=divmod(i+offset,8)
        assert q in (0,d//8,2*(d//8))
        return int(H[1-a if q==d//8 else a][p])
    states=[(i,z) for i in list(range(lo+1))+list(range(hi,R+1)) for z in sorted(E) if z[0][0]==bit(i) and z[1][0]==bit(i+d+P[z])]
    ids={s:i for i,s in enumerate(states)}; g=[set() for _ in states];port=set()
    for k,(i,z) in enumerate(states):
        for w,u,v in G[z]:
            ii=i+u
            if (ii,w) in ids:g[k].add(ids[ii,w])
            elif lo<ii<hi:port.add(k)
    hub=len(states); g.append(port)
    for k in port:g[k].add(hub)
    xy=[(real(i,z[0]),real(i+d+P[z],z[1])) for i,z in states]+[(-1,-1)]
    return emit(f,xy,[sorted(v) for v in g])

# Independent lower-bound enumeration, using direct even-path constraints.
def lower(columns,k):
    n=3*columns; adjreal=[tuple(y for y in nbors(x) if y<n) for x in range(n)]; paths=[[] for _ in range(n)]
    def visit(path,used):
        if len(path)%2==0 and path[0]<path[-1]:paths[max(path)].append(tuple(path))
        for y in adjreal[path[-1]]:
            if y not in used:visit(path+[y],used|{y})
    for x in range(n):visit([x],{x})
    counts=[1]+[0]*n; first=None
    def color(c,m):
        nonlocal first
        i=len(c)
        if i==n:
            if first is None:first=''.join(map(str,c))
            return
        for a in range(min(k-1,m+1)+1):
            v=c+[a]
            if any(all(v[p[j]]==v[p[j+len(p)//2]] for j in range(len(p)//2)) for p in paths[i]):continue
            counts[i+1]+=1;color(v,max(m,a))
    color([],-1); print('lower',columns,k,counts,'witness',first,flush=True);return counts[-1]

with TemporaryDirectory() as tmp:
    tmp=Path(tmp); exe=tmp/'exclude'; src=Path(__file__).with_suffix('.cpp')
    subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
    for group in ('full','small','portal'):
        c=m=jobs=0
        data=tmp/'graphs.txt'
        with data.open('w') as f:
            if group=='full':
                F=factors(4);assert len(F)==12
                for s in sorted(F):a,b=full(f,s);c+=a;m+=b;jobs+=1
            elif group=='small':
                F=factors(5);assert len(F)==18
                for s in sorted(F):a,b=target(f,s,2,1);c+=a;m+=b;jobs+=1
                counts={}
                for d in (2,4,6,10,12,14):
                    for R in range(max(2,d-1),16):
                        F={s for s in factors(R+d+2) if s[1:R]==s[d+1:R+d]}
                        if F:counts[d,R]=len(F)
                        for s in sorted(F):a,b=target(f,s,d,R);c+=a;m+=b;jobs+=1
                assert counts=={(2,2):6,(4,3):10,(4,4):4} and jobs==38
            else:
                for a in (0,1):
                    for r,off in ((0,3),(-1,3),(-1,4)):
                        j,k=profile(f,a,r,off);c+=j;m+=k;jobs+=1
        print(group,'jobs',jobs,'components',c,'middle edges',m,flush=True)
        with data.open() as f:subprocess.run([str(exe)],stdin=f,check=True)
assert lower(2,3)==0 and lower(3,4)==4 and lower(4,4)==0
print('PASS: independent squarefree-source strip certificate')
