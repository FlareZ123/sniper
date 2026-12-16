#!/usr/bin/env python3
"""Class-local signed deviation factors, exact integer constructions.

Dependencies: networkx, the sibling deviation-factor and path-switch checkers.
The Gomory-Hu tree supplies 3-edge classes even for non-Eulerian reserves.
"""
from collections import defaultdict, deque
from random import Random
import networkx as nx
from palette_deviation_factor_agent36 import parity_factor, degrees, BranchingExample
from palette_path_switch_agent36 import incidence, components, red_parity, vertex_spins


def class_support(n,E,base,lc,cc,cap,k,bad):
    """One parity factor for local budgets and connected-component parity."""
    L=len(k); C=len(bad); T=[sum(k[j] for j in range(L) if cc[j]==i) for i in range(C)]
    b=[(T[i]-bad[i])%2 for i in range(C)]
    edges=list(E);lo=list(base)+list(k)+b;hi=list(base)+list(k)+T
    for j in range(L):edges += [(n+j,n+L+cc[j])]*k[j]
    for v in range(n):
        t=min(cap[v],k[lc[v]]);lo[v]+=t;hi[v]+=t
        for _ in range(t):
            w=len(lo);lo.append(1);hi.append(1)
            edges += [(v,n+lc[v]),(n+lc[v],w),(w,v)]
    sel=parity_factor(len(lo),edges,lo,hi)
    if sel is None:return None
    F={i for i in sel if i<len(E)}
    D=[x-y for x,y in zip(degrees(n,E,F),base)]
    check_budget(D,lc,cc,cap,k,bad)
    return F,D


def check_budget(D,lc,cc,cap,k,bad):
    cost=[0]*len(k);par=[0]*len(bad)
    for v,x in enumerate(D):
        assert abs(x)<=cap[v]
        cost[lc[v]]+=abs(x);par[cc[lc[v]]]^=x%2
    assert all(x<=y for x,y in zip(cost,k)) and par==list(bad)
    return cost


def brute(n,E,base,lc,cc,cap,k,bad):
    for mask in range(1<<len(E)):
        F={i for i in range(len(E)) if mask>>i&1}
        D=[x-y for x,y in zip(degrees(n,E,F),base)]
        if any(abs(x)>y for x,y in zip(D,cap)):continue
        cost=[0]*len(k);par=[0]*len(bad)
        for v,x in enumerate(D):cost[lc[v]]+=abs(x);par[cc[lc[v]]]^=x%2
        if par==list(bad) and all(x<=y for x,y in zip(cost,k)):return F,D
    return None


def base_parity(n,E,q):
    A=incidence(n,E);seen=set();p=list(q);s=[-1]*len(E)
    for root in range(n):
        if root in seen:continue
        seen.add(root);order=[root];parent={}
        for v in order:
            for w,e in A[v]:
                if w not in seen:seen.add(w);order.append(w);parent[w]=(v,e)
        for v in reversed(order[1:]):
            if p[v]:
                w,e=parent[v];s[e]=1;p[v]=0;p[w]^=1
        assert p[root]==0
    assert red_parity(n,E,s)==list(q)
    return s


