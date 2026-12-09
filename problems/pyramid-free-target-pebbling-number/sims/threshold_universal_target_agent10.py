"""Agent10: signed Hall potentials, max-closure, and parity/exponent DP.
Requires networkx for universal_number. Piece format (U,W,starts), U/W tuples
of global vertex indices, starts gives the first core neighbor of each leaf.
"""
from functools import lru_cache
import networkx as nx

def universal_split_potentials(a,m,neigh,sets=None):
    if sets is None:sets=[set(i for i in range(m) if bit>>i&1) for bit in range(1<<m)]
    phi=lambda z:z if z<0 else z//2
    P=[max(0,x)//2 for x in a[m:]]
    R=[max(0,-x) for x in a[m:]]
    for S in sets:
        inside=[set(N)<=S for N in neigh]
        FA=sum(a[i] if i in S else 2*phi(a[i]) for i in range(m))+sum((1 if yes else 2)*p-2*r for yes,p,r in zip(inside,P,R))
        FB=sum(a[i] if i in S else phi(a[i]) for i in range(m))+sum(p-(2 if yes else 1)*r for yes,p,r in zip(inside,P,R))
        if FA<0 or FB<0:return False
    return True

def mode_formula(D,m,neigh,S,typ):
    typv=['L' if i in S else ('O' if typ=='B' else 'H') for i in range(m)]
    typv += ['P' if set(N)<=S else ('O' if typ=='B' else 'H') for N in neigh]
    B=sum((2 if k in ('H','P') else 1)*d for k,d in zip(typv,D))-1
    best=-1; witness=None
    def consider(C):
        nonlocal best,witness
        if sum(C)>best:best=sum(C);witness=tuple(C)
    zeros=[int(d==0 and k!='L') for d,k in zip(D,typv)]
    if S:
        C=zeros.copy();C[next(iter(S))]+=B;consider(C)
    for i,(d,k) in enumerate(zip(D,typv)):
        if k not in ('O','P'):continue
        w=1 if k=='O' else 2
        if w*d>B:continue
        C=zeros.copy();C[i]=d+1+2*(B-w*d);consider(C)
    return best,witness

def closure(Sweights,leafweights,neigh,forced_in=(),forced_out=()):
    m=len(Sweights);n=m+len(neigh)
    if set(forced_in)&set(forced_out):return None
    inf=1+sum(abs(x) for x in Sweights)+sum(abs(x) for x in leafweights)
    G=nx.DiGraph()
    source=n;sink=n+1;G.add_nodes_from(range(n+2))
    for i,w in enumerate(list(Sweights)+list(leafweights)):
        if w>0:G.add_edge(source,i,capacity=w)
        elif w<0:G.add_edge(i,sink,capacity=-w)
    for j,N in enumerate(neigh,m):
        for u in N:G.add_edge(j,u,capacity=inf)
    for u in forced_in:G.add_edge(source,u,capacity=inf)
    for u in forced_out:G.add_edge(u,sink,capacity=inf)
    _,(L,R)=nx.minimum_cut(G,source,sink)
    S={i for i in L if i<m}
    if not set(forced_in)<=S or set(forced_out)&S:return None
    return S

def universal_number(D,m,neigh):
    n=len(D)
    if not any(D):return 0,None
    if n==1:return D[0],(D[0]-1,)
    total=sum(D); best=-1;wit=None
    def do(S,typ):
        nonlocal best,wit
        if S is None:return
        val,C=mode_formula(D,m,neigh,S,typ)
        if val>best:best,wit=val,C
    weights=[-int(d==0) for d in D[:m]]
    for u in range(m):do(closure(weights,D[m:],neigh,forced_in=(u,)),'B')
    leafweights=[2*d for d in D[m:]]
    for v,d in enumerate(D):
        if d and d==total:continue
        if v<m:
            do(closure(weights,leafweights,neigh,forced_out=(v,)),'B')
        elif not d:
            do(closure(weights,leafweights,neigh),'B')
        else:
            N=neigh[v-m]
            do(closure(weights,leafweights,neigh,forced_in=N),'B')
            for u in N:do(closure(weights,leafweights,neigh,forced_out=(u,)),'B')
    for u in range(m):do({u},'A')
    for w,N in enumerate(neigh,m):
        if D[w] and D[w]==total:continue
        do(set(N),'A')
    return best+1,wit

def threshold_modes(U,W,starts):
    m=len(U);neigh=[tuple(range(s,m)) for s in starts]
    modes=[]
    for s in [m]+sorted(set(starts)):
        S=set(range(s,m))
        for typ in ('B','A'):
            if not S and typ=='A':continue
            t=tuple('L' if i in S else ('O' if typ=='B' else 'H') for i in range(m)) + tuple('P' if set(N)<=S else ('O' if typ=='B' else 'H') for N in neigh)
            if t not in modes:modes.append(t)
    return modes

def threshold_piece_criterion(a,U,W,starts):
    phi=lambda z:z if z<0 else z//2
    for mode in threshold_modes(U,W,starts):
        s=0
        for z,typ in zip(a,mode):
            if typ=='L':s+=z
            elif typ=='O':s+=phi(z)
            elif typ=='H':s+=2*phi(z)
            else:s+=2*z if z<0 else z//2
        if s<0:return False
    return True

def threshold_block_inc(n,blocks):
    N=n+len(blocks);adj=[[] for _ in range(N)];kinds={};modes={}
    for b,(U,W,starts) in enumerate(blocks,n):
        vs=U+W
        mode=threshold_modes(U,W,starts);modes[b]=mode
        for j,v in enumerate(vs):
            adj[b].append(v);adj[v].append(b)
            kinds[b,v]=tuple(t[j] for t in mode)
    assert sum(map(len,adj))==2*(N-1)
    return adj,kinds,modes

def threshold_block_feasible(C,D,blocks):
    n=len(C); adj,kinds,modes=threshold_block_inc(n,blocks)
    @lru_cache(None)
    def a(v,b):
        return C[v]-D[v]+sum(sig(s,v) for s in adj[v] if s!=b)
    @lru_cache(None)
    def sig(b,v):
        U,W,starts=blocks[b-n];vs=U+W
        x=[0 if u==v else a(u,b) for u in vs]
        j=vs.index(v)
        def ok(t):
            x[j]=t
            return threshold_piece_criterion(x,U,W,starts)
        lo=-1;hi=1
        while ok(lo):lo*=2
        while not ok(hi):hi*=2
        while hi-lo>1:
            md=(lo+hi)//2
            if ok(md):hi=md
            else:lo=md
        return -hi
    return C[0]-D[0]+sum(sig(b,0) for b in adj[0])>=0

def threshold_parity_dp(D,blocks,smallbound=None):
    n=len(D);N=n+len(blocks)
    if not any(D):return 0,None
    if smallbound is None:smallbound=2*N+1
    adj,kinds,modes=threshold_block_inc(n,blocks)
    parent=[-2]*N;parent[0]=-1;order=[0]
    for u in order:
        for v in adj[u]:
            if v==parent[u]:continue
            assert parent[v]==-2
            parent[v]=u;order.append(v)
    children=[[v for v in adj[u] if v!=parent[u]] for u in range(N)]
    def desc(u,v):
        b,w=(u,v) if u>=n else (v,u)
        for mode,typ in enumerate(kinds[b,w]):
            for sign in (-1,1):
                packet=2 if typ=='H' and sign==1 else 1
                gain= (2 if typ in ('O','P') else 1) if sign==1 else (2 if typ in ('H','P') else 1)
                bonus=int(typ=='H' or (typ=='P' and sign==-1))
                for r in range(1+int(sign==1 and D[w]==0)):
                    for s in range(0,smallbound+1,packet):
                        for act in (0,1):
                            yield (mode,sign,r,s,act,gain,packet,bonus)
    opts={u:tuple(desc(u,parent[u])) for u in order[1:]}
    def contribution(u,d):
        if d is None:return (0,0,0,0)
        mode,sign,r,s,act,g,packet,bonus=d
        out=(u>=n)==(sign==1)
        val=-s if out else g*s
        val+=bonus-r*packet if u>=n else r*packet*g
        return act*int(out),act*int(not out),0 if u>=n else r,val
    def compatible(u,d,e,f):
        if not d[4]:return True
        out=(u>=n)==(d[1]==1)
        return e==f+(d[5]-1) if out else f==e+(d[5]-1)
    tabs=[None]*N
    for u in reversed(order):
        tab={}; isb=u>=n
        pdescs=opts[u] if parent[u]>=0 else (None,)
        for mode in range(len(modes[u])) if isb else (None,):
            pdlist=[d for d in pdescs if not isb or d[0]==mode]
            for e in range(N):
                states={(0,0,0,0):(0,())}
                for v in children[u]:
                    childbest={}
                    for cd in opts[v]:
                        if isb and cd[0]!=mode:continue
                        c=contribution(u,cd)
                        for f in range(N):
                            if not compatible(u,cd,e,f):continue
                            value=tabs[v].get((cd,f))
                            if value is not None and (c not in childbest or value[0]>childbest[c][0]):
                                childbest[c]=(value[0],(cd,f))
                    new={}
                    for (o,i,r,a),(score,choices) in states.items():
                        for (oo,ii,rr,aa),(val,choice) in childbest.items():
                            if o+oo>1 or (not isb and r+rr>int(D[u]==0)):continue
                            key=(o+oo,int(i or ii),r+rr,a+aa)
                            s=score+val
                            if key not in new or s>new[key][0]:
                                new[key]=(s,choices+(choice,))
                    states=new
                    if not states:break
                base=len(adj[u])-1 if isb else D[u]-1
                for pd in pdlist:
                    po,pi,pr,pa=contribution(u,pd);best=None
                    for (o,i,r,a),(score,choices) in states.items():
                        o+=po;i=int(i or pi);r+=pr;a+=pa
                        if o>1 or (o==0 and e!=0) or (not isb and r!=int(D[u]==0)):continue
                        total=base+a
                        if total<0 or (isb and total%2):continue
                        if isb and o==0 and (total or i):continue
                        c=0 if isb else total%2
                        value=score+c+(total-c)*(1<<e)
                        if best is None or value>best[0]:best=(value,choices)
                    if best is not None:tab[pd,e]=best
        tabs[u]=tab
    value,e=max((score,e) for (d,e),(score,_) in tabs[0].items())
    ed={};exps={0:e}
    def back(u,d,e):
        for v,(cd,f) in zip(children[u],tabs[u][d,e][1]):
            ed[v]=cd;exps[v]=f;back(v,cd,f)
    back(0,None,e)
    supply=[d-1 for d in D]+[len(adj[u])-1 for u in range(n,N)]
    outedge={};z={}
    for u,d in ed.items():
        v=parent[u];b,w=(u,v) if u>=n else (v,u)
        mode,sg,r,s,act,g,packet,bonus=d
        supply[b]+=bonus-r*packet;supply[w]+=r*packet*g
        tail,head=(b,w) if sg==1 else (w,b)
        supply[tail]-=s;supply[head]+=g*s
        z[b,w]=r*packet*g+(g*s if sg==1 else -s)
        if act:
            assert tail not in outedge
            outedge[tail]=(head,g,b,w,sg)
    c=[s%2 if u<n else 0 for u,s in enumerate(supply)]
    supply=[s-t for s,t in zip(supply,c)]
    assert all(s>=0 and s%2==0 for s in supply)
    indeg=[0]*N
    for v,g,b,w,sg in outedge.values():indeg[v]+=1
    queue=[u for u in range(N) if indeg[u]==0]
    stored=c[:n]
    for u in queue:
        if u in outedge:
            v,g,b,w,sg=outedge[u];amt=supply[u]
            supply[v]+=amt*g
            z[b,w]+=amt*g if sg==1 else -amt
            indeg[v]-=1
            if indeg[v]==0:queue.append(v)
        elif u<n:stored[u]+=supply[u]
        else:assert supply[u]==0
    assert len(queue)==N and sum(stored)==value
    for v in range(n):
        assert stored[v]==D[v]-1+sum(z[b,v] for b in adj[v])
    for b,(U,W,starts) in enumerate(blocks,n):
        assert not threshold_piece_criterion([z[b,v]-1 for v in U+W],U,W,starts)
    return value+1,tuple(stored)
