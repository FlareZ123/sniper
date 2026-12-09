#!/usr/bin/env python3
"""Finite diagnostics for the mixed-radix / pendant-capture theorem.
No finite computation is a premise of the unbounded graph proof.
Requires Python 3 and NetworkX 3.6.1 (girth function).
"""
from collections import deque
from functools import lru_cache
from itertools import combinations_with_replacement
import random
import networkx as nx


def rank_function(G,w):
    n=len(G); nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    nb=[sum(1<<idx[u] for u in G[v]) for v in nodes]
    def bits(S):
        while S:
            x=S&-S; yield x.bit_length()-1; S-=x
    def levels(S,x):
        seen=0; L=1<<x
        while L:
            yield L; seen|=L
            new=0
            for u in bits(L): new|=nb[u]
            L=new&S&~seen
    @lru_cache(None)
    def f(S):
        if S==0: return 0
        C=0
        for L in levels(S,(S&-S).bit_length()-1): C|=L
        if C!=S: return max(f(C),f(S^C))
        if all((nb[u]&S).bit_count()==S.bit_count()-1 for u in bits(S)): return 0
        best=min(f(S^(1<<u)) for u in bits(S))
        if best==0: return 1
        for x in bits(S):
            layers=list(levels(S,x))
            if len(layers)<=w: continue
            best=min(best,max(f(sum(layers[j:j+w])) for j in range(len(layers))))
            if best==0: break
        return best+1
    return f((1<<n)-1)


def pendant_tests():
    count=0
    for H in nx.graph_atlas_g():
        if not (1<=len(H)<=5 and nx.is_connected(H)): continue
        for leaves in (1,2):
            for anchors in combinations_with_replacement(list(H),leaves):
                G=H.copy()
                for i,u in enumerate(anchors,start=len(H)): G.add_edge(i,u)
                for w in range(1,5):
                    assert rank_function(G,w)>=rank_function(H,w),(H.edges,anchors,w)
                    count+=1
    return count


