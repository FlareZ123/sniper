"""Compact exact rank/unrank of the directed-cactus pivot Gray code.
Input: local SCC directed-cycle blocks; arc multiplicities (including exit labels).
No enumerated state lists in the data structure. Python integers are unbounded.
"""
from dataclasses import dataclass
from math import prod


class Snake:
    def __init__(self,bounds,start=None,first_axis=None):
        self.bounds=tuple(bounds);k=len(bounds)
        self.start=tuple(h for l,h in bounds) if start is None else tuple(start)
        assert len(self.start)==k and all(x in (l,h) for x,(l,h) in zip(self.start,bounds))
        self.order=list(range(k))
        if first_axis is not None:
            assert bounds[first_axis][0]<bounds[first_axis][1]
            self.order.remove(first_axis);self.order.insert(0,first_axis)
        self.stride=[];p=1
        for i in self.order:
            self.stride.append(p);l,h=bounds[i];p*=h-l+1
        self.size=p
    def unrank(self,r):
        assert 0<=r<self.size
        x=list(self.start)
        for i,p in reversed(list(zip(self.order,self.stride))):
            d,r=divmod(r,p);l,h=self.bounds[i]
            x[i]=l+d if self.start[i]==l else h-d
            if d%2:r=p-1-r
        assert r==0
        return tuple(x)
    def rank(self,x):
        assert len(x)==len(self.bounds)
        r=0
        for i,p in zip(self.order,self.stride):
            l,h=self.bounds[i];assert l<=x[i]<=h
            d=x[i]-l if self.start[i]==l else h-x[i]
            r=d*p+(p-1-r if d%2 else r)
        return r


class Reverse:
    def __init__(self,src):self.src=src;self.size=src.size
    def unrank(self,r):return self.src.unrank(self.size-1-r)
    def rank(self,x):return self.size-1-self.src.rank(x)


class RectCycle:
    """The even rectangle cycle, indexed from the upper corner."""
    def __init__(self,bounds,e,d):
        self.e=e;self.h=bounds[e][1];self.b=self.h-bounds[e][0]+1
        assert self.b>=2 and self.b%2==0 and e!=d
        ix=[i for i in range(len(bounds)) if i!=e]
        self.Q=Snake([bounds[i] for i in ix],first_axis=ix.index(d))
        self.a=self.Q.size;assert self.a>=2
        self.size=self.a*self.b
    def unrank(self,r):
        assert 0<=r<self.size
        a,b=self.a,self.b
        if r<a:i,j=r,0
        elif r<a+(b-1)*(a-1):
            j,q=divmod(r-a,a-1);j+=1;i=a-1-q if j%2 else 1+q
        else:i,j=0,b-1-(r-a-(b-1)*(a-1))
        x=self.Q.unrank(i);return x[:self.e]+(self.h-j,)+x[self.e:]
    def rank(self,x):
        a,b=self.a,self.b;j=self.h-x[self.e];assert 0<=j<b
        i=self.Q.rank(x[:self.e]+x[self.e+1:])
        if not j:return i
        if not i:return a+(b-1)*(a-1)+(b-1-j)
        return a+(j-1)*(a-1)+(a-1-i if j%2 else i-1)


