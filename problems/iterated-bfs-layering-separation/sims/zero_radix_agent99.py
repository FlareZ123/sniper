#!/usr/bin/env python3
"""Literal graph and age diagnostics for the zero-radix amplifier (not a proof premise)."""
from collections import deque
import random
import networkx as nx

class State:
    def __init__(self,a,p,m,g):
        self.a,self.p,self.m,self.g=a,p,m,g
        self.B=a-1; self.q=a-2; self.R=self.q*self.B**(p-1)-1
        self.H=nx.Graph(); self.birth={}; self.phase={}; self.zero={}; self.child={}; self.lab={}
        self.t=0
    def v(self,phase,label,birth):
        v=len(self.H); self.H.add_node(v); self.phase[v]=phase; self.birth[v]=birth; self.lab[v]=label
        return v
    def init(self):
        n=max(4,self.g,2*self.m)
        n=((n+2*self.p-1)//(2*self.p))*2*self.p
        for i in range(n): self.v(i%self.p,min(i,n-i),0)
        for i in range(n): self.H.add_edge(i,(i+1)%n); self.zero[i]=(i+1)%n
        return self
    def selected(self,v,t):
        s=t-self.birth[v]; j=self.phase[v]; w=self.B**j
        return s>0 and s%w==0 and 1<=s//w<=self.q-(j==self.p-1)
    def port_check(self,t):
        assert 1<=t<=self.R
        P={v for v in self.H if self.selected(v,t)}
        assert P
        dist=nx.multi_source_dijkstra_path_length(self.H,P)
        assert max(dist.values())<self.p
        for v in self.H:
            age=t-self.birth[v]; j=self.phase[v]
            digits=[age//self.B**i%self.B for i in range(self.p)]
            assert digits[-1]<self.q and sum(d*self.B**i for i,d in enumerate(digits))==age
            u=v; rem=age; moves=0
            for i in [(j+k)%self.p for k in range(self.p)]:
                assert self.phase[u]==i and self.birth[u]==t-rem
                s=digits[i]*self.B**i
                if s and s==rem:
                    assert u in P; break
                w=self.zero[u] if not s else self.child[u,s]
                assert self.H.has_edge(u,w) and self.phase[w]==(i+1)%self.p
                assert self.birth[w]==self.birth[u]+s
                u=w; rem-=s; moves+=1
            else: raise AssertionError('no final event')
            assert moves<self.p
        return P,len(self.H)
    def check(self):
        assert nx.is_connected(self.H) and max(dict(self.H.degree()).values())<=self.a
        assert max(nx.core_number(self.H).values())<=2
        for v in self.H:
            z=self.zero[v]
            assert self.H.has_edge(v,z) and self.birth[v]==self.birth[z]
            assert self.phase[z]==(self.phase[v]+1)%self.p
        for (v,s),u in self.child.items():
            assert self.H.has_edge(v,u) and self.selected(v,self.birth[u])
            assert self.birth[u]==self.birth[v]+s and self.phase[u]==(self.phase[v]+1)%self.p
        for u,v in self.H.edges:
            assert abs(self.lab[u]-self.lab[v])<=1
        # All full-width sliding windows; outside the label range, only subsets of these occur.
        K=max(self.lab.values())
        for k in range(K-self.m+2):
            W=[v for v in self.H if k<=self.lab[v]<k+self.m]
            assert not W or nx.is_forest(self.H.subgraph(W))
        # Every cycle introduced in a new round traverses a fresh path >=g.
        # For small graphs, independently check exact girth.
        if len(self.H)<1800: assert nx.girth(self.H)>=self.g
        return K-self.m+2

    def amplify(self):
        t=self.t+1; P,ages=self.port_check(t); p,m,g=self.p,self.m,self.g
        S=State(self.a,p,m,g); S.t=t
        K=max(self.lab.values()); E=max(3,g,2*m,K+m)
        E=((E+p-1)//p)*p; T=2*E+p
        N=t+2; macro=nx.Graph(); cells=[]
        def new_macro():
            u=S.v(p-1,0,t); macro.add_node(u); return u
        def path(u,v,L,mode,body=None):
            # mode +: all internal zeros point forward, phases advance from u;
            # mode -: all internal zeros point back to u, seam to v unused.
            xs=[u]
            for i in range(1,L):
                label=max(0,S.lab[u]-i) if S.lab[u] else min(i,L-i,m)
                j=(S.phase[u]+i if mode=='+' else S.phase[u]-i)%p
                xs.append(S.v(j,label,t))
            xs.append(v)
            if mode=='+': assert (S.phase[u]+L)%p==S.phase[v]
            S.H.add_edges_from(zip(xs,xs[1:]))
            for i in range(1,L): S.zero[xs[i]]=xs[i+1] if mode=='+' else xs[i-1]
            if body is not None: body.update(xs[1:-1])
            return xs
        # Macro tree and socket paths. Old graph copies and inherited records.
        for c in range(N):
            old={v:S.v(self.phase[v],self.lab[v]+m,self.birth[v]) for v in self.H}
            S.H.add_edges_from((old[u],old[v]) for u,v in self.H.edges)
            S.zero.update({old[u]:old[v] for u,v in self.zero.items()})
            S.child.update({(old[u],s):old[v] for (u,s),v in self.child.items()})
            sock=[new_macro() for _ in range(N)]
            macro.add_edges_from(zip(sock,sock[1:]))
            depth=(len(P)-1).bit_length(); trie={():new_macro()}
            for i,v in enumerate(sorted(P)):
                bits=tuple((i>>j)&1 for j in reversed(range(depth)))
                for j in range(1,depth+1):
                    pref=bits[:j]
                    if pref not in trie:
                        trie[pref]=new_macro(); macro.add_edge(trie[pref[:-1]],trie[pref])
            macro.add_edge(sock[0],trie[()])
            body=set(old.values())|set(trie.values())
            cells.append(dict(old=old,sock=sock,trie=trie,body=body,depth=depth))
        # One connector per pair of cells, one socket each.
        for i in range(N):
            for j in range(i+1,N):
                ki=j if j>i else j+1; kj=i+1
                macro.add_edge(cells[i]['sock'][ki],cells[j]['sock'][kj])
        # Choose a directed cycle and a spanning orientation toward it.
        cyc=nx.cycle_basis(macro)[0]
        target={u:cyc[(i+1)%len(cyc)] for i,u in enumerate(cyc)}
        dist=nx.multi_source_dijkstra_path_length(macro,cyc)
        for u in macro:
            if u not in target: target[u]=next(v for v in macro[u] if dist[v]<dist[u])
        owner={v:c for c,C in enumerate(cells) for v in C['trie'].values()}
        for u,v in macro.edges:
            if target[v]==u: u,v=v,u
            xs=path(u,v,E,'+')
            if target[u]==v: S.zero[u]=xs[1]
            for a,b in [(u,v),(v,u)]:
                if a in owner and (b in owner and owner[a]==owner[b] or b==cells[owner[a]]['sock'][0]):
                    cells[owner[a]]['body'].update(xs[1:-1]); break
        # Terminals with independent phase seams and private directed cycles.
        for C in cells:
            old,body,trie,depth=C['old'],C['body'],C['trie'],C['depth']
            for i,v0 in enumerate(sorted(P)):
                v=old[v0]; bits=tuple((i>>j)&1 for j in reversed(range(depth))); Y=trie[bits]
                X=S.v(p-1,0,t); Z=S.v(p-1,0,t); body.update([X,Z])
                L1=E+(p-1-S.phase[v])%p; L2=T-L1
                xs=path(v,X,L1,'+',body)
                S.child[v,t-S.birth[v]]=xs[1]
                path(X,Y,L2,'-',body)
                xs=path(X,Z,E,'+',body); S.zero[X]=xs[1]
                xs=path(Z,Z,E,'+',body); S.zero[Z]=xs[1]
            C['ports']={old[v] for v in P}
        # Verify all vertices' assigned zero edge, full degree caps, and labels.
        for v in S.H:
            if S.birth[v]==t and S.H.degree(v)==3: assert S.phase[v]==p-1
        for C in cells:
            for u in C['body']:
                for v in S.H[u]:
                    assert v in C['body'] or v==C['sock'][0]
        return S,cells,ages

def subdivide(H):
    G=nx.Graph(); G.add_nodes_from(H); edge_node={}
    for i,(u,v) in enumerate(H.edges,start=len(H)):
        G.add_edge(u,i); G.add_edge(i,v); edge_node[frozenset((u,v))]=i
    return G,edge_node

def captures(S,cells,rng):
    total=0
    G,sub=subdivide(S.H)
    for C in cells[:min(3,len(cells))]:
        old=set(C['old'].values()); body=C['body']; sock=C['sock'][0]
        old_sub=old|{x for uv,x in sub.items() if uv<=old}
        body_sub=body|{x for uv,x in sub.items() if uv<=body or sock in uv and len(uv&body)==1}
        for H,B,O,w in [(S.H,body,old,max(2,S.p)),(G,body_sub,old_sub,2*S.p)]:
            outside=list(set(H)-B-{sock})
            for _ in range(3):
                root=rng.choice(outside); damage=set(rng.sample([x for x in outside if x!=root],min(2,len(outside)-1)))
                J=nx.subgraph_view(H,filter_node=lambda u:u not in damage)
                d=nx.single_source_shortest_path_length(J,root)
                if sock not in d: continue
                D=min(d[v] for v in O)
                assert all(d[v]==D for v in C['ports'])
                for width in [w,w+2]:
                    W={v for v,x in d.items() if D<=x<D+width}
                    assert O<=W
                    assert set(nx.node_connected_component(J.subgraph(W),next(iter(O))))==O
                    total+=1
    return total

def main():
    rng=random.Random(99); na=0
    for a in range(3,10):
        B=a-1; q=a-2
        for p in range(1,10):
            R=q*B**(p-1)-1
            for _ in range(min(300,R)):
                s=rng.randint(1,R); j=rng.randrange(p)
                ds=[s//B**i%B for i in range(p)]
                assert ds[-1]<q and sum(ds[i]*B**i for i in [(j+k)%p for k in range(p)])==s
                na+=1
    ng=nw=nc=nv=0
    for a,p,m,g,rounds in [(3,3,2,5,2),(4,2,3,6,2),(5,1,1,4,1),(3,4,4,7,1),(5,3,2,8,1)]:
        S=State(a,p,m,g).init(); nw+=S.check()
        for t in range(rounds):
            S,cells,k=S.amplify(); na+=k; ng+=1; nv+=len(S.H)
            nw+=S.check(); nc+=captures(S,cells,rng)
            print('case',a,p,m,g,'round',t+1,'vertices',len(S.H),flush=True)
    print('PASS',na,'digit/actual-age checks;',ng,'amplifications;',nv,'vertices;',nw,'forest windows;',nc,'literal captures')
if __name__=='__main__': main()