class Mixed:
    def __init__(self,a,b,p,m,g):
        assert p%2==0 and a>=3 and b>=2
        self.a,self.b,self.p,self.m,self.g=a,b,p,m,g
        self.M=2*((m+1)//2)
        self.B=[(a if j%2 else b)-1 for j in range(p)]
        self.W=[1]
        for d in self.B[:-1]: self.W.append(self.W[-1]*d)
        self.R=(a-2)*self.W[-1]-1
        self.H=nx.Graph(); self.birth={}; self.phase={}; self.zero={}; self.child={}; self.lab={}; self.t=0
    def v(self,j,lab,birth):
        v=len(self.H); self.H.add_node(v); self.phase[v]=j; self.lab[v]=lab; self.birth[v]=birth
        assert (j+self.p-1)%2==lab%2
        return v
    def init(self):
        n=max(4,self.g,2*self.M); n=((n+self.p-1)//self.p)*self.p
        for i in range(n): self.v((self.p-1+i)%self.p,min(i,n-i),0)
        for i in range(n): self.H.add_edge(i,(i+1)%n); self.zero[i]=(i+1)%n
        return self
    def selected(self,v,t):
        s=t-self.birth[v]; j=self.phase[v]; w=self.W[j]
        return s>0 and s%w==0 and 1<=s//w<self.B[j]-(j==self.p-1)
    def digits(self,s): return [s//w%b for w,b in zip(self.W,self.B)]
    def ports(self,t):
        assert 1<=t<=self.R
        P={v for v in self.H if self.selected(v,t)}
        assert P and max(nx.multi_source_dijkstra_path_length(self.H,P).values())<self.p
        for v in self.H:
            s=t-self.birth[v]; ds=self.digits(s); j=self.phase[v]
            assert sum(d*w for d,w in zip(ds,self.W))==s and ds[-1]<self.B[-1]-1
            u=v; rem=s
            for k in range(self.p):
                i=(j+k)%self.p; assert self.phase[u]==i and self.birth[u]==t-rem
                age=ds[i]*self.W[i]
                if age and age==rem:
                    assert u in P; break
                z=self.zero[u] if not age else self.child[u,age]
                assert self.H.has_edge(u,z) and self.phase[z]==(i+1)%self.p and self.birth[z]==self.birth[u]+age
                u=z; rem-=age
            else: raise AssertionError('no final event')
        return P
    def check(self):
        assert nx.is_connected(self.H) and nx.is_bipartite(self.H)
        assert max(nx.core_number(self.H).values())<=2
        for v in self.H:
            z=self.zero[v]
            assert self.H.degree(v)<=(self.a if self.phase[v]%2 else self.b)
            assert self.H.has_edge(v,z) and self.birth[v]==self.birth[z] and self.phase[z]==(self.phase[v]+1)%self.p
            assert self.lab[v]%2==(self.phase[v]+self.p-1)%2
        for (v,s),u in self.child.items():
            assert self.H.has_edge(v,u) and self.selected(v,self.birth[u])
            assert self.birth[u]==self.birth[v]+s and self.phase[u]==(self.phase[v]+1)%self.p
        assert all(abs(self.lab[u]-self.lab[v])==1 for u,v in self.H.edges)
        K=max(self.lab.values()); count=0
        for j in range(K-self.m+2):
            W=[v for v in self.H if j<=self.lab[v]<j+self.m]
            assert W and nx.is_forest(self.H.subgraph(W)); count+=1
        if len(self.H)<1500: assert nx.girth(self.H)>=self.g
        return count
    def amplify(self):
        t=self.t+1; P=self.ports(t); p=self.p; N=t+2
        S=Mixed(self.a,self.b,p,self.m,self.g); S.t=t
        K=max(self.lab.values()); E=max(4,self.g,2*self.M,K+self.M)
        E=((E+p-1)//p)*p; macro=nx.Graph(); cells=[]
        def new_macro():
            u=S.v(p-1,0,t); macro.add_node(u); return u
        def path(u,v,L,forward,body=None):
            d=S.lab[u]; assert S.lab[v]==0 and L>=d
            assert (L-d)%2==0
            xs=[u]
            for i in range(1,L):
                # Proper descending walk with zero/one padding; or a full excursion.
                lab=max(0,d-i) if i<=d else (i-d)%2
                if d==0: lab=min(i,2*self.M-i) if i<=2*self.M else i%2
                j=(S.phase[u]+(i if forward else -i))%p
                xs.append(S.v(j,lab,t))
            xs.append(v)
            if forward: assert (S.phase[u]+L)%p==S.phase[v]
            S.H.add_edges_from(zip(xs,xs[1:]))
            for i in range(1,L): S.zero[xs[i]]=xs[i+1] if forward else xs[i-1]
            if body is not None: body.update(xs[1:-1])
            return xs
        for i in range(N):
            old={v:S.v(self.phase[v],self.lab[v]+self.M,self.birth[v]) for v in self.H}
            S.H.add_edges_from((old[u],old[v]) for u,v in self.H.edges)
            S.zero.update({old[u]:old[v] for u,v in self.zero.items()})
            S.child.update({(old[u],s):old[v] for (u,s),v in self.child.items()})
            sock=[new_macro() for _ in range(N)]; macro.add_edges_from(zip(sock,sock[1:]))
            depth=(len(P)-1).bit_length(); trie={():new_macro()}
            for j in range(len(P)):
                bits=tuple((j>>k)&1 for k in reversed(range(depth)))
                for k in range(1,depth+1):
                    prefix=bits[:k]
                    if prefix not in trie: trie[prefix]=new_macro(); macro.add_edge(trie[prefix[:-1]],trie[prefix])
            macro.add_edge(sock[0],trie[()])
            cells.append(dict(old=old,sock=sock,trie=trie,depth=depth,body=set(old.values())|set(trie.values())))
        for i in range(N):
            for j in range(i+1,N): macro.add_edge(cells[i]['sock'][j],cells[j]['sock'][i+1])
        cyc=nx.cycle_basis(macro)[0]; target={u:cyc[(i+1)%len(cyc)] for i,u in enumerate(cyc)}
        dist=nx.multi_source_dijkstra_path_length(macro,cyc)
        for u in macro:
            if u not in target: target[u]=next(v for v in macro[u] if dist[v]<dist[u])
        owner={v:i for i,C in enumerate(cells) for v in C['trie'].values()}
        for u,v in macro.edges:
            if target[v]==u: u,v=v,u
            xs=path(u,v,E,True)
            if target[u]==v: S.zero[u]=xs[1]
            for x,y in [(u,v),(v,u)]:
                if x in owner and (owner.get(y)==owner[x] or y==cells[owner[x]]['sock'][0]):
                    cells[owner[x]]['body'].update(xs[1:-1]); break
        for C in cells:
            old,body,trie,depth=C['old'],C['body'],C['trie'],C['depth']; C['late']={}; C['ports']=set(); C['D0']=(depth+1)*E+2*E+p
            for i,v0 in enumerate(sorted(P)):
                v=old[v0]; bits=tuple((i>>j)&1 for j in reversed(range(depth))); Y=trie[bits]
                X=S.v(p-1,0,t); Z=S.v(p-1,0,t); body.update([X,Z])
                L1=E+(p-1-S.phase[v])%p; eps=L1%2; L2=2*E+p+eps-L1
                xs=path(v,X,L1,True,body); S.child[v,t-S.birth[v]]=xs[1]
                if eps: C['late'][xs[1]]=v
                C['ports'].add(v)
                path(X,Y,L2,False,body)
                xs=path(X,Z,E,True,body); S.zero[X]=xs[1]
                xs=path(Z,Z,E,True,body); S.zero[Z]=xs[1]
        for v in S.H:
            if S.birth[v]==t and S.H.degree(v)==3: assert S.phase[v]==p-1
        for C in cells:
            assert all(y in C['body'] or y==C['sock'][0] for x in C['body'] for y in S.H[x])
        return S,cells,len(self.H),{self.phase[x]%2 for x in P}


def captures(S,cells,rng):
    count=0; leaf_count=0; mixed=0
    for C in cells[:min(3,len(cells))]:
        H=S.H; old=set(C['old'].values()); body=C['body']; sock=C['sock'][0]; late=set(C['late'])
        if late and len(late)<len(C['ports']): mixed+=1
        outside=list(set(H)-body-{sock})
        for _ in range(3):
            root=rng.choice(outside); damage=set(rng.sample([x for x in outside if x!=root],min(2,len(outside)-1)))
            J=nx.subgraph_view(H,filter_node=lambda u:u not in damage)
            d=nx.single_source_shortest_path_length(J,root)
            if sock not in d: continue
            D=d[sock]+C['D0']
            assert all(d[v]==D+(S.phase[v]%2==0) for v in C['ports'])
            for width in [S.p+1,S.p+3]:
                W={v for v,x in d.items() if D<=x<D+width}
                assert old<=W
                component=set(nx.node_connected_component(J.subgraph(W),next(iter(old))))
                assert component==old|late
                assert all(set(J[v])&component=={C['late'][v]} for v in late)
                count+=1; leaf_count+=len(late)
    return count,leaf_count,mixed


def main():
    rng=random.Random(9901); nd=0
    for a in range(3,8):
        for b in range(2,8):
            for p in (2,4,6,8):
                S=Mixed(a,b,p,2,4)
                for _ in range(min(300,S.R)):
                    s=rng.randint(1,S.R); ds=S.digits(s); j=rng.randrange(p)
                    assert sum(ds[i]*S.W[i] for i in [(j+k)%p for k in range(p)])==s and ds[-1]<S.B[-1]-1
                    nd+=1
    np=pendant_tests(); ages=nd; ng=nv=nw=nc=nl=nm=0
    for a,b,p,m,g,rounds in [(3,2,4,2,4,1),(3,3,4,2,5,2),(4,5,2,3,7,2),(3,4,4,4,8,2),(5,3,2,1,6,2)]:
        S=Mixed(a,b,p,m,g).init(); nw+=S.check()
        for _ in range(rounds):
            S,cells,k,sides=S.amplify(); ages+=k; ng+=1; nv+=len(S.H); nw+=S.check()
            c,l,q=captures(S,cells,rng); nc+=c; nl+=l; nm+=q
            print('case',a,b,p,m,g,'round',S.t,'vertices',len(S.H),'port sides',sides,'mixed cells',q,flush=True)
    print('PASS',np,'exact pendant-rank checks;',ages,'digit/actual-age checks;',ng,'amplifications;',nv,'vertices;',nw,'proper forest windows;',nc,'literal captures;',nl,'captured leaves;',nm,'mixed-port cells')
if __name__=='__main__': main()
