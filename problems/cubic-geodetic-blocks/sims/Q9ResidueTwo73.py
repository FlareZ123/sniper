"""Exhaustive finite recentering certificate: q <= 9, global L = 11.
Python 3, standard library only. A cutoff or unsaturated leaf raises an error.
See im-results/q9-residue-two-agent73.md for graph-to-search completeness.
"""
from collections import Counter, deque
from itertools import combinations
from heapq import heappop, heappush

L, Q = 11, 9
# Vertex types 1=T (triangle center), 0=O (ordinary).
WORDS = {'E': (1,0,0,1,0), 'L': (1,0,1,0,0), 'F': (1,0,0,0,0,0)}
TYPES = ('EEE','EEL','EEF','ELF')
INV = {v:k for k,v in WORDS.items()}
INF = 10**6

def w(t,u):
    assert not (t and u)
    return 3 if t or u else 2

def coords(path,t):
    a = [0]
    for u,v in zip(path,path[1:]): a.append(a[-1]+w(t[u],t[v]))
    assert a[-1] == L
    return a

def kind(path,t):
    return INV[tuple(t[v] for v in path)]

def ttype(paths,t):
    return ''.join(sorted((kind(p,t) for p in paths),key='ELF'.index))

def pair(u,v): return (min(u,v),max(u,v))

# A state is a connected, typed, simple partial quotient with exact distances
# from every discovered minimum theta. pending[(Y,z)]=(two old paths,avoid).
# done[(Y,z)] stores three certified arms for already expanded antipodes.
def addtheta(paths,t,fixed,pending,done):
    if ttype(paths,t) not in TYPES: return None
    pos = {}
    for i,p in enumerate(paths):
        for s,v in zip(coords(p,t),p):
            assert v not in pos or v in (p[0],p[-1])
            pos[v] = (i,s)
    f = fixed.copy()
    for u,v in combinations(pos,2):
        i,s=pos[u]; j,r=pos[v]
        d=abs(s-r) if i==j else min(s+r,2*L-s-r)
        if pair(u,v) in f and f[pair(u,v)] != d: return None
        f[pair(u,v)] = d
    pnew = pending.copy(); avoid=frozenset(pos)
    for i,p in enumerate(paths):
        for a,Y in enumerate(p[1:-1],1):
            if not t[Y]: continue
            for j,q in enumerate(paths):
                if j==i: continue
                opposite=L-pos[Y][1]; cq=coords(q,t)
                if opposite not in cq: return None
                b=cq.index(opposite); z=q[b]
                if t[z]: return None
                # The two length-L inherited arcs, via old root and junction.
                R=tuple(p[a::-1])+tuple(q[1:b+1])
                S=tuple(p[a:])+tuple(q[-2:b-1:-1])
                rs=tuple(sorted((R,S))); key=(Y,z)
                if key in done:
                    arms=done[key]
                    if any(x not in arms for x in rs): return None
                    rem=next(x for x in arms if x not in rs)
                    if avoid.intersection(rem[1:-1]): return None
                elif key in pnew:
                    old,oa=pnew[key]
                    if len(set(rs+old))>3: return None
                    if rs==old:
                        pnew[key]=(old,oa|avoid)
                    else:
                        # Two different pairs fix all three arms. Check the
                        # implied third path against each avoidance constraint.
                        if oa.intersection(next(x for x in rs if x not in old)[1:-1]): return None
                        if avoid.intersection(next(x for x in old if x not in rs)[1:-1]): return None
                        # Keeping just the old demand is a safe relaxation.
                else:
                    pnew[key]=(rs,avoid)
    return f,pnew