class Reserve:
    def __init__(self,n,R,pins,root_vertices=None):
        self.n=n;self.R=list(R);self.pins=set(pins);self.d=degrees(n,R)
        assert all(self.d[v]%2==0 for v in pins)
        self.cid,self.comps=components(n,R)
        g=nx.Graph();g.add_nodes_from(range(n))
        for u,v in R:g.add_edge(u,v,capacity=(g[u][v]['capacity'] if g.has_edge(u,v) else 0)+1)
        self.L=[];self.cc=[];self.lc=[-1]*n;self.roots=[]
        for i,C in enumerate(self.comps):
            start=len(self.L)
            if len(C)==1: groups=[C]
            else:
                t=nx.gomory_hu_tree(g.subgraph(C),capacity='capacity')
                assert min(x['weight'] for _,_,x in t.edges(data=True))>=2
                t.remove_edges_from([(u,v) for u,v,x in t.edges(data=True) if x['weight']<3])
                groups=[sorted(X) for X in nx.connected_components(t)]
            for X in groups:
                j=len(self.L);self.L.append(X);self.cc.append(i)
                for v in X:self.lc[v]=j
            rv=root_vertices[i] if root_vertices is not None else C[0]
            self.roots.append(self.lc[rv]);assert self.lc[rv]>=start
        # Quotient cactus edge blocks, including two-parallel-edge digons.
        Q=nx.Graph();Q.add_nodes_from(range(len(self.L)))
        cross=defaultdict(list);self.internal=[[] for _ in self.L]
        for e,(u,v) in enumerate(R):
            a,b=self.lc[u],self.lc[v]
            if a==b:self.internal[a].append(e)
            else:
                k=tuple(sorted((a,b)));cross[k].append(e);Q.add_edge(*k)
        self.blocks=[];self.at=[{} for _ in self.L];tree=nx.Graph();tree.add_nodes_from(range(len(self.L)))
        for block in nx.biconnected_component_edges(Q):
            ids=[e for a,b in block for e in cross[tuple(sorted((a,b)))]]
            B=len(self.blocks);self.blocks.append(ids);bn=len(self.L)+B
            A=defaultdict(list)
            for e in ids:
                u,v=R[e];A[self.lc[u]].append((u,e));A[self.lc[v]].append((v,e))
            assert all(len(x)==2 for x in A.values()),A
            for j,x in A.items():self.at[j][B]=x;tree.add_edge(j,bn)
        assert nx.is_forest(tree)
        self.parent=[None]*len(self.L);self.order=[]
        for j in self.roots:
            self.order.append(j)
            for a,b in nx.bfs_edges(tree,j):
                if b<len(self.L):self.parent[b]=a-len(self.L);self.order.append(b)
        assert sorted(self.order)==list(range(len(self.L)))
        self.k=[];self.cap=[0]*n;self.strength=[]
        for j,X in enumerate(self.L):
            P=self.pins.intersection(X);B=self.parent[j]
            inherited=self.at[j][B] if B is not None else []
            h={v:sum(w==v for w,_ in inherited) for v in P};b=sum(h.values())
            if len(X)==1:
                v=X[0];k=int(bool(P) and B is None and self.d[v]>=2)
                self.k.append(k);self.cap[v]=k;self.strength.append(0);continue
            # Compressed unsigned nonloop graph: retain original edges and
            # replace each incident cactus cycle by a virtual pair.
            G=nx.Graph();G.add_nodes_from(X)
            pair=[R[e] for e in self.internal[j]]+[(p[0][0],p[1][0]) for p in self.at[j].values()]
            for u,v in pair:
                if u!=v:G.add_edge(u,v,weight=(G[u][v]['weight'] if G.has_edge(u,v) else 0)+1)
            ell=nx.stoer_wagner(G,weight='weight')[0];assert ell>=3
            lam=ell-int(bool(inherited) and inherited[0][0]!=inherited[1][0]);assert lam>=2
            self.strength.append(ell)
            k=max(0,((lam+1 if len(P)<len(X) else 3)-b)//2) if P else 0
            self.k.append(k)
            for v in P:
                self.cap[v]=min(k,self.d[v]//2-h[v]);assert self.cap[v]>=0

    def realize(self,q,D):
        """Construct R-edge spins by signed class compression and tree gluing."""
        n,R=self.n,self.R;S=base_parity(n,R,q);out=[None]*len(R);flip={}
        assert all(q[v]==(self.d[v]//2+D[v])%2 for v in self.pins)
        assert all(abs(D[v])<=self.cap[v] for v in range(n))
        for j,X in enumerate(self.L):assert sum(abs(D[v]) for v in X)<=self.k[j]
        def setblock(B,port,x,y):
            e,f=port[0][1],port[1][1];z=x*S[e]
            assert y*S[f]==z and (B not in flip or flip[B]==z)
            flip[B]=z
            for a in self.blocks[B]:
                assert out[a] is None or out[a]==z*S[a];out[a]=z*S[a]
        for j in self.order:
            X=self.L[j];B=self.parent[j]
            if B is not None:assert B in flip
            fixed={v:[] for v in X}
            if B is not None:
                for v,e in self.at[j][B]:fixed[v].append(out[e])
            if len(X)==1:
                v=X[0];pos=[];neg=[]
                for A,port in self.at[j].items():
                    if A==B:continue
                    e,f=port[0][1],port[1][1]
                    (pos if S[e]==S[f] else neg).append((A,port))
                if v in self.pins:
                    t=2*D[v]-sum(fixed[v]);a=2*len(pos)+t
                    assert a%4==0 and 0<=a//4<=len(pos),(v,q[v],D[v],fixed[v],pos)
                    nr=a//4
                else:nr=0
                for i,(A,port) in enumerate(pos):
                    x=1 if i<nr else -1;setblock(A,port,x,x)
                for A,port in neg:setblock(A,port,1,-1)
                continue
            ix={v:i for i,v in enumerate(X)};edges=[];lo=[];hi=[];record=[]
            for v in X:
                d=self.d[v]-len(fixed[v]);p=(q[v]-sum(s==1 for s in fixed[v]))%2
                if v in self.pins:
                    z=2*D[v]-sum(fixed[v]);assert abs(z)<=d and (d+z)%2==0
                    a=(d+z)//2;assert a%2==p;lo.append(a);hi.append(a)
                else:lo.append(p);hi.append(d-(d-p)%2)
            for e in self.internal[j]:
                u,v=R[e];record.append(('edge',e,len(edges)));edges.append((ix[u],ix[v]))
            for A,port in self.at[j].items():
                if A==B:continue
                (v,e),(w,f)=port;sgn=S[e]*S[f];x=len(edges)
                if v!=w and sgn==1:
                    edges.append((ix[v],ix[w]));y=x
                else:
                    a=len(lo);lo.append(1 if sgn==-1 else 0);hi.append(1 if sgn==-1 else 2)
                    edges.extend([(ix[v],a),(a,ix[w])]);y=x+1
                record.append(('block',A,port,x,y))
            chosen=parity_factor(len(lo),edges,lo,hi)
            assert chosen is not None,('local failure',X,self.k[j],lo,hi,edges,D)
            for rec in record:
                if rec[0]=='edge':_,e,x=rec;out[e]=1 if x in chosen else -1
                else:
                    _,A,port,x,y=rec;setblock(A,port,1 if x in chosen else -1,1 if y in chosen else -1)
        assert all(s in (-1,1) for s in out)
        assert red_parity(n,R,out)==list(q)
        z=vertex_spins(n,R,out);assert all(z[v]==2*D[v] for v in self.pins)
        return out


def repair(n,E,R,p,target,forced=None):
    ds=degrees(n,E);dR=degrees(n,R);base=[0]*n
    for v,z in target.items():
        assert (ds[v]-z)%2==0 and (z-2*p[v]+ds[v]+dR[v])%4==0
        base[v]=(ds[v]-z)//2
    A=Reserve(n,R,target);q0=[(p[v]-ds[v]+base[v])%2 for v in range(n)]
    bad=[sum(q0[v] for v in C)%2 for C in A.comps]
    if forced is None:
        got=class_support(n,E,base,A.lc,A.cc,A.cap,A.k,bad)
        if got is None:return None
        F,D=got
    else:F=forced;D=[x-y for x,y in zip(degrees(n,E,F),base)]
    cost=check_budget(D,A.lc,A.cc,A.cap,A.k,bad)
    q=[(a+b)%2 for a,b in zip(q0,D)];s=A.realize(q,D)
    out=[-1 if i in F else 1 for i in range(len(E))]+s
    assert red_parity(n,E+R,out)==list(p)
    spin=vertex_spins(n,E+R,out);assert all(spin[v]==z for v,z in target.items())
    return out,A,cost


def gadget_trials():
    rng=Random(3612074);yes=0
    for _ in range(600):
        n=rng.randrange(2,8);E=[tuple(rng.sample(range(n),2)) for _ in range(rng.randrange(11))]
        L=rng.randrange(1,n+1);lc=[i%L for i in range(n)];rng.shuffle(lc)
        C=rng.randrange(1,L+1);cc=[i%C for i in range(L)];rng.shuffle(cc)
        base=[rng.randrange(-1,d+2) for d in degrees(n,E)]
        cap=[rng.randrange(4) for _ in range(n)];k=[rng.randrange(5) for _ in range(L)];bad=[rng.randrange(2) for _ in range(C)]
        a=class_support(n,E,base,lc,cc,cap,k,bad);b=brute(n,E,base,lc,cc,cap,k,bad)
        assert (a is None)==(b is None);yes+=a is not None
    return yes


def random_trials():
    rng=Random(3612075);done=odd=multi=0;tokens=0;maxcost=0
    for _ in range(300):
        n=0;R=[];groups=[]
        for j in range(rng.randrange(2,9)):
            size=rng.randrange(1,6);X=list(range(n,n+size));n+=size;groups.append(X)
            if size==2:R += [(X[0],X[1])]*rng.randrange(3,8)
            elif size>=3:
                R += [(X[i],X[(i+1)%size]) for i in range(size)]*2
                R += [tuple(rng.sample(X,2)) for _ in range(rng.randrange(6))]
            if j and rng.randrange(5):
                Y=rng.choice(groups[:-1]);R += [(rng.choice(X),rng.choice(Y)) for _ in range(2)]
        d=degrees(n,R);eligible=[v for v in range(n) if d[v]%2==0]
        if not eligible:continue
        P=set(rng.sample(eligible,rng.randrange(1,len(eligible)+1)))
        A=Reserve(n,R,P);D=[0]*n;q=[rng.randrange(2) for _ in range(n)]
        for j,X in enumerate(A.L):
            for _ in range(A.k[j]):
                if rng.randrange(3):
                    v=rng.choice(X);z=D[v]+rng.choice([-1,1])
                    if abs(z)<=A.cap[v]:D[v]=z
        for v in P:q[v]=(d[v]//2+D[v])%2
        ok=True
        for C in A.comps:
            if sum(q[v] for v in C)%2:
                free=[v for v in C if v not in P]
                if free:q[free[0]]^=1
                else:ok=False;break
        if not ok:continue
        A.realize(q,D);done+=1;odd+=any(x%2 for x in d);multi+=len(A.L)>len(A.comps)
        tokens+=sum(map(abs,D));maxcost=max(maxcost,sum(map(abs,D)))
    return done,odd,multi,tokens,maxcost


def lowcut_example(r):
    # Use the same K, odd flip and explicit negative supports as before;
    # new private cycle groups with >=4 spokes, joined by length-3 digons.
    ex=BranchingExample(r,dense=True);K=sorted(ex.K);nk=len(K)
    E=[(u,v) for u,v in ex.edges if u in ex.K and v in ex.K];c=ex.c[:nk]
    want=[0]*2+[1]*(2*r)+[0]*(r+1)+[1]*(2*r)+[1];d=degrees(nk,E)
    cnt=[4+(2*want[v]-d[v]-4)%4 for v in K]
    aR=list(range(2,2*r+2));b0=2*r+2;Y=5*r+2;z=5*r+3
    pairs=[(aR[-2],Y),(aR[-1],z)];marked={v for p in pairs for v in p}
    groups=[(v,) for v in K if v not in marked]+pairs;roots=[]
    for group in groups:
        st=len(c);stubs=[v for v in group for _ in range(cnt[v])];L=len(stubs);assert L%2==0
        c += [i%2 for i in range(L)];E += [(st+i,st+(i+1)%L) for i in range(L)]
        E += [(v,st+i) for i,v in enumerate(stubs)];roots.append(st)
    hub=roots[groups.index((b0,))]
    for x in roots:
        if x==hub:continue
        for _ in range(2):
            a=len(c);c += [0,1];E += [(hub,a),(a,a+1),(a+1,x)]
    n=len(c);d=degrees(n,E);H=[(u,v) for u,v in E if d[u]%2==d[v]%2]
    assert len(set(tuple(sorted(e)) for e in E))==len(E)
    assert all(c[u]!=c[v] for u,v in H) and all(len(C)%2==0 for C in components(n,H)[1])
    assert sum(c)%2==0 and sum(x//2 for x in d)%2==1
    for orient in (0,1):
        cp=[(a^(orient and v in ex.K)^(v in ex.U)) for v,a in enumerate(c)]
        p=[(cp[v]-d[v]//2)%2 for v in range(n)];assert sum(p)%2==0
        D0=[];D1=[]
        for u,v in H:
            if cp[u]==cp[v]:
                assert (d[u]-d[v])%4==2;(D1 if cp[u] else D0).append((u,v))
        S=set(D1);R=[e for e in E if e not in S];target={v:0 for e in D0 for v in e};target.update({v:2 for e in D1 for v in e})
        F0={tuple(sorted(e)) for e in (ex.FB if orient else ex.FA)}
        F={i for i,e in enumerate(D1) if tuple(sorted(e)) in F0}
        ans=repair(n,D1,R,p,target,forced=F);assert ans is not None
        spin,A,cost=ans;W=[2*d[v]+a for v,a in enumerate(vertex_spins(n,D1+R,spin))]
        assert all((W[u]-W[v])%8 for u,v in E)
        need=(r-1 if orient else 2*r-2)
        assert len(A.comps)==1 and sum(cost)==need and need>1
        assert sum(x>0 for x in cost)==need # each deviation in a separate class
        print('lowcut',r,orient,'n,m',n,len(E),'classes',len(A.L),'cost',sum(cost),'charged',sum(x>0 for x in cost),'budget',sum(A.k),flush=True)
    return len(E)*2


if __name__=='__main__':
    print('PASS 600 class gadget/brute comparisons; feasible',gadget_trials(),flush=True)
    print('PASS randomized signed residual constructions:',random_trials(),flush=True)
    print('PASS low-cut literal edge comparisons:',sum(lowcut_example(r) for r in (4,6,8,12,16)),flush=True)
