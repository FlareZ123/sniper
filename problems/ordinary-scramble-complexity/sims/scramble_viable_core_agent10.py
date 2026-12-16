import itertools as it
from functools import lru_cache

class Model:
    def __init__(self,n,edges):
        self.n=n; self.full=(1<<n)-1; self.edges=edges
        self.adj=[0]*n
        for u,v,w in edges:
            self.adj[u]|=1<<v; self.adj[v]|=1<<u
        self.cuts=[sum(w for u,v,w in edges if ((s>>u)^(s>>v))&1) for s in range(1<<n)]
    def comps(self,s):
        out=[]
        while s:
            q=s&-s; seen=q
            while q:
                x=q&-q; q-=x; ext=self.adj[x.bit_length()-1]&s&~seen; seen|=ext; q|=ext
            out.append(seen);s^=seen
        return out
    @lru_cache(None)
    def cheap(self,r):return tuple(s for s in range(1,self.full) if s&1 and self.cuts[s]<r)
    @lru_cache(None)
    def signs(self,s,r):
        a=b=0
        for i,c in enumerate(self.cheap(r)):
            if s&c==s:a|=1<<i
            elif not s&c:b|=1<<i
        return a,b
    def compat(self,s,t,r):
        a,b=self.signs(s,r);c,d=self.signs(t,r)
        return not ((a&d)|(b&c))
    def dels(self,h):
        if h>self.n:return [self.full]
        return [sum(1<<v for v in x) for x in it.combinations(range(self.n),h-1)]
    def hit_ge(self,h,pred):
        return all(any(pred(c) for c in self.comps(self.full^d)) for d in self.dels(h))
    def exact(self,h,r,root=None):
        if h>self.n:return False
        domains=[]
        for d in self.dels(h):
            c=self.comps(self.full^d)
            if root is not None:c=[s for s in c if s&root]
            if not c:return False
            domains.append(tuple(sorted(set(self.signs(s,r) for s in c))))
        domains=tuple(set(domains))
        @lru_cache(None)
        def go(a,b):
            while True:
                best=None;changed=False
                for dom in domains:
                    if any((x&~a)==0 and (y&~b)==0 for x,y in dom):continue
                    feasible=[(x,y) for x,y in dom if not(x&b or y&a)]
                    if not feasible:return False
                    if len(feasible)==1:
                        x,y=feasible[0];a|=x;b|=y;changed=True;break
                    if best is None or len(feasible)<len(best):best=feasible
                if changed:continue
                if best is None:return True
                return any(go(a|x,b|y) for x,y in best)
        return go(0,0)

E=[(u,v,1) for u,v in [(1,6),(1,0),(1,3),(2,4),(2,0),(2,8),(3,9),(3,10),(4,7),(4,9),(0,9),(0,5),(5,7),(5,6),(6,8),(7,10),(8,10)]]

def bits(s):
    return [i for i in range(s.bit_length()) if s>>i&1]

def mask(vs): return sum(1<<v for v in set(vs))

def connected_sets(m): return [s for s in range(1,m.full+1) if m.comps(s)==[s]]

def disjoint_gate(m,h,r):
    if h>=2:
        single=sum(m.cuts[1<<v]>=r for v in range(m.n))
        if single+(m.n-single)//2<h:return False
    cs=connected_sets(m)
    def go(start,chosen,used):
        if len(chosen)==h:return True
        if m.n-used.bit_count()<h-len(chosen):return False
        for i in range(start,len(cs)):
            c=cs[i]
            if not(c&used) and all(m.compat(c,x,r) for x in chosen) and go(i+1,chosen+[c],used|c):return True
        return False
    return go(0,[],0)

def tree_side(adj,a,b):
    todo=[a];seen={a}
    while todo:
        x=todo.pop()
        for y in adj[x]:
            if (x==a and y==b) or y in seen:continue
            seen.add(y);todo.append(y)
    return seen

def tree_data(bags,tree):
    adj=[[] for _ in bags]
    for a,b in tree:adj[a].append(b);adj[b].append(a)
    return adj

def viability(m,bags,tree,h,r):
    adj=tree_data(bags,tree);strong=[];star=False;rejected_pairs=0
    for a,b in tree:
        S=bags[a]&bags[b]
        if S and all(S&x in (0,S) for x in m.cheap(r)):
            if m.hit_ge(h,lambda e:bool(e&S) or m.compat(e,S,r)):star=True
            continue
        L=mask(v for i in tree_side(adj,a,b) for v in bits(bags[i]))&~S
        R=m.full&~(L|S)
        cs=m.comps(L);ds=m.comps(R);ok=False
        for c in cs:
            for d in ds:
                if m.compat(c,d,r):
                    if m.hit_ge(h,lambda e:m.compat(e,c,r) and m.compat(e,d,r)):
                        ok=True
                    else:rejected_pairs+=1
        if ok:strong.append((a,b))
    sadj=tree_data(bags,strong)
    def far(a):
        todo=[(a,-1,0)];res=(0,a)
        while todo:
            x,p,d=todo.pop();res=max(res,(d,x))
            for y in sadj[x]:
                if y!=p:todo.append((y,x,d+1))
        return res
    diam=max(far(a)[0] for a in range(len(bags)))
    return star,strong,diam,rejected_pairs