class State:
    def __init__(self,t,a,q,fixed,pending,done):
        self.t,self.a,self.q=t,a,q
        self.fixed,self.pending,self.done=fixed,pending,done

    def check(self):
        t,a=self.t,self.a; n=len(t); D=[]; C=[]
        for r in range(n):
            d=[INF]*n; c=[0]*n; d[r]=0; c[r]=1; heap=[(0,r)]
            while heap:
                x,u=heappop(heap)
                if x!=d[u]: continue
                for v in a[u]:
                    y=x+w(t[u],t[v])
                    if y<d[v]: d[v]=y; c[v]=c[u]; heappush(heap,(y,v))
                    elif y==d[v]: c[v]+=c[u]
            D.append(d); C.append(c)
        self.D=D
        # All fixed distances are realized by a known theta. A shorter path
        # contradicts isometry; excess shortest paths cannot disappear.
        for (u,v),d in self.fixed.items():
            if D[u][v]!=d: return False
            cap=3 if t[u]!=t[v] and d>=L else 1
            if C[u][v]>cap: return False
        return True

    def select(self):
        def score(item):
            (Y,z),(rs,avoid)=item
            free=int(len(self.a[Y])<3)+int(len(self.a[z])<3)
            n=sum(''.join(sorted([kind(p,self.t) for p in rs]+[c],key='ELF'.index)) in TYPES for c in WORDS)
            return (free,n,-len(avoid),Y,z)
        return min(self.pending.items(),key=score)[0]

    def children(self,key):
        Y,z=key; rs,avoid=self.pending[key]; N=len(self.t)
        pos={v:s for p in rs for v,s in zip(p,coords(p,self.t))}
        left=set(self.a[Y])-{p[1] for p in rs}
        right=set(self.a[z])-{p[-2] for p in rs}
        assert len(left)<=1 and len(right)<=1
        for c,W in WORDS.items():
            if ''.join(sorted([kind(p,self.t) for p in rs]+[c],key='ELF'.index)) not in TYPES: continue
            if left and self.t[next(iter(left))]!=W[1]: continue
            if right and self.t[next(iter(right))]!=W[-2]: continue
            ss=[0]
            for i,j in zip(W,W[1:]): ss.append(ss[-1]+w(i,j))
            req=[{v:min(s+x,2*L-s-x) for v,x in pos.items()} for s in ss]
            a=[set(x) for x in self.a]; t=list(self.t); path=[Y]; seen={Y}
            def visit(k,q):
                u=path[-1]
                if k==len(W)-1: candidates=(z,)
                elif k==1 and left: candidates=tuple(left)
                elif k==len(W)-2 and right: candidates=tuple(right)
                else:
                    candidates=[v for v in range(len(t)) if t[v]==W[k] and v not in avoid and v not in seen]
                    candidates.append(len(t))  # one fresh vertex, up to labeling
                for v in candidates:
                    if v in seen or (k!=len(W)-1 and v in avoid): continue
                    fresh=v==len(t)
                    if fresh:
                        if len(a[u])>=3: continue
                        t.append(W[k]); a.append(set())
                    elif t[v]!=W[k]: continue
                    add=v not in a[u]; d=w(t[u],t[v]); q2=q+int(add and d==2)
                    ok=q2<=Q and (not add or (len(a[u])<3 and len(a[v])<3))
                    # Early tests are just exact distance constraints from the
                    # recentered theta, before adding its entire third arm.
                    if ok and v<N and k<len(W)-1:
                        ok=all(self.D[v][x]>=b and self.fixed.get(pair(v,x),b)==b for x,b in req[k].items())
                    if ok and add and u<N and v<N:
                        ok=self.fixed.get(pair(u,v),d)<=d
                    if ok:
                        if add: a[u].add(v); a[v].add(u)
                        path.append(v); seen.add(v)
                        if k==len(W)-1:
                            arms=tuple(sorted(rs+(tuple(path),)))
                            done=self.done.copy(); done[key]=arms
                            pending=self.pending.copy(); del pending[key]
                            fd=addtheta(arms,t,self.fixed,pending,done)
                            if fd is not None:
                                child=State(tuple(t),tuple(tuple(sorted(x)) for x in a),q2,*fd,done)
                                if child.check(): yield child
                        else:
                            yield from visit(k+1,q2)
                        seen.remove(v); path.pop()
                        if add: a[u].remove(v); a[v].remove(u)
                    if fresh: a.pop(); t.pop()
            yield from visit(1,self.q)

def initial(ty):
    t=[1,0]; a=[set(),set()]; paths=[]; q=0
    for c in ty:
        p=[0]
        for x in WORDS[c][1:-1]: p.append(len(t)); t.append(x); a.append(set())
        p.append(1)
        for u,v in zip(p,p[1:]):
            a[u].add(v); a[v].add(u); q+=int(not t[u] and not t[v])
        paths.append(tuple(p))
    paths=tuple(sorted(paths)); done={(0,1):paths}
    fd=addtheta(paths,t,{}, {},done); assert fd is not None
    s=State(tuple(t),tuple(tuple(sorted(x)) for x in a),q,*fd,done)
    assert s.check(); return s

def bad_original(s):
    """For a saturated state expand every T into its three ports. Exact BFS."""
    assert all(len(x)==3 for x in s.a)
    t,a=s.t,s.a; labels=[]; P={}
    for u in range(len(t)):
        for v in (a[u] if t[u] else (u,)):
            P[u,v]=len(labels); labels.append((u,v))
    G=[set() for _ in labels]
    def edge(u,v): G[u].add(v); G[v].add(u)
    for u in range(len(t)):
        if t[u]:
            for v,z in combinations(a[u],2): edge(P[u,v],P[u,z])
        for v in a[u]:
            if u<v: edge(P[u,v if t[u] else u],P[v,u if t[v] else v])
    assert all(len(x)==3 for x in G)
    for r in range(len(G)):
        d=[-1]*len(G); c=[0]*len(G); d[r]=0; c[r]=1; queue=deque([r])
        while queue:
            u=queue.popleft()
            for v in G[u]:
                if d[v]<0: d[v]=d[u]+1; queue.append(v)
                if d[v]==d[u]+1: c[v]+=c[u]
        for v in range(len(G)):
            if c[v]!=1: return (len(G),labels[r],labels[v],d[v],c[v])
    return None

def run(ty):
    counts=Counter(); closed=[]
    def dfs(s,depth):
        counts[depth]+=1
        if all(len(x)==3 for x in s.a):
            witness=bad_original(s)
            assert witness is not None, ('geodetic saturated graph',s.t,s.a)
            closed.append((len(s.t),s.q,witness))
            return
        assert depth<120 and s.pending, ('unresolved cutoff or leaf',depth,s.t,s.a)
        for child in s.children(s.select()): dfs(child,depth+1)
    dfs(initial(ty),0)
    result=(sum(counts.values()),max(counts),len(closed))
    print(ty,result,'saturated witnesses',closed)
    return result

if __name__=='__main__':
    assert [run(ty) for ty in TYPES]==[(11,5,0),(67,45,1),(8,6,0),(12,8,0)]
    print('PASS: all four initial theta types exhausted, no cutoff or unresolved leaf.')
