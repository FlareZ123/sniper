#!/usr/bin/env python3
"""Exact standard-library replay of track parity reduction and periodic certificate."""
from collections import deque
from itertools import combinations, product

ROT = [(1,19,17),(0,2,25),(1,3,27),(2,33,4),(3,5,29),(4,34,6),
 (5,7,31),(6,34,8),(7,36,9),(8,10,25),(9,38,11),(10,12,25),
 (11,40,13),(12,34,14),(13,15,21),(14,33,16),(15,17,23),(16,33,0),
 (23,19,24),(18,0,20),(19,21,24),(20,14,22),(21,23,24),(16,18,22),
 (22,18,20),(11,1,9),(31,27,32),(26,2,28),(27,29,32),(28,4,30),
 (29,31,32),(6,26,30),(30,26,28),(17,15,3),(13,7,5),(40,41,36),
 (35,37,8),(36,41,38),(37,39,10),(38,41,40),(12,39,35),(39,37,35)]
VOLT = {(3,33):-1,(5,34):-1,(33,3):1,(34,5):1}
ALPHA = (0,0,1,0,1,1,0)
PATHS = [(1,0,17,33),(17,0,1,25),(25,9,8,36),(3,2,1,25),
         (27,2,3,33),(5,4,3,33),(21,14,13,34)]
TARGET = [2,1,6,0,5,3,4]  # 0 denotes the unit sheet-shift relation


def bfs(rot, starts, cutoff=None, banned=frozenset()):
    d = {v:0 for v in starts}; q = deque(d)
    while q:
        v = q.popleft()
        if cutoff is not None and d[v] == cutoff:
            continue
        for w in rot[v]:
            if w not in d and frozenset((v,w)) not in banned:
                d[w] = d[v]+1; q.append(w)
    return d


def sides(rot):
    d = bfs(rot,[0]); assert len(d)==len(rot)
    s = [d[v]%2 for v in range(len(rot))]
    assert all(len(set(row))==3 and all(v in rot[w] and s[v]!=s[w]
               for w in row) for v,row in enumerate(rot))
    return s


def faces(rot):
    seen=set(); result=[]
    for u,row in enumerate(rot):
        for v in row:
            if (u,v) in seen: continue
            cyc=[]; a,b=u,v
            while (a,b) not in seen:
                seen.add((a,b)); cyc.append((a,b))
                a,b=b,rot[b][(rot[b].index(a)-1)%3]
            assert (a,b)==(u,v)
            result.append(cyc)
    assert len(rot)-3*len(rot)//2+len(result)==2
    return result


def tracks(rot, volt=None):
    """Opposite radial corners, integer voltage offsets if supplied."""
    volt = volt or {}; n=len(rot)
    adj = [[] for _ in range(3*n)]
    for v,row in enumerate(rot):
        for i,u in enumerate(row):
            if v>=u: continue
            j=rot[u].index(v); z=volt.get((v,u),0)
            for k,l in [(i,j),((i-1)%3,(j-1)%3)]:
                a,b=3*v+k,3*u+l
                adj[a].append((b,z)); adj[b].append((a,-z))
    C={}; lengths=[]
    for a in range(3*n):
        assert len(adj[a])==2
        if a in C: continue
        t=len(lengths); C[a]=(t,0); q=[a]
        for u in q:
            for v,z in adj[u]:
                val=t,C[u][1]+z
                if v in C: assert C[v]==val
                else: C[v]=val; q.append(v)
        lengths.append(len(q))
    return [[C[3*v+i] for i in range(3)] for v in range(n)], lengths


def cover(rot,k,volt):
    return [tuple(u*k+(s+volt.get((v,u),0))%k for u in row)
            for v,row in enumerate(rot) for s in range(k)]


def valid_height(rot,h,roots):
    if not roots: return False
    d=bfs(rot,roots); M=2*h+1
    if len(d)!=len(rot) or max(d.values())!=M: return False
    up=[3]+[2,1]*h+[0]
    return all(all(abs(d[v]-d[w])==1 for w in row) and
               sum(d[w]>d[v] for w in row)==up[d[v]]
               for v,row in enumerate(rot))