class OddCorner:
    """Odd-grid HP with just one selected corner coordinate reversed."""
    def __init__(self,bounds,start,d):
        self.d=d;self.l,self.h=bounds[d];self.a=self.h-self.l+1
        self.forward=start[d]==self.l
        assert self.a>=3 and self.a%2 and all((h-l+1)%2 for l,h in bounds)
        ix=[i for i in range(len(bounds)) if i!=d]
        self.Q=Snake([bounds[i] for i in ix],tuple(start[i] for i in ix))
        self.b=self.Q.size;self.size=self.a*self.b
    def unrank(self,r):
        assert 0<=r<self.size
        a,b=self.a,self.b
        if r<(a-2)*b:
            x,y=divmod(r,b)
            if x%2:y=b-1-y
        else:
            j,q=divmod(r-(a-2)*b,2);y=b-1-j;x=a-2+(1-q if j%2 else q)
        z=self.Q.unrank(y);v=self.l+x if self.forward else self.h-x
        return z[:self.d]+(v,)+z[self.d:]
    def rank(self,z):
        a,b=self.a,self.b;x=z[self.d]-self.l if self.forward else self.h-z[self.d];assert 0<=x<a
        y=self.Q.rank(z[:self.d]+z[self.d+1:])
        if x<a-2:return x*b+(b-1-y if x%2 else y)
        j=b-1-y;q=x-(a-2);return (a-2)*b+2*j+(1-q if j%2 else q)


class Prefix2D:
    def __init__(self,n,s,m,t):
        assert 1<=s<=n and 1<=t<=m
        self.parts=[];self.size=n*m;self.prefix=s*t
        if s==n and t==m:
            self.parts=[Snake([(0,n-1),(0,m-1)])]
        elif s==n:
            self.parts=[Reverse(Snake([(0,s-1),(0,t-1)],(0,t-1))),Snake([(0,n-1),(t,m-1)],(0,t))]
        elif t==m:
            self.parts=[Reverse(Snake([(0,s-1),(0,t-1)],(s-1,0))),Snake([(s,n-1),(0,m-1)],(s,0))]
        else:
            y=0 if (n-s)%2 else t-1
            self.parts=[Reverse(Snake([(0,s-1),(0,t-1)],(s-1,y))),Snake([(s,n-1),(0,t-1)],(s,y),first_axis=1 if t>1 else None),Snake([(0,n-1),(t,m-1)],(n-1,t))]
    def unrank(self,r):
        assert 0<=r<self.size
        for p in self.parts:
            if r<p.size:return p.unrank(r)
            r-=p.size
        raise AssertionError
    def rank(self,x):
        r=0
        for p in self.parts:
            q=p.src if isinstance(p,Reverse) else p
            if all(l<=v<=h for v,(l,h) in zip(x,q.bounds)):return r+p.rank(x)
            r+=p.size
        raise AssertionError


class PrefixProduct:
    def __init__(self,ns,bs):
        self.parts=[];N=B=1
        for n,b in zip(ns,bs):
            p=Prefix2D(N,B,n,b);self.parts.append(p);N*=n;B*=b
        self.size=N;self.prefix=B
    def unrank(self,r):
        assert 0<=r<self.size
        x=[]
        for p in reversed(self.parts):r,j=p.unrank(r);x.append(j)
        assert r==0
        return tuple(reversed(x))
    def rank(self,x):
        assert len(x)==len(self.parts)
        r=0
        for p,j in zip(self.parts,x):r=p.rank((r,j))
        return r


@dataclass(frozen=True)
class Segment:
    row:int
    src:object
    start:int
    step:int
    length:int
    def unrank(self,r):
        assert 0<=r<self.length
        return self.src.unrank((self.start+self.step*r)%self.src.size)
    def offset(self,x):
        return ((self.src.rank(x)-self.start)*self.step)%self.src.size
    def slice(self,l,r):
        assert 0<=l<r<=self.length
        return Segment(self.row,self.src,(self.start+self.step*l)%self.src.size,self.step,r-l)


def fullsegment(i,src):return Segment(i,src,0,1,src.size)


def splice(segments,old,new,cycle,top,d):
    near=top[:d]+(top[d]-1,)+top[d+1:]
    for q,s in enumerate(segments):
        if s.row!=old:continue
        a=s.offset(top);b=s.offset(near)
        if max(a,b)>=s.length or abs(a-b)!=1:continue
        if a<b:x,y=top,near
        else:x,y=near,top;a,b=b,a
        assert b==a+1
        j=cycle.rank(x);k=cycle.rank(y);n=cycle.size
        if k==(j+1)%n:delta=-1
        else:assert k==(j-1)%n;delta=1
        inserted=Segment(new,cycle,j,delta,n)
        segments[q:q+1]=[s.slice(0,b),inserted,s.slice(b,s.length)]
        return
    raise AssertionError('missing splice edge')