def combine_edges(es,r):
    d={}
    for u,v,w in es:
        uv=tuple(sorted((u,v)));d[uv]=min(r,d.get(uv,0)+w)
    return tuple((u,v,w) for (u,v),w in sorted(d.items()))

def reduce_piece(T,es,r):
    # Diagnostic implementation of only exact singleton pruning, saturation,
    # and unit-path rules; the general bounded-width representative is analytic.
    if len(T)<2:return ()
    T=tuple(sorted(T));a,b=T;es=combine_edges(es,r)
    vs=set(T)|{x for u,v,w in es for x in (u,v)}
    def relabel(vs,es):
        z=sorted(vs);ix={v:i for i,v in enumerate(z)}
        return z,ix,Model(len(z),[(ix[u],ix[v],w) for u,v,w in es])
    z,ix,m=relabel(vs,es);keep=set(T)
    for c in m.comps(m.full^mask(ix[x] for x in T)):
        if all(m.adj[ix[x]]&c for x in T):keep.update(z[i] for i in bits(c))
    es=tuple((u,v,w) for u,v,w in es if u in keep and v in keep)
    z,ix,m=relabel(keep,es)
    if len(m.comps(m.full))>1:return ()
    lam=min(m.cuts[s] for s in range(1,m.full) if s>>ix[a]&1 and not(s>>ix[b]&1))
    if lam>=r:return ((a,b,r),)
    if (len(es)==len(z)-1 and all(w==1 for u,v,w in es) and
        all(m.adj[i].bit_count()==(1 if z[i] in T else 2) for i in range(len(z)))):
        return ((a,b,1),)
    return es

def decorated_states(bags,tree,edge_bags,r,s):
    # This explicit small-instance implementation retains original vertex IDs
    # and all selected-node witnesses; the proof permits bounded isomorphism
    # deduplication and the full two-terminal representative algorithm.
    adj=tree_data(bags,tree);par=[-1]*len(bags);order=[0]
    for a in order:
        for b in adj[a]:
            if b!=par[a]:par[b]=a;order.append(b)
    orient={}
    for a,b in tree:
        for x,y in [(a,b),(b,a)]:
            S=tuple(bits(bags[x]&bags[y]));side=tree_side(adj,x,y)
            orient[x,y]=(S,reduce_piece(S,[e for j in side for e in edge_bags[j]],r))
    def add_piece(ps,S,es):
        ps=dict(ps)
        if es:ps[S]=reduce_piece(S,ps.get(S,())+es,r)
        return ps
    dp={}
    for a in reversed(order):
        states=[(frozenset([a]),bags[a],tuple(edge_bags[a]),{})]
        for b in adj[a]:
            if par[b]!=a:continue
            S,rep=orient[b,a];out=[]
            for U,A,es,ps in states:
                out.append((U,A,es,add_piece(ps,S,rep)))
                for V,B,fs,qs in dp[b]:
                    if len(U)+len(V)>s:continue
                    new=ps
                    for t,g in qs.items():new=add_piece(new,t,g)
                    out.append((U|V,A|B,combine_edges(es+fs,r),new))
            states=out
        dp[a]=states
    for a in order:
        for U,A,es,ps in dp[a]:
            if par[a]!=-1:
                S,rep=orient[par[a],a];ps=add_piece(ps,S,rep)
            es=combine_edges(es+tuple(e for p in ps.values() for e in p),r)
            z=sorted(set(bits(A))|{x for u,v,w in es for x in (u,v)})
            ix={v:i for i,v in enumerate(z)}
            yield U,A,Model(len(z),[(ix[u],ix[v],w) for u,v,w in es]),mask(ix[v] for v in bits(A))

def connected_node_subtrees(bags,tree,s):
    adj=tree_data(bags,tree)
    for j in range(1,min(s,len(bags))+1):
        for U in it.combinations(range(len(bags)),j):
            U=frozenset(U);seen={min(U)};todo=list(seen)
            while todo:
                x=todo.pop()
                for y in adj[x]:
                    if y in U and y not in seen:seen.add(y);todo.append(y)
            if seen==U:yield U

def random_case(rng):
    # Random tree of connected bags with one- or two-vertex adhesions.
    n=3;bags=[mask(range(n))];tree=[];eb=[[(0,1,rng.randint(1,3)),(1,2,rng.randint(1,3)),(0,2,rng.randint(1,3))]]
    for j in range(rng.randint(1,4)):
        a=rng.randrange(len(bags));S=rng.sample(bits(bags[a]),rng.randint(1,min(2,bags[a].bit_count())))
        new=list(range(n,n+rng.randint(1,min(2,9-n)))) if n<9 else []
        if not new:break
        n+=len(new);B=S+new;bags.append(mask(B));tree.append((a,len(bags)-1))
        # Every new vertex joins the existing bag, no edge assigned twice unless
        # parallel multiplicities are intentional (including terminal edges).
        edges=[]
        for x in new:
            for y in B:
                if x!=y and (y not in new or y<x):
                    edges.append((x,y,rng.randint(1,3)))
        if len(S)==2 and rng.random()<0.25:edges.append((S[0],S[1],1))
        eb.append(edges)
    return bags,tree,eb,Model(n,[e for es in eb for e in es])

