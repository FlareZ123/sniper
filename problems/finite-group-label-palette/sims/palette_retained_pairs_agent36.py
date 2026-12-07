"""Exact tests of bridge absorption and sign-adaptive retained-pair factors.
Run with Python 3 and NetworkX 3.6.1. All graph edges have distinct indices.
The witness checks both inherited flips at each class and actual global edges.
"""
import itertools as it
import random
from collections import Counter
import networkx as nx


def deg(n, edges):
    d = [0]*n
    for u,v in edges: d[u]+=1; d[v]+=1
    return d


def factor(n, edges, bounds, force=None):
    """Ordinary incidence matching reduction for fixed-parity intervals."""
    inc=[[] for _ in range(n)]; H=nx.Graph()
    for i,(u,v) in enumerate(edges):
        x,y=2*i,2*i+1; H.add_edge(x,y); inc[u].append(x); inc[v].append(y)
    t=2*len(edges)
    for v,(lo,hi) in enumerate(bounds):
        d=len(inc[v]); hi=min(hi,d); hi-= (hi-lo)%2
        if lo<0 or hi<lo: return None
        mandatory=list(range(t,t+d-hi)); t+=len(mandatory)
        optional=list(range(t,t+hi-lo)); t+=len(optional)
        H.add_nodes_from(mandatory+optional)
        H.add_edges_from(it.product(inc[v],mandatory+optional))
        H.add_edges_from(it.combinations(optional,2))
    chosen=set()
    for i,b in (force or {}).items():
        if b: H.remove_nodes_from([2*i,2*i+1]); chosen.add(i)
        else: H.remove_edge(2*i,2*i+1)
    m=nx.max_weight_matching(H,maxcardinality=True)
    if 2*len(m)!=len(H): return None
    sel=chosen|{min(x,y)//2 for x,y in m if x//2==y//2 and max(x,y)<2*len(edges)}
    D=deg(n,[edges[i] for i in sel])
    assert all(lo<=d<=hi and (d-lo)%2==0 for d,(lo,hi) in zip(D,bounds))
    return sel


def bridge_close(n,S0,R0):
    G=nx.MultiGraph(); G.add_nodes_from(range(n)); G.add_edges_from(R0)
    B={frozenset(e) for e in nx.bridges(G)}
    return S0+[e for e in R0 if frozenset(e) in B],[e for e in R0 if frozenset(e) not in B]


def weighted(vertices,edges):
    G=nx.Graph(); G.add_nodes_from(vertices)
    for u,v in edges:
        if u==v: continue
        if G.has_edge(u,v): G[u][v]['capacity']+=1
        else: G.add_edge(u,v,capacity=1)
    return G


def profiles(n,R,P,mode='match',rng=None):
    """Pinned class-cycle trees; each virtual pair records its two actual edges."""
    r=deg(n,R); G=weighted(range(n),R); ans=[]
    for C0 in nx.connected_components(G):
        C=sorted(C0); EC=[i for i,e in enumerate(R) if e[0] in C0]
        if len(C)==1: groups=[set(C)]
        else:
            T=nx.gomory_hu_tree(G.subgraph(C),capacity='capacity')
            T.remove_edges_from([(u,v) for u,v,w in T.edges(data=True) if w['weight']<3])
            groups=list(nx.connected_components(T))
        g={v:i for i,L in enumerate(groups) for v in L}; root=g[C[0]]
        Q=nx.Graph(); Q.add_nodes_from(range(len(groups)))
        cross=[i for i in EC if g[R[i][0]]!=g[R[i][1]]]
        Q.add_edges_from((g[R[i][0]],g[R[i][1]]) for i in cross)
        blocks=[{frozenset(e) for e in b} for b in nx.biconnected_component_edges(Q)]
        tree=nx.Graph(); tree.add_nodes_from(range(len(groups))); ports={}; blockedges={}
        for j,B in enumerate(blocks,len(groups)):
            bv=set().union(*B); blockedges[j]=[i for i in cross if frozenset(g[v] for v in R[i]) in B]
            for i in bv:
                tree.add_edge(i,j); pp=[(v,e) for e in blockedges[j] for v in R[e] if g[v]==i]
                assert len(pp)==2; ports[i,j]=pp
        assert nx.is_tree(tree)
        order=list(nx.bfs_tree(tree,root)); parent=dict(nx.bfs_predecessors(tree,root)); W={i:set(groups[i]) if i<len(groups) else set() for i in order}
        for i in reversed(order[1:]): W[parent[i]].update(W[i])
        A=[]
        for i,L in enumerate(groups):
            pins=sorted(L&P); O={v for v in pins if r[v]%2}; par=parent.get(i)
            h=Counter(v for v,e in ports[i,par]) if par is not None else Counter()
            inside=[e for e in EC if all(v in L for v in R[e])]
            # A unit is (u,v,virtual block or None,real edge index or None).
            real=[(*R[e],None,e) for e in inside]
            virtual=[(ports[i,b][0][0],ports[i,b][1][0],b,None) for b in tree[i]]
            candidates=[e for e in real+virtual if (e[2] is None or e[2]!=par) and e[0] in P and e[1] in P]
            if mode=='genuine': candidates=[e for e in candidates if e[2] is None]
            if len(L)==1:
                v=next(iter(L)); assert r[v]%2==0
                J=candidates if mode!='genuine' else []
                k=int(i==root and v in P and r[v]>0); caps={v:k} if v in P else {}
            else:
                def counts(J):
                    j=Counter(v for e in J for v in e[:2]); sig={v:(r[v]-j[v])%2 for v in pins}
                    cap={v:(r[v]-j[v]-sig[v])//2-h[v] for v in pins}; return j,sig,cap
                def budget(J):
                    j,sig,cap=counts(J)
                    if min(cap.values(),default=0)<0: return -1
                    u=sum(sig.values()); b=sum(h[v] for v in pins)
                    avail=[e for e in real+virtual if e[2] is None or e[2]!=par]
                    lam,_=nx.stoer_wagner(weighted(L,[e[:2] for e in avail]),weight='capacity'); assert lam>=2
                    k=(lam+1-u-sum(e[0]!=e[1] for e in J)-b)//2
                    G2=weighted(L,[e[:2] for e in avail if e not in J])
                    if nx.is_connected(G2):
                        mu,_=nx.stoer_wagner(G2,weight='capacity')
                        if mu>=2: k=max(k,(mu+1-u-b)//2)
                    if len(pins)==len(L): k=min(k,(3-u-b)//2)
                    return k
                oddpairs=[e for e in candidates if e[0]!=e[1] and e[0] in O and e[1] in O]
                matching=nx.max_weight_matching(weighted(O,[e[:2] for e in oddpairs]),maxcardinality=True)
                J=[next(e for e in oddpairs if set(e[:2])==set(pair)) for pair in matching]
                if mode=='adaptive': J=[e for e in candidates if e[2] is not None and 4 in W[e[2]]] if i==root else []
                if mode=='random':
                    pool=list(candidates); rng.shuffle(pool); J=[]
                    for e in pool:
                        if rng.random()<.65 and min(counts(J+[e])[2].values(),default=0)>=0: J.append(e)
                k=budget(J)
                if not pins: k=0
                if k<0: return None
                j,sig,caps=counts(J); caps={v:min(t,k) for v,t in caps.items()}
            j=Counter(v for e in J for v in e[:2]); sig={v:(r[v]-j[v])%2 for v in pins}
            A.append(dict(L=L,pins=pins,J=J,k=k,caps=caps,j=j,sig=sig,inside=inside,virtual=virtual,par=par))
        ans.append(dict(C=C,A=A,tree=tree,root=root,parent=parent,W=W,ports=ports,blockedges=blockedges,order=order))
    return ans


def setup(n,S,R,P,p,eps,free_a,mode='match',rng=None):
    r=deg(n,R); s=deg(n,S); a=list(free_a); A=profiles(n,R,P,mode,rng)
    if A is None: return None
    m0=[0]*n
    for C in A:
        for L in C['A']:
            for v in L['pins']:
                base=L['j'][v]+L['sig'][v]; assert base<=r[v] and (r[v]-base)%2==0
                assert (eps[v]-(2*p[v]-s[v]-r[v]))%4==0
                a[v]=(s[v]-eps[v]-base)//2; m0[v]=(r[v]-base)//2
    q0=[(p[v]-s[v]+a[v])%2 for v in range(n)]
    assert all(q0[v]==m0[v]%2 for v in P)
    return r,a,q0,A,m0


def units(ctx):
    r,a,q0,A,m0=ctx; V=[]
    for C in A:
        for L in C['A']:
            for u,v,B,e in L['J']:
                V.append((u,v,C['W'][B] if B is not None else set()))
            V += [(v,None,set()) for v in L['pins'] if L['sig'][v]]
    return V


def brute(n,S,P,ctx):
    r,a,q0,A,m0=ctx; V=units(ctx)
    for bits in it.product((0,1),repeat=len(S)):
        F={i for i,b in enumerate(bits) if b}; D=deg(n,[S[i] for i in F]); delta=[D[v]-a[v] for v in range(n)]
        if any(delta[v] for v in range(n) if v not in P): continue
        if any(sum(delta[v]+q0[v] for v in C['C'])%2 for C in A): continue
        for Bs in it.product((0,1),repeat=len(V)):
            b=[0]*n
            for (u,v,W),B in zip(V,Bs):
                b[u]+=B
                if v is not None: b[v]+=B^(sum(delta[x]+q0[x] for x in W)%2)
            z=[delta[v]-b[v] for v in range(n)]
            if all(sum(abs(z[v]) for v in L['pins'])<=L['k'] and all(abs(z[v])<=L['caps'][v] for v in L['pins']) for C in A for L in C['A']): return F,delta
    return None


def gadget(n,S,P,ctx,force=None):
    r,a,q0,A,m0=ctx; E=list(S); bounds=[None]*n; neutral=[]; pairs=[]
    def vertex(lo,hi):
        v=len(bounds); bounds.append((lo,hi)); return v
    def edge(u,v):
        E.append((u,v)); return len(E)-1
    def path(h,v):
        w=vertex(1,1); i=edge(h,w); edge(w,v); neutral.append((v,i,True)); return i
    for v in range(n):
        if v not in P: bounds[v]=(a[v],a[v])
    for C in A:
        hubs={i:vertex(0,0) for i in C['tree']}; parities={i:0 for i in C['tree']}; changed=set()
        for i,L in enumerate(C['A']):
            k=L['k']; h=hubs[i]; z=vertex(k,k); parities[i]=k%2
            for _ in range(k): edge(z,h)
            for v in L['pins']:
                t=L['caps'][v]; bounds[v]=(a[v]+t+L['j'][v]+L['sig'][v],)*2
                for _ in range(t): edge(v,z); w=vertex(1,1); edge(z,w); edge(w,v)
                if L['sig'][v]: path(h,v)
            for u,v,B,e in L['J']:
                if B is None:
                    j=edge(u,v); neutral.extend([(u,j,False),(v,j,False)])
                else:
                    qW=sum(q0[x] for x in C['W'][B])%2; j=vertex(qW,3); edge(j,hubs[B]); i1=path(j,u); i2=path(j,v)
                    pairs.append((i1,i2,C['W'][B])); changed.add(frozenset((i,B))); parities[i]^=qW
        parities[C['root']]^=sum(q0[v] for v in C['C'])%2
        for i,B in C['tree'].edges():
            if frozenset((i,B)) not in changed: edge(hubs[i],hubs[B])
        D=deg(len(bounds),E)
        for i,h in hubs.items(): bounds[h]=(parities[i],D[h])
    sol=factor(len(bounds),E,bounds,force)
    if sol is None: return None
    b=[0]*n
    for v,i,same in neutral: b[v]+=int((i in sol)==same)
    F={i for i in sol if i<len(S)}; D=deg(n,[S[i] for i in F]); delta=[D[v]-a[v] for v in range(n)]
    for i,j,W in pairs: assert ((i in sol)^(j in sol))==sum(delta[v]+q0[v] for v in W)%2
    assert all(not delta[v] for v in range(n) if v not in P)
    for C in A:
        assert sum(delta[v]+q0[v] for v in C['C'])%2==0
        for L in C['A']:
            pins=L['pins']; assert sum(abs(delta[v]-b[v]) for v in pins)<=L['k']
            assert all(abs(delta[v]-b[v])<=L['caps'][v] for v in pins)
    return F,delta


def parity_base(n,R,q):
    G=nx.Graph(); G.add_nodes_from(range(n)); G.add_edges_from(R)
    index={frozenset(e):i for i,e in enumerate(R)}; red=set(); w=list(q)
    for C in nx.connected_components(G):
        root=min(C); T=nx.bfs_tree(G,root); order=list(T); p=dict(nx.bfs_predecessors(G,root))
        for v in reversed(order[1:]):
            if w[v]%2: red.add(index[frozenset((v,p[v]))]); w[p[v]]^=1
        assert w[root]%2==0
    return red


def local_factor(R,L,C,q,target,base,flip):
    """Return real-edge choices and child-cycle flips for either inherited bit."""
    vs=sorted(L['L']); ix={v:i for i,v in enumerate(vs)}; E=[]; aux=[]; outputs=[]; fixed=Counter()
    def vertex(lo,hi):
        w=len(vs)+len(aux); aux.append((lo,hi)); return w
    def edge(u,v):
        E.append((u,v)); return len(E)-1
    i=next(i for i,X in enumerate(C['A']) if X is L)
    if L['par'] is not None:
        for v,e in C['ports'][i,L['par']]: fixed[v]+=int((e in base)^flip)
    for e in L['inside']:
        u,v=R[e]; outputs.append((edge(ix[u],ix[v]),None,e))
    for u,v,B,e in L['virtual']:
        if B==L['par']: continue
        (u1,e1),(v1,e2)=C['ports'][i,B]; assert (u,v)==(u1,v1)
        neg=(e1 in base)^(e2 in base)
        if not neg and u!=v:
            x=edge(ix[u],ix[v]); y=x
        else:
            w=vertex(1,1) if neg else vertex(0,2); x=edge(ix[u],w); y=edge(ix[v],w)
        outputs.append((x,B,e1)); outputs.append((y,B,e2))
    D=deg(len(vs)+len(aux),E); bounds=[]
    for v in vs:
        if v in target: bounds.append((target[v]-fixed[v],)*2)
        else: bounds.append(((q[v]-fixed[v])%2,D[ix[v]]))
    sol=factor(len(D),E,bounds+aux); assert sol is not None
    red=set(); flips={}
    for j,B,e in outputs:
        if B is None:
            if j in sol: red.add(e)
        else:
            f=(j in sol)^(e in base)
            if B in flips: assert flips[B]==f
            flips[B]=f
    return red,flips


def witness(n,S,R,P,p,eps,ctx,answer):
    r,a,q0,A,m0=ctx; F,delta=answer; q=[(x+y)%2 for x,y in zip(q0,delta)]; target={v:m0[v]+delta[v] for v in P}
    base=parity_base(n,R,q); red=set()
    for C in A:
        flips={}
        for i in C['order']:
            if i>=len(C['A']):
                red.update(e for e in C['blockedges'][i] if (e in base)^flips[i]); continue
            L=C['A'][i]; f=flips[L['par']] if L['par'] is not None else False
            real,more=local_factor(R,L,C,q,target,base,f)
            if L['par'] is not None: local_factor(R,L,C,q,target,base,not f)
            red.update(real); assert not set(flips)&set(more); flips.update(more)
    DR=deg(n,[R[i] for i in red]); assert all(DR[v]%2==q[v] for v in range(n)); assert all(DR[v]==t for v,t in target.items())
    D=deg(n,[e for i,e in enumerate(S) if i not in F]+[R[i] for i in red]); d=deg(n,S+R)
    assert all(D[v]%2==p[v] for v in range(n)); assert all(2*D[v]-d[v]==eps[v] for v in P)
    return D

def family(q,k):
    assert q>=3 and q%2 and k%2
    S=[]; R0=[]; c=[]; cp=[]; P=set(); triangles=0
    for i in range(k):
        left=list(range(2*q*i,2*q*i+q)); right=list(range(2*q*i+q,2*q*(i+1)))
        R0+=list(it.product(left,right)); c += [0]*q+[1]*q; cp += [1]*(2*q); P.update(left+right)
    for i in range(k-1):
        v=2*q*i+q; w=2*q*(i+1); R0.append((v,w))
        for x in (v,w):
            y=len(c); R0.append((x,y)); c.append(1-c[x]); cp.append(0)
    d=deg(len(c),R0)
    for v in sorted(P):
        want=1 if c[v]==0 else 3
        if d[v]%4!=want:
            x=len(c); y=x+1; S.extend([(v,x),(x,y),(y,v)]); c.extend([0,1]); cp.extend([0,1]); triangles+=1
    n=len(c); assert triangles==q*k
    M=S+R0; d=deg(n,M); H=nx.Graph(); H.add_nodes_from(range(n)); H.add_edges_from((u,v) for u,v in M if d[u]%2==d[v]%2)
    assert all(c[u]!=c[v] for u,v in H.edges()) and all(len(C)%2==0 for C in nx.connected_components(H))
    assert sum(c)%2==0 and sum(x//2 for x in d)%2==1 and sum(cp)%2==1
    p=[(x-y//2)%2 for x,y in zip(cp,d)]; eps={v:1 for v in P}
    S,R=bridge_close(n,S,R0); assert all(deg(n,R)[v]==q for v in P)
    a=[0]*n
    # The explicit support has red bridges, negative leaves, and one red boundary per triangle.
    neg=[]
    for j,(u,v) in enumerate(S):
        if u in P and v in P: continue
        if u in P and v not in P and d[v]==2 and cp[v]==0: continue
        neg.append(j)
    a=deg(n,[S[i] for i in neg]); ctx=setup(n,S,R,P,p,eps,a); assert ctx is not None
    answer=gadget(n,S,P,ctx); assert answer is not None
    D=witness(n,S,R,P,p,eps,ctx,answer)
    assert all((d[u]+2*D[u])%8!=(d[v]+2*D[v])%8 for u,v in M)
    assert n==4*q*k+2*k-2 and len(M)==k*(q*q+3*q+3)-3
    return n,len(M)


def loop_family(m):
    """All center loops selected, forced old root deviation m, odd m>=3."""
    assert m>=3 and m%2
    S=[]; R=[]; c=[0]; cp=[1]; P={0}; neg=[]; group_records=[]
    for i in range(m):
        a=len(c); vs=list(range(a,a+5)); c += [1,0,1,0,1]; cp += [1,0,1,0,1]
        R+=list(zip([0]+vs,vs+[0])); P.update([a,a+4])
    def attach(v,l,red_boundary):
        a=len(c); vs=list(range(a,a+l)); c.extend([1,0]+[i%2 for i in range(l-2)]); cp.extend(c[-l:]); begin=len(S)
        cycle=list(zip(vs,vs[1:]+vs[:1])); edges=cycle+[(v,vs[0]),(v,vs[1])]; S.extend(edges)
        pp=[(c[x]-(3 if x in vs[:2] else 2)//2)%2 for x in vs]
        sol=None
        for bits in it.product((0,1),repeat=l):
            b=bits+tuple(red_boundary)
            D=deg(len(c),[e for i,e in enumerate(edges) if b[i]])
            if any(D[x]%2!=p for x,p in zip(vs,pp)): continue
            if red_boundary==(0,0) and D[vs[0]]!=0: continue
            if red_boundary==(1,1) and D[vs[1]]!=3: continue
            sol=b; break
        assert sol is not None; neg.extend(begin+i for i,b in enumerate(sol) if not b)
        group_records.append((v,vs,red_boundary))
    for i in range(m): attach(0,6 if i==0 else 4,(1,0) if i==0 else (0,0))
    for v in sorted(P-{0}): attach(v,4,(1,1)); attach(v,6,(1,0))
    n=len(c); M=S+R; d=deg(n,M); H=nx.Graph(); H.add_nodes_from(range(n)); H.add_edges_from((u,v) for u,v in M if d[u]%2==d[v]%2)
    assert all(c[u]!=c[v] for u,v in H.edges()) and all(len(C)%2==0 for C in nx.connected_components(H))
    assert sum(c)%2==0 and sum(x//2 for x in d)%2==1 and sum(cp)%2==1
    p=[(x-y//2)%2 for x,y in zip(cp,d)]; eps={v:2 for v in P}; a=deg(n,[S[i] for i in neg])
    assert a[0]==2*m-1 and all(a[v]==1 for v in P-{0})
    ctx=setup(n,S,R,P,p,eps,a); assert ctx is not None
    answer=gadget(n,S,P,ctx); assert answer is not None; F,delta=answer
    assert deg(n,[S[i] for i in F])[0]==2*m-1 and delta[0]==2*m
    D=witness(n,S,R,P,p,eps,ctx,answer); assert all((d[u]+2*D[u])%8!=(d[v]+2*D[v])%8 for u,v in M)
    old=(2*m-2)//2; assert a[0]-old==m>1
    assert n==29*m+3 and len(M)==40*m+2
    return n,len(M)


def adaptive_example():
    # The same simple graph, p, exact pins, J and baselines admit either
    # virtual sign; only the chosen support-edge bit changes.
    n=9; P={0,1,4}; S=[(0,4)]
    R=list(it.combinations(range(2,6),2))+[(0,2),(1,3)]+[(u,v) for w in (6,7,8) for u,v in [(0,w),(w,1)]]
    p=[0,1,0,0,0,1,0,0,0]; eps={0:-1,1:-2,4:0}; ctx=setup(n,S,R,P,p,eps,[0]*n,'adaptive')
    assert ctx is not None
    r,a,q0,A,m0=ctx; J=[(e,C['W'][e[2]]) for C in A for L in C['A'] for e in L['J'] if e[2] is not None]
    assert len(J)==1 and J[0][1]=={2,3,4,5}
    for b in (0,1):
        ans=gadget(n,S,P,ctx,{0:b}); assert ans is not None
        F,delta=ans; assert (0 in F)==bool(b)
        assert sum(q0[v]+delta[v] for v in J[0][1])%2==b
        witness(n,S,R,P,p,eps,ctx,ans)
    print('adaptive virtual nonloop: both signs on one pinned simple graph')


def main():
    rng=random.Random(361247); valid=feasible=odd=paired=bridged=virtual=loops=nonmatching=actual=0
    for t in range(1250):
        n=rng.randrange(3,10); R0=[(v,rng.randrange(v)) for v in range(1,n)]
        R0 += [tuple(rng.sample(range(n),2)) for _ in range(rng.randrange(1,13))]
        S0=[tuple(rng.sample(range(n),2)) for _ in range(rng.randrange(5))]
        S,R=bridge_close(n,S0,R0); M=S+R; d=deg(n,M)
        B=[e for e in M if rng.randrange(2)]; D=deg(n,B); p=[x%2 for x in D]
        P={v for v in range(n) if rng.random()<.58}; eps={v:2*D[v]-d[v]+rng.choice([0,0,0,4,-4]) for v in P}
        free_a=[rng.randrange(x+1) for x in deg(n,S)]
        ctx=setup(n,S,R,P,p,eps,free_a,'random' if t%2 else 'match',rng)
        if ctx is None: continue
        A=gadget(n,S,P,ctx)
        if len(S)+len(units(ctx))<=16:
            B=brute(n,S,P,ctx); valid+=1; assert (A is None)==(B is None); feasible+=A is not None
        if A is None: continue
        witness(n,S,R,P,p,eps,ctx,A); actual+=1
        r,a,q0,L,m0=ctx; odd+=any(r[v]%2 for v in P)
        J=[e for C in L for X in C['A'] for e in X['J']]
        paired+=bool(J); virtual+=any(e[2] is not None for e in J); loops+=any(e[0]==e[1] for e in J)
        nonmatching+=any(max(X['j'].values(),default=0)>1 for C in L for X in C['A'])
        bridged+=len(S)>len(S0)
    print('random exact comparisons',valid,'feasible',feasible,'actual',actual,'odd-pin',odd,'paired',paired,'virtual',virtual,'loops',loops,'nonmatching',nonmatching,'bridge',bridged)
    total=0
    for q,k in [(3,1),(3,3),(5,3),(7,3),(9,5),(11,3)]:
        n,m=family(q,k); total+=m; print('literal biclique',q,k,n,m)
    for m in (3,5,9,15,21):
        n,e=loop_family(m); total+=e; print('literal virtual loops',m,n,e)
    adaptive_example()
    print('PASS; literal family edges',total)

if __name__=='__main__': main()