def active_segments(ns,bs):
    """O(k) segments, each with a compact grid order, of the restricted rows."""
    k=len(ns);top=tuple(n-1 for n in ns)
    if k==0:return []
    assert all(1<=b<n for n,b in zip(ns,bs))
    gs=[n-b for n,b in zip(ns,bs)]
    boxes=[[(bs[j] if j==i else 0,ns[j]-1) for j in range(k)] for i in range(k)]
    if k==1:return [fullsegment(0,Snake(boxes[0]))]
    if k==2 and 1 in gs:
        i=gs.index(1);j=1-i;start=list(top);start[j]=0
        return [fullsegment(i,Snake(boxes[i],start)),fullsegment(j,Snake(boxes[j],top))]
    if k==2 and any(prod(h-l+1 for l,h in B)%2==0 for B in boxes):
        j=next(j for j,B in enumerate(boxes) if prod(h-l+1 for l,h in B)%2==0);i=1-j
        p=[fullsegment(i,Snake(boxes[i],top,first_axis=0))]
        e=next(t for t,(l,h) in enumerate(boxes[j]) if (h-l+1)%2==0)
        splice(p,i,j,RectCycle(boxes[j],e,1-e),top,0);return p
    if any(n%2==0 for n in ns):
        assert k>=3
        e=next(i for i,n in enumerate(ns) if n%2==0)
        pending=[i for i in range(k) if i!=e]
        d=next(i for i in range(k) if i not in (e,pending[0]))
        p=[fullsegment(e,Snake(boxes[e],top,first_axis=d))];old=e
        for t,i in enumerate(pending):
            nxt=pending[t+1] if t+1<len(pending) else None
            b=e if d!=e else next(j for j in range(k) if j not in (e,i,nxt))
            splice(p,old,i,RectCycle(boxes[i],e,b if d==e else d),top,d);old=i;d=b
        return p
    odd=[i for i,g in enumerate(gs) if g%2];even=[i for i,g in enumerate(gs) if not g%2]
    if len(odd)>=2:
        i,j=odd[:2];start=list(top);start[j]=0
        p=[fullsegment(i,OddCorner(boxes[i],start,j))];assert p[-1].unrank(p[-1].length-1)==top
        current=top
        for j in odd[1:]:
            p.append(fullsegment(j,OddCorner(boxes[j],current,i)));current=p[-1].unrank(p[-1].length-1)
        old=i
    else:
        old=odd[0] if odd else even.pop(0);p=[fullsegment(old,Snake(boxes[old],top))]
    if even:
        s=next(s for s in p if s.row==old);r=s.offset(top)
        near=s.unrank(r-1 if r else r+1);d=next(j for j in range(k) if near[j]!=top[j])
        for i in even:
            b=i if d!=i else next(j for j in range(k) if j!=i)
            splice(p,old,i,RectCycle(boxes[i],i,b if d==i else d),top,d);old=i;d=b
    return p


class ActiveRows:
    def __init__(self,ns,bs,multiplicity):
        self.segments=active_segments(ns,bs);self.m=tuple(multiplicity)
        self.base_size=sum(s.length for s in self.segments)
        self.size=sum(s.length*self.m[s.row] for s in self.segments)
    def select(self,r):
        """Return row, factor ranks, original ordinal, offset in weighted block."""
        assert 0<=r<self.size
        j=0
        for s in self.segments:
            m=self.m[s.row];w=s.length*m
            if r<w:
                q,c=divmod(r,m);return s.row,s.unrank(q),j+q,c
            r-=w;j+=s.length
        raise AssertionError
    def locate(self,row,x):
        """Return original ordinal and preceding weight."""
        j=w=0
        for s in self.segments:
            m=self.m[s.row]
            if s.row==row:
                q=s.offset(x)
                if q<s.length:return j+q,w+q*m
            j+=s.length;w+=s.length*m
        raise AssertionError('no row state')


