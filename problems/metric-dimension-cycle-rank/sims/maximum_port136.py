"""Exact certificates for deepest-port support; no search over omissions.
All input graphs have isolated ternary cotree triples and fixed binary/gate
marks. A selected triple is certified against every exact local candidate.
Unprocessed variables are allowed; full DRS tested when all are processed.
"""
from collections import defaultdict, Counter, deque
from itertools import chain
import random


def bfs(g,s):
    d=[-1]*len(g);d[s]=0;todo=deque([s])
    while todo:
        v=todo.popleft()
        for w in g[v]:
            if d[w]<0:d[w]=d[v]+1;todo.append(w)
    return d


def graph(par,ss):
    n=len(par);g=[[] for _ in range(n+len(ss))]
    for v,w in chain(((i,par[i]) for i in range(1,n)),((n+i,p) for i,a in enumerate(ss) for p in a)):
        g[v].append(w);g[w].append(v)
    return g


def bicon(g):
    n=len(g)
    for ban in range(n):
        start=0 if ban else 1;seen={start};todo=[start]
        while todo:
            for w in g[todo.pop()]:
                if w!=ban and w not in seen:seen.add(w);todo.append(w)
        if len(seen)!=n-1:return False
    return True


def certify(par,ss,gate):
    n=len(par);g=graph(par,ss);N=len(g)
    if not bicon(g):return None
    h=[0]*n
    for i in range(1,n):h[i]=1+h[par[i]]
    assert all(len(set(h[x] for x in a))==1 and len(set(a))==len(a) for a in ss)
    h += [h[a[0]]+1 for a in ss]
    assert h==bfs(g,0)
    fixed={0,gate};free={}
    for i,a in enumerate(ss):
        z=n+i
        if len(a)==2:fixed.add(z)
        else:free[z]=a
    assert gate<n and gate!=0
    cot=[a for b in ss for a in b[1:]]
    if len(cot)!=len(set(cot)) or gate in cot:return None
    ds=[bfs(g,i) for i in range(N)]
    def anc(x,j):
        while h[x]>j:x=par[x]
        return x
    def desc(x,u):return h[x]>=h[u] and anc(x,h[u])==u
    def lca(x,y):
        j=min(h[x],h[y]);x=anc(x,j);y=anc(y,j)
        while x!=y:x=par[x];y=par[y]
        return h[x]
    def distinguishes(s,x,y):return ds[s][x]-h[x]!=ds[s][y]-h[y]
    ports={};cands={};depths={};levels=defaultdict(list)
    for z,a in free.items():
        p,q,w=a;k=h[p];d=lca(q,w);e=max(lca(p,q),lca(p,w));D=max(d,e)
        ell=[]
        for v in a:
            good=[D]
            for j in range(D+1,k+1):
                u=anc(v,j)
                if any(s<n and desc(s,u) for s in fixed) or any(t!=z and any(desc(x,u) for x in b) for t,b in ((n+i,b) for i,b in enumerate(ss))):good.append(j)
            ell.append(max(good))
        L=max(ell);depths[z]=ell;ports[z]=(L,D,tuple(anc(x,L) for x in a))
        ordinary=[(anc(p,j),anc(v,j)) for v in (q,w) for j in range(D+1,k+1)]
        critical=[]
        for j in range(e+1,d+2):
            x=anc(p,j);u=anc(q,j-1);critical.append((x,u))
            critical.extend((x,y) for y in range(1,n) if par[y]==u and y!=x and y!=anc(q,j) and y!=anc(w,j))
        cands[z]=ordinary+critical
        if L>D:levels[L].append(z)
    selected={};stats=Counter()
    # Record support source for every chosen ordinary state or drop.
    support={}
    for L,zz in sorted(levels.items(),reverse=True):
        adj=defaultdict(list);ends={};pport={}
        for z in zz:
            _,_,(p,u,v)=ports[z];ends[z]=(u,v);pport[z]=p
            adj[u].append(z);adj[v].append(z)
        comp={};cv=[];ce=[]
        for u in adj:
            if u in comp:continue
            j=len(cv);vv=[u];comp[u]=j;ee=set()
            for a in vv:
                for z in adj[a]:
                    ee.add(z);b=next(b for b in ends[z] if b!=a)
                    if b not in comp:comp[b]=j;vv.append(b)
            cv.append(vv);ce.append(sorted(ee))
        marked={}
        for s in fixed|set(chain.from_iterable(selected.values())):
            if s<n and h[s]>=L:marked[anc(s,L)]=s
        solved=set()
        def put(z,tail):
            a=free[z];u,v=ends[z];head=v if tail==u else u
            s=a[2] if tail==u else a[1]
            assert tail in marked and depths[z][1 if tail==u else 2]==L
            selected[z]=(z,s);support[z]=(marked[tail],1 if tail==u else 2)
            marked[head]=s;stats['ordinary']+=1
        def flood(j):
            while True:
                pending=[z for z in ce[j] if z not in selected]
                if not pending:break
                z=next(z for z in pending if any(u in marked for u in ends[z]));u=next(u for u in ends[z] if u in marked)
                put(z,u)
            assert all(u in marked for u in cv[j]);solved.add(j)
        def drop(z):
            p,q,w=free[z];u,v=ends[z]
            selected[z]=(q,w);marked[u]=q;marked[v]=w;stats['drops']+=1
        for j,vv in enumerate(cv):
            if any(u in marked for u in vv):flood(j);stats['external_components']+=1;continue
            if len(ce[j])<len(vv):continue
            # Find a cycle by DFS path from one edge endpoint to the other
            # without that edge (parallel edges allowed).
            for z in ce[j]:
                u,v=ends[z];prev={v:None};todo=[v]
                for a in todo:
                    for t in adj[a]:
                        if t==z:continue
                        b=next(b for b in ends[t] if b!=a)
                        if b not in prev:prev[b]=(a,t);todo.append(b)
                if u not in prev:continue
                cycle=[(z,u)];x=u;path=[]
                while x!=v:
                    a,t=prev[x];path.append((t,a));x=a
                cycle+=path[::-1]
                # Install cycle heads before checking simultaneous supports.
                for t,a in cycle:
                    b=next(b for b in ends[t] if b!=a);q,w=free[t][1:];marked[b]=w if ends[t][0]==a else q
                for t,a in cycle:put(t,a)
                flood(j);stats['port_cycles']+=1;break
            else:raise AssertionError('no cycle')
        while True:
            progress=False
            for j in range(len(cv)):
                if j in solved:continue
                if any(u in marked for u in cv[j]):flood(j);progress=True;continue
                for z in ce[j]:
                    if pport[z] in marked:
                        drop(z);support[z]=(marked[pport[z]],0);assert depths[z][0]==L
                        flood(j);stats['drop_seed']+=1;progress=True;break
            if progress:continue
            # Pick one outgoing arc per unsolved component; if its walk
            # closes, seed every tree on the cycle simultaneously.
            arc={}
            for j in range(len(cv)):
                if j in solved:continue
                for z in ce[j]:
                    t=comp.get(pport[z])
                    if t is not None and t not in solved:arc[j]=(t,z);break
            cycle=None
            for j in arc:
                path=[];cur=j
                while cur in arc and cur not in path:path.append(cur);cur=arc[cur][0]
                if cur in path:cycle=path[path.index(cur):];break
            if cycle is None:break
            for j in cycle:drop(arc[j][1])
            for j in cycle:flood(j)
            for j in cycle:
                z=arc[j][1];support[z]=(marked[pport[z]],0);assert depths[z][0]==L
            stats['component_cycles']+=1;stats['cycle_components']+=len(cycle)
    marks=fixed|set(chain.from_iterable(selected.values()))
    for z,ms in selected.items():
        s,a=support[z];L,D,pp=ports[z];assert s in marks and desc(s,pp[a]);assert s not in {z,*free[z][1:]}
        assert all(any(distinguishes(t,x,y) for t in set(ms)|{s}) for x,y in cands[z]),(par,ss,gate,z,ms,s,cands[z])
    if len(selected)==len(free):
        assert len({tuple(ds[s][v]-h[v] for s in sorted(marks)) for v in range(N)})==N
        stats['full']+=1
    stats['graphs']+=1;stats['free']+=len(free);stats['certified']+=len(selected)
    return stats


