#!/usr/bin/env python3
"""Physical certificates for bipartite degree-six mixed-graph reduction.
All vertices are unique integer IDs in a topological order; an edge is (tail,head,fixed,selected).
No graph package required. This is an exact diagnostic, not a premise replacing the analytic proof.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
import random

@dataclass(frozen=True)
class Edge:
    u:int
    v:int
    fixed:bool
    selected:bool

class Graph:
    def __init__(self):
        self.color=[]; self.source=[]; self.edges=[]; self.reserved={}
    def vertex(self, color, source=False):
        v=len(self.color); self.color.append(color); self.source.append(source); return v
    def edge(self,u,v,fixed,selected):
        self.edges.append(Edge(u,v,fixed,selected))
    def degree(self,v):
        return sum(e.u==v or e.v==v for e in self.edges)
    def spare(self,v):
        return 6-self.degree(v)-self.reserved.get(v,0)
    def verify(self,root,*,local_order=True,residual_connected=True):
        n=len(self.color)
        seen=set(); deg=[0]*n; fi=[0]*n; indeg=[0]*n
        und=[[] for _ in range(n)]; adj=[[] for _ in range(n)]
        tree=[[] for _ in range(n)]; res=[[] for _ in range(n)]
        for e in self.edges:
            u,v=e.u,e.v
            assert 0<=u<n and 0<=v<n and u!=v
            assert (min(u,v),max(u,v)) not in seen; seen.add((min(u,v),max(u,v)))
            assert self.color[u]!=self.color[v]
            deg[u]+=1;deg[v]+=1;adj[u].append(v);indeg[v]+=1
            if local_order: assert u<v
            if e.fixed:
                assert self.source[u] and not self.source[v];fi[v]+=1
            else: und[u].append(v);und[v].append(u)
            if e.selected: tree[u].append(v)
            else: res[u].append(v);res[v].append(u)
        assert all(deg[v]+self.reserved.get(v,0)<=6 for v in range(n))
        assert max(fi,default=0)<=2
        for comp in components(und):
            assert len(comp)<=3 and sum(len(und[v]) for v in comp)==2*(len(comp)-1)
        tin=[0]*n
        for a in tree:
            for v in a: tin[v]+=1
        assert tin==[int(v!=root) for v in range(n)]
        assert len(reach(tree,root))==n
        if residual_connected: assert len(reach(res,root))==n
        q=deque(v for v in range(n) if indeg[v]==0); k=0
        while q:
            v=q.popleft();k+=1
            for u in adj[v]:
                indeg[u]-=1
                if indeg[u]==0:q.append(u)
        assert k==n
        return sum(1 for _ in components(res))

def reach(adj,r):
    seen={r};stack=[r]
    while stack:
        v=stack.pop()
        for w in adj[v]:
            if w not in seen:seen.add(w);stack.append(w)
    return seen

def components(adj):
    unseen=set(range(len(adj)))
    while unseen:
        r=min(unseen);s=reach(adj,r);yield s;unseen-=s

def ext(g,p,q):
    """Two-copy bipartite extension. p[c],q[c] have color c, spare >=2,>=1."""
    for c in (0,1):
        assert p[c]!=q[c] and g.source[p[c]] and g.source[q[c]]
        assert g.color[p[c]]==g.color[q[c]]==c
        assert g.spare(p[c])>=2 and g.spare(q[c])>=1
    a,w,h,y,b,d=([g.vertex(1-c if k in (0,2,4,5) else c,k in (1,3)) for c in (0,1)] for k in range(6))
    for c in (0,1):
        for u,v,sel in [(p[c],a[c],1),(q[c],a[c],0),(p[c],h[c],0),(w[c],h[c],1),(w[c],b[c],0),(y[c],b[c],1),(w[c],d[c],1),(y[c],d[c],0)]:
            g.edge(u,v,True,bool(sel))
        for u,v,sel in [(a[c],w[c],1),(h[c],y[c],1),(a[c],b[1-c],0),(h[c],d[1-c],0)]:
            g.edge(u,v,False,bool(sel))
    assert all(g.spare(y[c])==3 and g.spare(w[c])==2 for c in (0,1))
    return y,w

def bridge(g,r0,r1,s0,s1):
    """Two new sinks, chosen fixed parents s0,s1, residual path r0--K1--K0--r1."""
    assert r0!=s0 and r1!=s1
    assert all(g.source[v] and g.color[v]==c and g.spare(v)>=1 for c,vs in enumerate(((r0,s0),(r1,s1))) for v in vs)
    a=g.vertex(1);b=g.vertex(0)
    for u,v,sel in [(r0,a,0),(s0,a,1),(r1,b,0),(s1,b,1)]:g.edge(u,v,True,bool(sel))
    g.edge(a,b,False,False)

def seed():
    g=Graph()
    p,a,z,c,w,y,d,t,b,e=[g.vertex(col,src) for col,src in [(0,1),(1,0),(0,1),(1,0),(0,1),(1,1),(0,0),(1,1),(0,0),(1,0)]]
    g.reserved[p]=2
    for u,v,sel in [(p,a,1),(p,c,1),(p,e,0),(z,c,0),(y,d,1),(y,b,1),(t,b,0),(w,e,1)]:g.edge(u,v,True,bool(sel))
    for u,v,sel in [(a,z,1),(a,b,0),(c,w,1),(w,y,1),(d,t,1),(d,e,0)]:g.edge(u,v,False,bool(sel))
    assert g.verify(p,residual_connected=False)==5
    Y1,W1=ext(g,[z,t],[p,y]); assert g.verify(p,residual_connected=False)==5
    Y2,W2=ext(g,Y1,W1);assert g.verify(p,residual_connected=False)==5
    Y3,W3=ext(g,Y2,W2);assert g.verify(p,residual_connected=False)==5
    # Residual component chain P--W--Z--A--Y; selected parents arbitrary older sources of matching color.
    for j,args in enumerate([(w,W1[1],z,t),(w,Y1[1],W1[0],y),(z,t,w,Y2[1]),(Y1[0],y,Y2[0],W2[1])]):
        bridge(g,*args);assert g.verify(p,residual_connected=False)==4-j
    g.verify(p)
    assert len(g.color)==54 and len(g.edges)==106
    return g,p,Y3,W3

def factory(l0,l1):
    """Get l0,l1 resource pairs of colors 0 and 1, each source reserved for one arc."""
    assert l0>=0 and l1>=0
    g,p,Y,W=seed(); pairs=[[],[]]
    for j in range(max(l0,l1)):
        oldY,oldW=Y,W;Y,W=ext(g,Y,W)
        for c,l in enumerate((l0,l1)):
            if j<l:
                assert g.spare(oldY[c])==g.spare(oldW[c])==1
                pairs[c].append((oldY[c],oldW[c]))
    g.verify(p)
    return g,p,pairs

def port(g,pair):
    a,b=pair; assert a!=b and g.color[a]==g.color[b] and g.spare(a)>=1 and g.spare(b)>=1
    v=g.vertex(1-g.color[a]);g.edge(a,v,True,True);g.edge(b,v,True,False);return v

def paste(g,h):
    off=len(g.color);g.color.extend(h.color);g.source.extend(h.source)
    g.edges.extend(Edge(e.u+off,e.v+off,e.fixed,e.selected) for e in h.edges)
    g.reserved.update({v+off:r for v,r in h.reserved.items()})
    return off

def add_interface(g,u,v,selected,rev=False):
    # Consume an explicitly reserved root incidence if any.
    for x in (u,v):
        if g.reserved.get(x,0):g.reserved[x]-=1
    if rev:u,v=v,u
    g.edge(u,v,False,selected)

def fiber(g,k,nout,entry):
    """One original-vertex fiber; returned terminal and output IDs, canonical local entry."""
    assert k>=0 and nout>=0 and (entry==0 if k==0 else 0<=entry<k)
    ps=[];bs=[];ds=[];es=[];pair0=[];ports=[]
    for i in range(max(1,k)):
        a=(2 if k>=2 else 0)+(nout if i==0 else 0)
        h,p,pairs=factory(a,int(k>=2))
        offset=paste(g,h);ps.append(p+offset)
        pair0.append([(u+offset,v+offset) for u,v in pairs[0]])
        if k>=2:es.append(port(g,tuple(v+offset for v in pairs[1][0])))
        if i==0:
            for q in pair0[0][2 if k>=2 else 0:]:ports.append(port(g,q))
    if k>=2:
        for i in range(k):
            b=g.vertex(1);bs.append(b)
            u,v=pair0[i][0];g.edge(u,b,True,True);g.edge(v,b,True,False)
            j=(i+1)%k;reverse=(j==entry)
            add_interface(g,b,ps[j],not reverse,reverse)
            d=g.vertex(1);ds.append(d)
            g.edge(pair0[i][1][0],d,True,False)
            g.edge(pair0[j][1][1],d,True,False)
            g.edge(es[i],d,False,True)
    return ps,ports,ps[entry]

def lift(n,arcs,sel,root=0):
    # Verify source witness exactly, including parallel or antiparallel arcs.
    selected=set(sel);incoming=[[] for _ in range(n)];outgoing=[[] for _ in range(n)]
    T=[[] for _ in range(n)];R=[[] for _ in range(n)]
    for i,(u,v) in enumerate(arcs):
        assert u!=v;incoming[v].append(i);outgoing[u].append(i)
        if i in selected:T[u].append(v)
        else:R[u].append(v);R[v].append(u)
    assert not incoming[root]
    assert all(sum(i in selected for i in incoming[v])==int(v!=root) for v in range(n))
    assert len(reach(T,root))==n and len(reach(R,root))==n
    g=Graph();inputs={};outputs={};r=None
    for v in range(n):
        k=len(incoming[v]);entry=next((j for j,i in enumerate(incoming[v]) if i in selected),0)
        ps,ports,p=fiber(g,k,len(outgoing[v]),entry)
        if v==root:r=p
        inputs.update(zip(incoming[v],ps));outputs.update(zip(outgoing[v],ports))
    for i in range(len(arcs)):
        add_interface(g,outputs[i],inputs[i],i in selected,i not in selected)
    assert r is not None
    assert all(e.v!=r for e in g.edges)
    g.verify(r,local_order=False)
    return len(g.color),len(g.edges)

def run():
    g,p,Y,W=seed(); print('seed',len(g.color),len(g.edges),'root internal degree',g.degree(p),'spares',[(g.spare(Y[c]),g.spare(W[c])) for c in (0,1)])
    count=0;max_n=0
    for a in range(11):
        for b in range(11):
            h,r,pairs=factory(a,b)
            for Q in pairs:
                for pair in Q:port(h,pair)
            h.verify(r);count+=1
    print('factory port count pairs:',count)
    count=0
    for k in range(21):
        for j in range(max(1,k)):
            h=Graph();ps,ports,r=fiber(h,k,7,j)
            h.verify(r,local_order=False)
            count+=1
    print('local entry choices:',count)
    rng=random.Random(4086403);count=0
    for n in range(1,13):
        for _ in range(8):
            # Two independent forward trees guarantee a root-source YES input, plus random extras.
            A=[(rng.randrange(v),v) for v in range(1,n)]
            A += [(rng.randrange(v),v) for v in range(1,n)]
            A += [(u,v) for _ in range(n*2) if n>1 for v in [rng.randrange(1,n)] for u in [rng.randrange(n)] if u!=v]
            nn,mm=lift(n,A,range(n-1));count+=1;max_n=max(max_n,nn)
    print('global positive lifts:',count,'largest vertex count:',max_n)
    print('PASS: simple, bipartite, fixed height<=1/indegree<=2, degree<=6, E=P1/P2/P3, arborescence, residual connectivity, acyclicity, forced root')

if __name__=='__main__':run()