class RestrictedRows:
    def __init__(self,ns,bs,m):
        self.k=len(ns);self.m=tuple(m)
        self.active=[i for i in range(self.k) if bs[i]<ns[i]]
        self.inactive=[i for i in range(self.k) if bs[i]==ns[i]]
        self.row=ActiveRows([ns[i] for i in self.active],[bs[i] for i in self.active],[m[i] for i in self.active])
        self.outer=Snake([(0,ns[i]-1) for i in self.inactive])
        self.base_size=self.row.base_size*self.outer.size
        self.size=self.row.size*self.outer.size
    def select(self,r):
        assert 0<=r<self.size
        W,N=self.row.size,self.row.base_size;t,q=divmod(r,W)
        a,x,j,c=self.row.select(W-1-q if t%2 else q);i=self.active[a]
        if t%2:j=N-1-j;c=self.m[i]-1-c
        y=self.outer.unrank(t);z=[0]*self.k
        for b,v in zip(self.active,x):z[b]=v
        for b,v in zip(self.inactive,y):z[b]=v
        return i,tuple(z),t*N+j,c
    def locate(self,row,x):
        W,N=self.row.size,self.row.base_size
        t=self.outer.rank(tuple(x[i] for i in self.inactive))
        j,q=self.row.locate(self.active.index(row),tuple(x[i] for i in self.active))
        if t%2:j=N-1-j;q=W-q-self.m[row]
        return t*N+j,t*W+q


