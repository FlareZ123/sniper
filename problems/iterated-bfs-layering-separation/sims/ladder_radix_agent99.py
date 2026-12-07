#!/usr/bin/env python3
"""Finite diagnostics for the graded-copy balanced-phase radix amplifier.
No finite computation is an assumption of the analytic theorem.
Python 3, NetworkX 3.6.1.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx


class State:
    def __init__(self,a,b,p,m,g):
        assert a>=3 and p>=1 and (b is None or b>=2 and p%2==0)
        self.a,self.b,self.p,self.m,self.g=a,b,p,m,g
        self.M=2*((m+1)//2)
        self.B=[self.cap(j)-1 for j in range(p)]
        self.W=[1]
        for b0 in self.B[:-1]: self.W.append(self.W[-1]*b0)
        self.R=(a-2)*self.W[-1]-1
        self.H=nx.Graph(); self.birth={}; self.phase={}; self.zero={}; self.child={}; self.lab={}; self.t=0
    def cap(self,j): return self.a if self.b is None or j%2 else self.b
    def v(self,j,lab,birth):
        v=len(self.H); self.H.add_node(v); self.phase[v]=j; self.lab[v]=lab; self.birth[v]=birth
        assert 0<=lab<=self.M
        if self.b is not None: assert (j+self.p-1)%2==lab%2
        return v
    def init(self):
        n=max(4,self.g,2*self.M); period=self.p if self.b is not None else 2*self.p
        n=((n+period-1)//period)*period
        for i in range(n):
            lab=min(i,2*self.M-i) if i<=2*self.M else i%2
            self.v((self.p-1+i)%self.p,lab,0)
        for i in range(n): self.H.add_edge(i,(i+1)%n); self.zero[i]=(i+1)%n
        return self
    def allowed(self,j): return range(1,self.B[j]-(j==self.p-1))
    def selected(self,v,t):
        age=t-self.birth[v]; j=self.phase[v]; w=self.W[j]
        return age>0 and age%w==0 and age//w in self.allowed(j)
    def ports(self,t):
        assert t==self.t+1 and t<=self.R
        P={v for v in self.H if self.selected(v,t)}
        assert P and self.p*len(P)<=7*len(self.H)
        assert max(nx.multi_source_dijkstra_path_length(self.H,P).values())<self.p
        for v in self.H:
            age=t-self.birth[v]; ds=[age//w%b for w,b in zip(self.W,self.B)]
            assert sum(d*w for d,w in zip(ds,self.W))==age and ds[-1]<self.B[-1]-1
            j=self.phase[v]; u=v; rem=age
            for k in range(self.p):
                i=(j+k)%self.p; assert self.phase[u]==i and self.birth[u]==t-rem
                s=ds[i]*self.W[i]
                if s and s==rem:
                    assert u in P; break
                z=self.zero[u] if not s else self.child[u,s]
                assert self.H.has_edge(u,z) and self.phase[z]==(i+1)%self.p and self.birth[z]==self.birth[u]+s
                u=z; rem-=s
            else: raise AssertionError('missing final port')
        return P
    def check(self):
        assert nx.is_connected(self.H) and max(nx.core_number(self.H).values())<=2
        if self.b is not None: assert nx.is_bipartite(self.H)
        cohort=defaultdict(Counter); events=0
        for v in self.H:
            j=self.phase[v]; z=self.zero[v]; t=self.birth[v]
            assert self.H.degree(v)<=self.cap(j) and 0<=t<=self.t
            assert self.H.has_edge(v,z) and t==self.birth[z] and self.phase[z]==(j+1)%self.p
            cohort[t][j]+=1
            for d in self.allowed(j):
                age=d*self.W[j]
                if t+age<=self.t:
                    u=self.child[v,age]
                    assert self.H.has_edge(v,u) and self.birth[u]==t+age and self.phase[u]==(j+1)%self.p
                    events+=1
        assert events==len(self.child)
        for c in cohort.values(): assert self.p*max(c.values())<=7*sum(c.values())
        assert max(self.lab.values())==self.M
        for u,v in self.H.edges:
            z=abs(self.lab[u]-self.lab[v]); assert z==1 if self.b is not None else z<=1
        nw=0
        for j in range(self.M-self.m+2):
            W=[v for v in self.H if j<=self.lab[v]<j+self.m]
            assert W and nx.is_forest(self.H.subgraph(W)); nw+=1
        if len(self.H)<1500: assert nx.girth(self.H)>=self.g
        return events,len(cohort),nw


def amplify(history):
    # history[j] is H_j, ending at its own local time j-2.
    r=max(history); src=history[r]; t=r-1; p=src.p; N=max(3,r)
    order=[r,r]+list(range(r-1,1,-1))
    if r==2: order.append(2)
    assert len(order)==N
    S=State(src.a,src.b,p,src.m,src.g); S.t=t
    E=max(4,src.g,2*src.M); E=((E+p-1)//p)*p
    macro=nx.Graph(); cells=[]; paths=0; interiors=0
    def new_macro():
        u=S.v(p-1,0,t); macro.add_node(u); return u
    def path(u,v,L,forward,body=None):
        nonlocal paths,interiors
        paths+=1; interiors+=L-1
        assert L>=E and L>=p and S.lab[v]==0
        d=S.lab[u]; top=S.M-d; base=2*S.M-d
        if S.b is not None: assert (L-d)%2==0
        xs=[u]
        for i in range(1,L):
            if i<=top: lab=d+i
            elif i<=base: lab=base-i
            else: lab=(i-base)%2 if S.b is not None else 0
            j=(S.phase[u]+(i if forward else -i))%p
            xs.append(S.v(j,lab,t))
        xs.append(v)
        if forward: assert (S.phase[u]+L)%p==S.phase[v]
        S.H.add_edges_from(zip(xs,xs[1:]))
        for i in range(1,L): S.zero[xs[i]]=xs[i+1] if forward else xs[i-1]
        if body is not None: body.update(xs[1:-1])
        return xs
    ports=0; ages=0
    for rank in order:
        H=history[rank]; P=H.ports(H.t+1); ports+=len(P); ages+=len(H.H); shift=t-1-H.t
        assert shift>=0
        old={v:S.v(H.phase[v],H.lab[v],H.birth[v]+shift) for v in H.H}
        S.H.add_edges_from((old[u],old[v]) for u,v in H.H.edges)
        S.zero.update({old[u]:old[v] for u,v in H.zero.items()})
        S.child.update({(old[u],s):old[v] for (u,s),v in H.child.items()})
        sock=[new_macro() for _ in range(N)]; macro.add_edges_from(zip(sock,sock[1:]))
        depth=(len(P)-1).bit_length(); trie={():new_macro()}
        for i in range(len(P)):
            bits=tuple((i>>k)&1 for k in reversed(range(depth)))
            for k in range(1,depth+1):
                pref=bits[:k]
                if pref not in trie: trie[pref]=new_macro(); macro.add_edge(trie[pref[:-1]],trie[pref])
        macro.add_edge(sock[0],trie[()])
        cells.append(dict(rank=rank,old=old,src=H,P=P,sock=sock,trie=trie,depth=depth,body=set(old.values())|set(trie.values())))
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
        old,body,trie,depth=C['old'],C['body'],C['trie'],C['depth']
        C['late']={}; C['ports']=set(); C['D0']=(depth+1)*E+2*E+p
        for i,v0 in enumerate(sorted(C['P'])):
            v=old[v0]; bits=tuple((i>>k)&1 for k in reversed(range(depth))); Y=trie[bits]
            X=S.v(p-1,0,t); Z=S.v(p-1,0,t); body.update([X,Z])
            L1=E+(p-1-S.phase[v])%p; eps=L1%2 if S.b is not None else 0; L2=2*E+p+eps-L1
            xs=path(v,X,L1,True,body); age=t-S.birth[v]
            assert S.selected(v,t) and (v,age) not in S.child
            S.child[v,age]=xs[1]
            if eps: C['late'][xs[1]]=v
            C['ports'].add(v)
            path(X,Y,L2,False,body)
            xs=path(X,Z,E,True,body); S.zero[X]=xs[1]
            xs=path(Z,Z,E,True,body); S.zero[Z]=xs[1]
    new=[v for v in S.H if S.birth[v]==t]; macros=len(new)-interiors
    assert macros<=2*paths and p*ports<=7*ages
    assert paths<=5*N*N+8*ports
    assert all(S.phase[v]==p-1 for v in new if S.H.degree(v)==3)
    for C in cells: assert all(y in C['body'] or y==C['sock'][0] for x in C['body'] for y in S.H[x])
    return S,cells,ages,ports,paths


def captures(S,cells,rng):
    count=0; mixed=0
    for C in cells:
        old=set(C['old'].values()); body=C['body']; sock=C['sock'][0]; late=set(C['late'])
        if late and len(late)<len(C['ports']): mixed+=1
        outside=list(set(S.H)-body-{sock}); root=rng.choice(outside)
        for damage in (set(),set(rng.sample([x for x in outside if x!=root],min(2,len(outside)-1)))):
            J=nx.subgraph_view(S.H,filter_node=lambda u:u not in damage)
            d=nx.single_source_shortest_path_length(J,root)
            if sock not in d: continue
            D=d[sock]+C['D0']; w=S.p+1 if S.b is not None else max(2,S.p)
            assert all(d[v]==D+(S.b is not None and S.phase[v]%2==0) for v in C['ports'])
            W={v for v,x in d.items() if D<=x<D+w}
            assert old<=W and set(nx.node_connected_component(J.subgraph(W),next(iter(old))))==old|late
            assert all(set(J[v])&W=={C['late'][v]} for v in late)
            count+=1
    return count,mixed


def ladder_count():
    count=0
    for r in range(2,15):
        ranks=[r,r]+list(range(r-1,1,-1)); N=r
        for d in range(r-1):
            for damaged in combinations(range(N),d):
                assert sum(j not in damaged and q>=r-d for j,q in enumerate(ranks))>=2
                count+=1
    return count


def main():
    rng=random.Random(9902); count=ladder_count(); na=ne=nb=nw=nc=nm=ng=nv=np=0
    for a,b,p,m,g,k in [(3,None,3,2,5,4),(5,None,1,1,4,4),(3,3,4,3,6,4),(4,5,2,3,7,4),(3,2,8,2,6,4),(5,None,11,4,8,4),(4,4,12,2,5,4)]:
        H=State(a,b,p,m,g).init(); hist={2:H}; e,b0,w=H.check(); ne+=e; nb+=b0; nw+=w
        for r in range(2,k):
            H,cells,ages,ports,paths=amplify(hist); hist[r+1]=H
            e,b0,w=H.check(); ne+=e; nb+=b0; nw+=w; na+=ages; np+=ports; ng+=1; nv+=len(H.H)
            c,mix=captures(H,cells,rng); nc+=c; nm+=mix
            print('case',a,b,p,m,g,'rank',r+1,'vertices',len(H.H),'ports',ports,'old order',ages,'paths',paths,flush=True)
    print('PASS',count,'graded damage states;',na,'age walks;',ne,'history events;',nb,'balanced cohorts;',np,'ports;',ng,'amplifications;',nv,'vertices;',nw,'forest windows;',nc,'literal captures;',nm,'mixed-port cells')
if __name__=='__main__': main()