class Parity:
    def __init__(self,n):
        self.p=list(range(n)); self.x=[0]*n; self.sz=[1]*n
    def find(self,i):
        if self.p[i]==i: return i,0
        j,b=self.find(self.p[i]); self.x[i]^=b; self.p[i]=j
        return j,self.x[i]
    def join(self,i,j,b):
        p,x=self.find(i); q,y=self.find(j)
        if p==q: return x^y==b,False
        if self.sz[p]>self.sz[q]: p,q=q,p
        self.p[p]=q; self.x[p]=x^y^b; self.sz[q]+=self.sz[p]
        return True,True


def rank_one_closure(rot,h,C,T):
    p=Parity(T); s=sides(rot); conflicts=[]
    for u in range(len(rot)):
        if s[u]: continue
        for v in bfs(rot,[u],2*h):
            if not s[v]: continue
            eq=[]
            for w in (u,v):
                a,b,c=C[w]; eq.extend([(a,b),(a,c)])
            conflicts.append(eq)
    while True:
        changed=False
        for eq in conflicts:
            pairs={}; bad=False
            for u,v in eq:
                a,x=p.find(u); b,y=p.find(v); e=x^y
                if a==b:
                    if e: bad=True; break
                    continue
                key=tuple(sorted((a,b)))
                if key in pairs and pairs[key]!=e: bad=True; break
                pairs[key]=e
            if bad: continue
            if not pairs: return None
            if len(pairs)==1:
                ((a,b),e),=pairs.items(); ok,m=p.join(a,b,e^1)
                assert ok and m; changed=True
        if not changed: return p


def enumerate_track(rot,h,prune=True):
    raw,lengths=tracks(rot); T=len(lengths); C=[[t for t,_ in row] for row in raw]
    s=sides(rot); N=len(rot); a,rem=divmod(N,6*h+2)
    if rem: return 0,T,T
    P=rank_one_closure(rot,h,C,T) if prune else Parity(T)
    if P is None: return 0,T,0
    trans=[P.find(i) for i in range(T)]; reps=sorted({r for r,_ in trans})
    index={r:i for i,r in enumerate(reps)}; c=len(reps); count=0
    for tail in product((0,1),repeat=c-1):
        b=(0,)+tail; z=[b[index[r]]^x for r,x in trans]
        R=[v for v,row in enumerate(C) if len({z[t] for t in row})==1]
        X=[v for v in R if s[v]==0]; Y=[v for v in R if s[v]==1]
        if len(X)!=a or len(Y)!=a: continue
        sep=bfs(rot,X,2*h)
        if any(v in sep for v in Y): continue
        assert valid_height(rot,h,X)
        count+=1
    return count,T,c


def brute_roots(rot,h):
    a,rem=divmod(len(rot),6*h+2)
    if rem:return 0
    return sum(valid_height(rot,h,R) for R in combinations(
        [v for v,c in enumerate(sides(rot)) if c==0],a))


def pure(h):
    q=3*h+1; P=[]
    for x in range(3):
        cyc=[0]+[1+3*j+x for j in range(h)]
        pi=dict(zip(cyc,cyc[1:]+cyc[:1]))
        for j in range(h):
            y,z=[1+3*j+c for c in range(3) if c!=x]; pi[y]=z; pi[z]=y
        P.append(pi)
    Q=[{v:k for k,v in p.items()} for p in P]
    return [tuple(q+P[x][i] for x in range(3)) for i in range(q)]+[
        tuple(Q[x][i] for x in (0,2,1)) for i in range(q)]


def prism(n):
    assert n%2==0
    return [((i+1)%n,n+i,(i-1)%n) for i in range(n)]+[
        (n+(i-1)%n,i,n+(i+1)%n) for i in range(n)]