class VertexRows:
    """Weighted row order: parallel copies alternate by unexpanded ordinal parity."""
    def __init__(self,ns,bs,parent_m,exit_m,child_m):
        self.ns=tuple(ns);self.box_size=prod(ns)
        assert parent_m>0 and exit_m>=0 and all(m>0 for m in child_m)
        self.m={-1:parent_m,-2:exit_m,**dict(enumerate(child_m))}
        self.restricted=RestrictedRows(ns,bs,child_m);self.full=[]
        bounds=[(0,n-1) for n in ns]
        if self.restricted.size:
            start=self.restricted.select(0)[1]
        else:start=None
        if exit_m:
            q=Reverse(Snake(bounds,start)) if start is not None else Snake(bounds)
            self.full.append((-2,q));start=q.unrank(0)
        q=Reverse(Snake(bounds,start)) if start is not None else Snake(bounds)
        self.full.insert(0,(-1,q))
        self.prefix=self.box_size*parent_m
        self.base_size=sum(q.size for i,q in self.full)+self.restricted.base_size
        self.size=sum(q.size*self.m[i] for i,q in self.full)+self.restricted.size
        assert self.size==self.box_size*(parent_m+exit_m)+sum(self.box_size//n*(n-b)*m for n,b,m in zip(ns,bs,child_m))
    def unrank(self,r):
        assert 0<=r<self.size
        j=0
        for i,p in self.full:
            m=self.m[i];w=p.size*m
            if r<w:
                q,c=divmod(r,m);return i,p.unrank(q),m-1-c if (j+q)%2 else c
            r-=w;j+=p.size
        i,x,q,c=self.restricted.select(r);m=self.m[i]
        return i,x,m-1-c if (j+q)%2 else c
    def rank(self,i,x,c):
        m=self.m[i];assert 0<=c<m
        j=w=0
        for a,p in self.full:
            if i==a:
                q=p.rank(x);return w+q*m+(m-1-c if (j+q)%2 else c)
            j+=p.size;w+=p.size*self.m[a]
        q,z=self.restricted.locate(i,x)
        return w+z+(m-1-c if (j+q)%2 else c)


class BlockOrder:
    def __init__(self,children):
        self.children=tuple(children)
        self.order=PrefixProduct([v.size for v in children],[v.prefix for v in children])
        self.size=self.order.size;self.prefix=self.order.prefix
    def unrank_into(self,r,out):
        for v,q in zip(self.children,self.order.unrank(r)):v.unrank_into(q,out)
    def rank(self,state):return self.order.rank(tuple(v.rank(state) for v in self.children))


class VertexOrder:
    def __init__(self,v,children,labels):
        self.v=v;self.children=tuple(children);self.labels=labels
        self.order=VertexRows([b.size for b in children],[b.prefix for b in children],len(labels[-1]),len(labels.get(-2,())),[len(labels[i]) for i in range(len(children))])
        self.size=self.order.size;self.prefix=self.order.prefix
        self.inverse={label:(i,j) for i,L in labels.items() for j,label in enumerate(L)}
        assert len(self.inverse)==sum(map(len,labels.values()))
    def unrank_into(self,r,out):
        i,x,c=self.order.unrank(r);out[self.v]=self.labels[i][c]
        for b,q in zip(self.children,x):b.unrank_into(q,out)
    def rank(self,state):
        i,c=self.inverse[state[self.v]]
        return self.order.rank(i,tuple(b.rank(state) for b in self.children),c)


class CactusSCC:
    """Blocks: ordered directed cycles (bridges length 2).
    exit_labels[v]: sequence of distinct arc labels for v's exits.
    arc_labels[v,w]: sequence of distinct arc labels for parallel v->w arcs.
    All labels at a vertex must be distinct; arbitrary hashable labels allowed.
    """
    def __init__(self,blocks,exit_labels,arc_labels=None,root=None):
        self.blocks=[tuple(B) for B in blocks]
        vertices=set().union(*map(set,blocks)) if blocks else set(exit_labels)
        assert vertices and any(exit_labels.get(v) for v in vertices)
        self.vertices=vertices
        inc={v:[] for v in vertices};suc={}
        if arc_labels is None:arc_labels={(v,B[(j+1)%len(B)]):((B[(j+1)%len(B)],0),) for B in blocks for j,v in enumerate(B)}
        for i,B in enumerate(blocks):
            assert len(B)>=2 and len(set(B))==len(B)
            for j,v in enumerate(B):inc[v].append(i);suc[v,i]=B[(j+1)%len(B)]
        assert sum(map(len,blocks))==len(vertices)+len(blocks)-1
        vertex_order=dict.fromkeys(v for B in blocks for v in B) if blocks else exit_labels
        self.root=next(v for v in vertex_order if exit_labels.get(v)) if root is None else root
        assert exit_labels.get(self.root)
        Vparent={self.root:None};Bparent={};order=[];stack=[(0,self.root)]
        while stack:
            kind,i=stack.pop();order.append((kind,i))
            if kind==0:
                for b in inc[i]:
                    if b==Vparent[i]:continue
                    assert b not in Bparent;Bparent[b]=i;stack.append((1,b))
            else:
                for v in blocks[i]:
                    if v==Bparent[i]:continue
                    assert v not in Vparent;Vparent[v]=i;stack.append((0,v))
        assert set(Vparent)==vertices and len(Bparent)==len(blocks)
        vs={};bs={}
        for kind,i in reversed(order):
            if kind==1:
                bs[i]=BlockOrder([vs[v] for v in blocks[i] if v!=Bparent[i]])
            else:
                p=Vparent[i];cs=[b for b in inc[i] if b!=p]
                labels={j:tuple(arc_labels[i,suc[i,b]]) for j,b in enumerate(cs)}
                labels[-1]=tuple(exit_labels[i] if p is None else arc_labels[i,suc[i,p]])
                if p is not None and exit_labels.get(i):labels[-2]=tuple(exit_labels[i])
                vs[i]=VertexOrder(i,[bs[b] for b in cs],labels)
        self.tree=vs[self.root];self.postorder=[vs[i] if k==0 else bs[i] for k,i in reversed(order)]
        self.size=self.tree.size
    def unrank(self,r):
        assert 0<=r<self.size
        state={};stack=[(self.tree,r)]
        while stack:
            node,q=stack.pop()
            if isinstance(node,VertexOrder):
                i,x,c=node.order.unrank(q);state[node.v]=node.labels[i][c]
            else:x=node.order.unrank(q)
            stack.extend(zip(node.children,x))
        return state
    def rank(self,state):
        assert set(state)==self.vertices
        ranks={}
        for node in self.postorder:
            x=tuple(ranks[c] for c in node.children)
            if isinstance(node,VertexOrder):
                i,c=node.inverse[state[node.v]];ranks[node]=node.order.rank(i,x,c)
            else:ranks[node]=node.order.rank(x)
        return ranks[self.tree]
    def __iter__(self):
        for r in range(self.size):yield self.unrank(r)


class SCCProduct:
    """Snake product of already-decomposed SCCs with disjoint vertex sets."""
    def __init__(self,components):
        self.components=tuple(components);self.order=Snake([(0,C.size-1) for C in components]);self.size=self.order.size
    def unrank(self,r):
        state={}
        for C,q in zip(self.components,self.order.unrank(r)):
            x=C.unrank(q);assert not(state.keys()&x.keys());state.update(x)
        return state
    def rank(self,state):
        return self.order.rank(tuple(C.rank({v:state[v] for v in C.vertices}) for C in self.components))


def directed_cycle_blocks(vertices,internal):
    """Linear DFS recognition/decomposition on the promised directed cactus class."""
    if len(vertices)==1:return []
    adj={v:{} for v in vertices}
    for u,v in internal:adj[u][v]=None;adj[v][u]=None
    root=next(iter(vertices));parent={root:None};depth={root:0};stack=[(root,iter(adj[root]))]
    used=set();blocks=[]
    while stack:
        u,it=stack[-1]
        v=next(it,None)
        if v is None:
            stack.pop();continue
        if v==parent[u]:continue
        if v not in parent:
            parent[v]=u;depth[v]=depth[u]+1;stack.append((v,iter(adj[v])));continue
        if depth[v]>=depth[u]:continue
        # Each back edge closes a fundamental cycle along the ancestor chain.
        C=[u];w=u
        while w!=v:
            if w in used:raise ValueError('support is not a cactus')
            used.add(w);w=parent[w]
            if w is None:raise ValueError('not an ancestor')
            C.append(w)
        if len(C)<3:raise ValueError('bad support cycle')
        def oriented(D):
            return all((a,b) in internal and (b,a) not in internal for a,b in zip(D,D[1:]+D[:1]))
        if not oriented(C):C.reverse()
        if not oriented(C):raise ValueError('cycle block is not a directed simple cycle')
        blocks.append(C)
    if len(parent)!=len(vertices):raise ValueError('disconnected SCC support')
    for u,v in parent.items():
        if v is not None and u not in used:
            if (u,v) not in internal or (v,u) not in internal:raise ValueError('bridge is not bidirected')
            blocks.append([u,v])
    if sum(map(len,blocks))!=len(vertices)+len(blocks)-1:raise ValueError('support blocks do not form a tree')
    return blocks


def sccs(vertices,out,rev):
    seen=set();finish=[]
    for v in vertices:
        if v in seen:continue
        seen.add(v);stack=[(v,iter(out[v]))]
        while stack:
            u,it=stack[-1]
            w=next(it,None)
            if w is None:stack.pop();finish.append(u);continue
            if w not in seen:seen.add(w);stack.append((w,iter(out[w])))
    comp={};groups=[]
    for v in reversed(finish):
        if v in comp:continue
        i=len(groups);comp[v]=i;Q=[v]
        for u in Q:
            for w in rev[u]:
                if w not in comp:comp[w]=i;Q.append(w)
        groups.append(tuple(Q))
    return comp,groups


class CactusCode:
    """Rooted digraph interface. arcs are (source,target,label) triples.
    Vertices and labels are hashable; None is reserved as DFS sentinel.
    Labels must be distinct at each source. Outgoing root arcs and loops discarded.
    Reject non-reachable vertices or SCC blocks outside the stated class.
    """
    def __init__(self,vertices,arcs,root):
        V=tuple(dict.fromkeys(vertices));Vset=set(V)
        if root not in Vset or None in Vset:raise ValueError('bad vertex set')
        out={v:{} for v in V};rev={v:{} for v in V};labels={v:set() for v in V};A=[]
        for u,v,a in arcs:
            if u not in Vset or v not in Vset:raise ValueError('unknown endpoint')
            if u==root or u==v:continue
            if a in labels[u]:raise ValueError('duplicate label at source')
            labels[u].add(a);out[u][v]=None;rev[v][u]=None;A.append((u,v,a))
        Q=[root];seen={root}
        for v in Q:
            for u in rev[v]:
                if u not in seen:seen.add(u);Q.append(u)
        if seen!=Vset:raise ValueError('not all vertices reach root')
        comp,groups=sccs(V,out,rev);rc=comp[root]
        internal=[{} for _ in groups];exits=[{} for _ in groups]
        for u,v,a in A:
            i=comp[u]
            if i==comp[v]:internal[i].setdefault((u,v),[]).append(a)
            else:exits[i].setdefault(u,[]).append(a)
        C=[]
        for i,S in enumerate(groups):
            if i==rc:continue
            B=directed_cycle_blocks(S,internal[i]);C.append(CactusSCC(B,exits[i],internal[i]))
        self.product=SCCProduct(C);self.size=self.product.size;self.vertices=Vset-{root}
    def unrank(self,r):return self.product.unrank(r)
    def rank(self,state):
        assert set(state)==self.vertices
        return self.product.rank(state)
    def __iter__(self):
        for r in range(self.size):yield self.unrank(r)


def diagnostic():
    """Independent literal and weighted replay; huge-state random access stress."""
    from itertools import product
    import random
    import cactus_gray_agent24 as explicit
    rng=random.Random(241204);cases=states=0
    for t in range(600):
        k=rng.randrange(0,6);ns=[rng.randrange(1,6) for _ in range(k)];bs=[rng.randrange(1,n+1) for n in ns]
        pm=rng.randrange(1,5);em=rng.randrange(0,5);cm=[rng.randrange(1,5) for _ in range(k)]
        p,s=explicit.vertex_rows(ns,bs,bool(em));m={-1:pm,-2:em,**dict(enumerate(cm))}
        if sum(m[i] for i,x in p)>25000:continue
        z=VertexRows(ns,bs,pm,em,cm);assert z.prefix==s*pm
        last=None;q=0
        for j,(i,x) in enumerate(p):
            for copy in (range(m[i]) if j%2==0 else range(m[i]-1,-1,-1)):
                w=(i,x,copy);assert z.unrank(q)==w and z.rank(*w)==q
                if last is not None:
                    a,y,b=last
                    assert (x==y and (i!=a or copy!=b)) or (i==a and copy==b and explicit.grid_adj(x,y))
                last=w;q+=1
        assert q==z.size;cases+=1;states+=q
    print('weighted abstract',cases,states,'PASS',flush=True)
    def valid(state,targets):
        # Independent literal parent-chain oracle, memoizing chains known to reach 0.
        done={0}
        for v in state:
            seen=set()
            while v not in done:
                if v in seen:return False
                seen.add(v);v=targets[v,state[v]]
            done.update(seen)
        return True
    def adjacent(a,b):return sum(a[v]!=b[v] for v in a)==1
    def instance(V,A):
        opts={v:[] for v in V if v!=0};targets={}
        for u,v,a in A:
            if u==0 or u==v:continue
            opts[u].append(a);targets[u,a]=v
        return opts,targets
    cases=states=raw=multi=0
    for t in range(900):
        V=[0];A=[];offset=0;nc=rng.randrange(1,4)
        for i in range(nc):
            B,E=explicit.make_cactus(rng,rng.randrange(0,4));U=sorted(set().union(*map(set,B)) if B else E)
            before=V[:];V.extend(v+offset for v in U)
            for C in B:
                for j,u in enumerate(C):
                    v=C[(j+1)%len(C)]
                    for c in range(1+rng.randrange(2)):A.append((u+offset,v+offset,(v+offset,c)))
            for u in E:
                v=rng.choice(before)
                for c in range(1+rng.randrange(3)):A.append((u+offset,v,(v,c)))
            offset=max(V)
        # Ignored arcs exercise root-outgoing and loop deletion.
        A.extend((v,v,('loop',v)) for v in V)
        if len(V)>1:A.append((0,V[-1],('root-out',0)))
        opts,targets=instance(V,A);n=prod(map(len,opts.values()))
        if n>30000:continue
        order=list(opts);expected={x for x in product(*(opts[v] for v in order)) if valid(dict(zip(order,x)),targets)}
        z=CactusCode(V,A,0);assert z.size==len(expected);last=None;seen=set()
        for r,state in enumerate(z):
            assert z.rank(state)==r and valid(state,targets)
            key=tuple(state[v] for v in order);assert key not in seen;seen.add(key)
            if last is not None:assert adjacent(last,state)
            last=state
        assert seen==expected;cases+=1;states+=z.size;raw+=n;multi+=nc>1
    print('literal labelled DAG of SCCs',cases,states,raw,'multiple SCCs',multi,'PASS',flush=True)
    def stress(V,A,queries):
        z=CactusCode(V,A,0);opts,targets=instance(V,A)
        for r in [0,z.size-1]+[rng.randrange(z.size) for _ in range(queries)]:
            s=z.unrank(r);assert z.rank(s)==r and valid(s,targets)
            if r+1<z.size:assert adjacent(s,z.unrank(r+1))
        return len(V)-1,z.size.bit_length(),queries+2
    # Wide incidence tree: 120 child cycles, every child factor length 25,
    # forbidden prefix 9, so there are many even suffix rows to splice.
    V=list(range(242));A=[(1,0,(0,0))]
    for i in range(120):
        u,v=2*i+2,2*i+3
        for a,b in ((1,u),(u,v),(v,1)):
            for c in range(3):A.append((a,b,(b,c)))
        for a in (u,v):
            for c in range(2):A.append((a,0,(0,c)))
    print('huge wide',stress(V,A,100),'PASS',flush=True)
    # Deep incidence tree: exercises iterative tree construction and queries.
    V=list(range(1201));A=[]
    for i in range(1,1200):A.extend([(i,i+1,(i+1,0)),(i+1,i,(i,0))])
    for i in range(1,1201):
        if i%3==1:A.append((i,0,(0,0)))
    print('huge deep',stress(V,A,40),'PASS',flush=True)
    z=CactusCode([0],[],0);assert z.size==1 and z.unrank(0)=={} and z.rank({})==0
    for V,A in [([0,1],[]),([0,1,2,3],[(1,2,0),(2,3,0),(3,1,0),(2,1,1),(1,0,1)]),([0,1,2,3,4],[(u,v,v) for u in range(1,5) for v in range(1,5) if u!=v]+[(1,0,0)])]:
        try:CactusCode(V,A,0)
        except (ValueError,AssertionError):pass
        else:raise AssertionError('outside class accepted')
    print('root-only and recognition checks PASS',flush=True)


if __name__=='__main__':diagnostic()