def random_graph(rng):
    m=rng.randint(2,8);k=rng.randint(2,5);np=3*m;par=[-1];level=[0]
    for j in range(1,k+1):
        count=np if j==k else rng.randint(max(2,len(level)),min(np,max(2,len(level)*3)))
        nxt=[];aa=level+[rng.choice(level) for _ in range(count-len(level))];rng.shuffle(aa)
        for a in aa:nxt.append(len(par));par.append(a)
        level=nxt
    rng.shuffle(level);ss=[tuple(level[i:i+3]) for i in range(0,len(level),3)]
    return par,ss,rng.randrange(1,len(par))


def main():
    parallel=([-1,0,1,2,2,0,5,6,6,0,9,10,0,12,13,0],[(11,3,7),(14,4,8),(15,1)],15)
    dropcycle=([-1,0,0,0,0,0,1,1,2,3,3,4],[(9,6,8),(7,10,11),(5,1)],5)
    a=certify(*parallel);b=certify(*dropcycle)
    assert a and a['port_cycles']==1 and a['full']==1,a
    assert b and b['component_cycles']==1 and b['cycle_components']==2 and b['drops']==2 and b['full']==1,b
    print('parallel',dict(a));print('drop cycle',dict(b))
    rng=random.Random(136);tot=Counter()
    for _ in range(2000):
        c=certify(*random_graph(rng))
        if c:tot.update(c)
    assert tot['certified']>0 and tot['full']>0,tot
    print('random',dict(tot))


if __name__=='__main__':main()