def run_regression():
    import random
    rng=random.Random(101205);cases=0;loc_yes=0;star_n=0;pack_n=0;dir_n=0;states=0;reductions=0;reject=0;strong=0
    for j in range(180):
        bags,tree,eb,m=random_case(rng)
        for h,r in [(3,3),(4,3),(4,4),(5,5)]:
            if h>m.n:continue
            star,edges,diam,rej=viability(m,bags,tree,h,r);reject+=rej;strong+=len(edges)
            pack=disjoint_gate(m,h,r);actual=m.exact(h,r)
            s=min(len(bags),1+max(0,h-2)*diam)
            core_yes=False
            if not star and not pack:
                for U in connected_node_subtrees(bags,tree,s):
                    A=mask(v for i in U for v in bits(bags[i]))
                    core_yes|=m.exact(h,r,A)
            assert actual==(star or pack or core_yes),(j,h,r,star,pack,diam)
            cases+=1;loc_yes+=actual;star_n+=star;pack_n+=not star and pack;dir_n+=not star and not pack and core_yes
            # Independently test DP graph construction even when a gate succeeds.
            if j<100:
                bound=min(len(bags),max(s,2))
                seen=set()
                for U,A,q,root in decorated_states(bags,tree,eb,r,bound):
                    assert U not in seen;seen.add(U)
                    assert m.exact(h,r,A)==q.exact(h,r,root),(j,h,r,U)
                    states+=1;reductions+=q.n<m.n
                assert seen==set(connected_node_subtrees(bags,tree,bound))
    print('PASS localization',cases,'YES',loc_yes,'star',star_n,'disjoint-only',pack_n,'direction-only',dir_n,'viable edges',strong,'rejected compatible pairs',reject)
    print('PASS decorated state decisions',states,'strict vertex reductions',reductions)
    for d in range(2,9):
        r=d+2;m=Model(6,[(0,2,d),(2,3,1),(3,1,d),(1,5,d),(5,4,1),(4,0,d)])
        S=mask([0,1]);C=mask([2,3]);D=mask([4,5]);H=mask([2,5]);assert m.compat(C,D,r)
        assert any(c&S not in (0,S) for c in m.cheap(r))
        assert not any(m.compat(e,C,r) and m.compat(e,D,r) for e in m.comps(m.full^H))
    print('PASS seven nonmonochromatic transit/pair-family separation examples')
    h=5;old=Model(11,E);deleted=Model(11,E[1:]);sub=Model(12,E[1:]+[(1,11,1),(6,11,1)])
    assert old.exact(h,h) and not deleted.exact(h,h) and sub.exact(h,h,(1<<11)-1)
    H=mask([0,4,5,10]);assert all(c.bit_count()<h and deleted.cuts[c]<h for c in deleted.comps(deleted.full^H))
    print('PASS direction-preserving decoration is necessary (edge deletion NO; subdivision YES)')
    # A viable edge is not sufficient; the canonical pair family has four
    # disjoint members, but the original graph has a universal 3-hitter.
    eb=[[(2,3,1),(3,4,1),(0,3,1),(1,2,4)],[(5,6,2),(6,7,2),(0,5,1),(0,6,3),(1,7,3)]]
    bags=[mask([0,1,2,3,4]),mask([0,1,5,6,7])];tree=[(0,1)]
    m=Model(8,[e for es in eb for e in es]);star,strong,diam,_=viability(m,bags,tree,4,4)
    assert not star and strong==tree and diam==1 and not disjoint_gate(m,4,4) and not m.exact(4,4)
    H=mask([0,3,6]);assert all(c.bit_count()<4 and m.cuts[c]<4 for c in m.comps(m.full^H))
    # Two subdivided K5 petals with two-unit spokes to u and one edge to v.
    # Order 8, no 8-disjoint packing, and neither individual bag suffices.
    eb=[];bags=[]
    for i in [2,8]:
        K=list(range(i,i+5));x=i+5
        edges=[(a,b,1) for a,b in it.combinations(K,2) if (a,b)!=(K[0],K[1])]
        edges += [(K[0],x,1),(K[1],x,1),(1,x,1)] + [(0,a,2) for a in K]
        eb.append(edges);bags.append(mask([0,1]+K+[x]))
    m=Model(14,[e for es in eb for e in es]);star,strong,diam,_=viability(m,bags,tree,8,8)
    assert not star and strong==tree and diam==1 and not disjoint_gate(m,8,8) and m.exact(8,8)
    assert not any(m.exact(8,8,b) for b in bags)
    for U,A,q,root in decorated_states(bags,tree,eb,8,2):assert m.exact(8,8,A)==q.exact(8,8,root)
    print('PASS viable-edge NO obstruction and ordinary k=8 YES requiring both bags, three additional DP states')

if __name__=='__main__':run_regression()