def periodic_certificate():
    fs=faces(ROT); assert len(fs)==23
    branched=[f for f in fs if sum(VOLT.get(e,0) for e in f)]
    assert len(branched)==2 and sorted(sum(VOLT.get(e,0) for e in f)
        for f in branched)==[-1,1]
    assert not ({frozenset(e) for e in branched[0]} &
                {frozenset(e) for e in branched[1]})
    es=[frozenset((v,w)) for v,row in enumerate(ROT) for w in row if v<w]
    for e,f in combinations(es,2):
        assert len(bfs(ROT,[0],banned=frozenset((e,f))))==42
    C,L=tracks(ROT,VOLT); assert L==[18,30,42,18,6,6,6]
    # Check the periodic, sheet-independent intended state and its track signs.
    typ=[3+(i%2) for i in range(18)]+[1+i%2 for i in range(6)]+[0,5]+[
         1+i%2 for i in range(6)]+[0,5,5]+[1+i%2 for i in range(6)]+[0]
    assert len(typ)==42
    for v,row in enumerate(ROT):
        assert len({ALPHA[t] for t,_ in C[v]})==(1 if typ[v] in (0,5) else 2)
        for i,u in enumerate(row):
            assert abs(typ[u]-typ[v])==1
            is_ring=min(typ[u],typ[v]) in (1,3)
            assert (ALPHA[C[v][i][0]]^ALPHA[C[v][(i-1)%3][0]])==is_ring
    assert valid_height(ROT,2,[v for v in range(42) if typ[v]==0])
    # Independent symbolic check of the seven translation-invariant rank-one implications.
    joined={0}; period=False
    def normal(var):
        t,s=var
        return (0,0 if period else s) if t in joined else var
    for path,targ in zip(PATHS,TARGET):
        assert all(w in ROT[v] for v,w in zip(path,path[1:]))
        delta=sum(VOLT.get(e,0) for e in zip(path,path[1:]))
        pair=None
        for v,s in ((path[0],0),(path[-1],delta)):
            row=[(t,s-o) for t,o in C[v]]
            for b in row[1:]:
                a=row[0]; rhs=ALPHA[a[0]]^ALPHA[b[0]]
                a,b=normal(a),normal(b)
                if a==b: assert rhs==0
                else:
                    assert rhs==1
                    z=tuple(sorted((a,b)))
                    assert pair in (None,z); pair=z
        if targ==0:
            assert pair==((0,-1),(0,0)); period=True
        else:
            assert pair==((0,0),(targ,0)); joined.add(targ)
    assert joined==set(range(7)) and period
    # The lifted central 18-cycles have exactly four geometric defects per sheet.
    d=0
    for v in range(18):
        u=(v+1)%18
        x=next(w for w in ROT[v] if w>=18)
        y=next(w for w in ROT[u] if w>=18)
        d+=((ROT[v].index(x)-ROT[v].index(u))%3 !=
            (ROT[u].index(y)-ROT[u].index(v))%3)
    assert d==4


if __name__=='__main__':
    periodic_certificate()
    comparisons=0
    for h in range(2,12):
        r=pure(h); faces(r)
        x=enumerate_track(r,h); assert x[0]==brute_roots(r,h)==1
        assert x[0]==enumerate_track(r,h,False)[0]; comparisons+=1
    for n in (6,8,10,12,14,16,18,20,28):
        r=prism(n); faces(r)
        for h in (1,2,3):
            if len(r)%(6*h+2): continue
            x=enumerate_track(r,h); assert x[0]==brute_roots(r,h)
            assert x[0]==enumerate_track(r,h,False)[0]; comparisons+=1
    assert enumerate_track(ROT,2)[0]==brute_roots(ROT,2)==1
    assert enumerate_track(ROT,2,False)[0]==1; comparisons+=1
    for k in (1,2,3,4,5,8,16,32,64,100):
        r=cover(ROT,k,VOLT); faces(r)
        assert enumerate_track(r,2)==(1,7*k,1)
        if k<=2: assert enumerate_track(r,2,False)[0]==1; comparisons+=1
    print('PASS: 1953 base edge-pair cuts; seven symbolic implications; '
          f'{comparisons} exact count comparisons; 10 periodic covers through 4200 vertices.')
