"""Constructive exact regression for residue splitting-off; Python 3 + networkx."""
from collections import defaultdict, deque
from dataclasses import dataclass
from itertools import combinations
import random
import networkx as nx

@dataclass(frozen=True)
class Edge:
    u: int
    v: int
    t: int
    def end(self,i): return (self.u,self.v)[i]

def graph(V,E):
    g=nx.MultiGraph();g.add_nodes_from(V)
    for k,e in E.items():g.add_edge(e.u,e.v,key=k)
    return g

def bridgeless(V,E):
    g=graph(V,E)
    return nx.is_connected(g) and not any(nx.bridges(g))

def incidences(E):
    I=defaultdict(list)
    for k,e in E.items():
        I[e.u].append((k,0));I[e.v].append((k,1))
    return I

def check_assignment(V,E,A,target,r):
    assert set(A)==set(E)
    assert all(0<=a<r and 0<=b<r and (a+b-e.t)%r==0 for k,e in E.items() for a,b in (A[k],))
    I=incidences(E)
    assert all((sum(A[k][j] for k,j in I[v])-target[v])%r==0 for v in V)

def reverse_ears(V,E,target,r,B):
    """Assign residue constraints with at most two incidences in B per vertex."""
    V=set(V);I=incidences(E);seen={min(V)};used=set();ears=[]
    while seen!=V:
        C=set();root=min(V-seen);C.add(root);Q=[root]
        for v in Q:
            for k,j in I[v]:
                w=E[k].end(1-j)
                if w not in seen and w not in C:C.add(w);Q.append(w)
        boundary=[(k,j) for v in sorted(C) for k,j in I[v] if E[k].end(1-j) in seen]
        assert len(boundary)>=2
        (f,j),(h,l)=boundary[:2]
        a,b=E[f].end(j),E[h].end(l)
        pred={a:None};Q=[a]
        for v in Q:
            if b in pred:break
            for k,i in I[v]:
                w=E[k].end(1-i)
                if w in C and w not in pred:pred[w]=(v,k,i);Q.append(w)
        p=[];w=b
        while w!=a:
            v,k,i=pred[w];p.append((k,i));w=v
        p=[(f,1-j)]+p[::-1]+[(h,l)]
        assert all(k not in used for k,_ in p)
        used.update(k for k,_ in p);ears.append(p)
        seen.update(E[k].end(i) for k,i in p);seen.update(E[k].end(1-i) for k,i in p)
    ears.extend([(k,0)] for k in sorted(E) if k not in used)
    A={};S=defaultdict(int)
    for p in reversed(ears):
        for z in range(r):
            if z in B:continue
            v=z;candidate=[]
            for k,i in p:
                w=(E[k].t-v)%r
                candidate.append((k,i,v,w))
                j=E[k].end(1-i)
                v=(target[j]-S[j]-w)%r
            if candidate[-1][3] not in B:break
        else:raise AssertionError('no endpoint value')
        for k,i,v,w in candidate:
            assert k not in A
            A[k]=(v,w) if i==0 else (w,v)
            S[E[k].end(i)]+=v;S[E[k].end(1-i)]+=w
    check_assignment(V,E,A,target,r)
    assert all(sum(A[k][j] in B for k,j in I[v])<=2 for v in V)
    return A

def cycle_order(V,E):
    """One connected 2-regular multigraph, retaining edge IDs."""
    I=incidences(E);v=min(V);p=[];used=set()
    while len(used)<len(E):
        k,j=next((k,j) for k,j in I[v] if k not in used)
        p.append((k,j));used.add(k);v=E[k].end(1-j)
    assert v==min(V)
    return p

def cycle_assign(p,E,target,r,z):
    A={};v=z
    for k,j in p:
        w=(E[k].t-v)%r
        A[k]=(v,w) if j==0 else (w,v)
        v=(target[E[k].end(1-j)]-w)%r
    assert v==z
    return A

def cubic_assign(V,E,r,D):
    I=incidences(E)
    assert all(len(I[v])==3 for v in V)
    g=graph(V,E);s=nx.Graph(g)
    M=nx.max_weight_matching(s,maxcardinality=True)
    assert len(M)*2==len(V)
    mids={min(k for k,e in E.items() if {e.u,e.v}=={u,v}) for u,v in M}
    F={k:e for k,e in E.items() if k not in mids}
    comps=list(nx.connected_components(graph(V,F)))
    C={v:i for i,S in enumerate(comps) for v in S}
    Q={k:Edge(C[e.u],C[e.v],e.t) for k,e in E.items() if k in mids}
    target={i:(-len(S)-sum(e.t for e in F.values() if e.u in S))%r for i,S in enumerate(comps)}
    T=2*r-1-D;B=set(range(max(0,2*D-2*r+3),min(r-1,T-1)+1))
    assert 2*len(B)<r
    A=reverse_ears(set(range(len(comps))),Q,target,r,B)
    cm={}
    for k in mids:
        e=E[k];cm[e.u]=A[k][0];cm[e.v]=A[k][1]
    for S in comps:
        local={k:e for k,e in F.items() if e.u in S}
        p=cycle_order(S,local); tar={v:(-1-cm[v])%r for v in S}
        for z in range(r):
            a=cycle_assign(p,local,tar,r,z)
            if all(sum(arms)==r-1 or max(arms)>=T for v in S for arms in ([cm[v]]+[a[k][j] for k,j in I[v] if k not in mids],)):break
        else:raise AssertionError('bad shift')
        A.update(a)
    check_assignment(V,E,A,{v:r-1 for v in V},r)
    return A

def solve(V,E,r):
    """Return original edge-incidence residues and original hub arm-pair schedule."""
    V=set(V);E=dict(E);original=dict(E);allV=set(V);ops=[];nxt=max(E,default=-1)+1
    token={k:((k,0),(k,1)) for k in E};paired=defaultdict(list)
    while True:
        I=incidences(E);v=next((v for v in sorted(V) if len(I[v])>=4),None)
        if v is None:break
        for (f,j),(h,l) in combinations(I[v],2):
            if f==h:continue
            e,g=E[f],E[h]
            new=Edge(e.end(1-j),g.end(1-l),(e.t+g.t)%r)
            cand={k:z for k,z in E.items() if k not in (f,h)};cand[nxt]=new
            if bridgeless(V,cand):break
        else:raise AssertionError('no splitting pair')
        paired[v].append((token[f][j],token[h][l]))
        token[nxt]=(token[f][1-j],token[h][1-l]);ops.append((nxt,f,j,e,h,l,g,0))
        E=cand;nxt+=1
    I=incidences(E);residual={v:tuple(token[k][j] for k,j in I[v]) for v in V}
    D=r+(r-2)//6
    if all(len(I[v])==2 for v in V):
        A=cycle_assign(cycle_order(V,E),E,{v:r-1 for v in V},r,0)
    else:
        while True:
            I=incidences(E);v=next((v for v in sorted(V) if len(I[v])==2),None)
            if v is None:break
            (f,j),(h,l)=I[v];assert f!=h
            e,g=E[f],E[h];new=Edge(e.end(1-j),g.end(1-l),(e.t+g.t+1)%r)
            E={k:z for k,z in E.items() if k not in (f,h)};E[nxt]=new
            V.remove(v);ops.append((nxt,f,j,e,h,l,g,r-1));nxt+=1
            assert bridgeless(V,E)
        A=cubic_assign(V,E,r,D)
    for k,f,j,e,h,l,g,target in reversed(ops):
        x,y=A.pop(k);a=(e.t-x)%r;b=(g.t-y)%r
        assert (a+b-target)%r==0
        A[f]=(a,x) if j==0 else (x,a);A[h]=(b,y) if l==0 else (y,b)
    check_assignment(allV,original,A,{v:r-1 for v in allV},r)
    for v in allV:
        for p,q in paired[v]:assert (A[p[0]][p[1]]+A[q[0]][q[1]])%r==0
        a=[A[k][j] for k,j in residual[v]]
        assert sum(a)==r-1 or (len(a)==3 and sum(a)==2*r-1 and max(a)>=2*r-1-D)
    return A,paired,residual

def realize(V,E,m,A,paired,residual,r):
    """Build actual subdivision and verify exact partition and all distances."""
    g=nx.Graph();g.add_nodes_from(V);arms={};parts=[];nxt=max(V)+1
    for k,e in E.items():
        p=list(range(nxt,nxt+m[k]));nxt+=m[k]
        nx.add_path(g,[e.u]+p+[e.v]);a,b=A[k];assert a+b<=len(p)
        arms[(k,0)]=p[:a];arms[(k,1)]=p[len(p)-b:][::-1] if b else []
        mid=p[a:len(p)-b];assert len(mid)%r==0
        parts.extend((mid[i:i+r],set()) for i in range(0,len(mid),r))
    D=r+(r-2)//6
    for v in V:
        for p,q in paired[v]:
            a,b=arms[p],arms[q];s=a+b
            assert len(s) in (0,r)
            if s:parts.append((s,{v}))
        a=[arms[p] for p in residual[v]];a.sort(key=len,reverse=True)
        if sum(map(len,a))==r-1:parts.append(([v]+sum(a,[]),set()))
        else:
            s=[v]+a[0];need=r-len(s);rest=[]
            for x in a[1:]:
                take=min(need,len(x));s+=x[:take];rest+=x[take:];need-=take
            assert need==0 and len(rest)==r
            parts.append((s,set()));parts.append((rest,{v} if D==r else set()))
    flat=[x for s,_ in parts for x in s];assert sorted(flat)==sorted(g)
    for s,helpers in parts:
        assert len(s)==r
        if D==r:assert nx.is_connected(g.subgraph(set(s)|helpers)) and len(helpers)<=1
        else:
            for v in s:
                ds=nx.single_source_shortest_path_length(g,v,cutoff=D)
                assert all(w in ds for w in s)

def main():
    rng=random.Random(51061201);tested=realized=0;loops=0;cutcores=0
    for z in range(1500):
        n=rng.randrange(3,25);r=rng.randrange(2,61)
        if z%3==0:
            g=nx.Graph();g.add_nodes_from(range(n));i=1
            while i+1<n:
                k=min(rng.randrange(2,6),n-i);a=rng.randrange(i)
                if k<2:
                    b=next(v for v in range(i) if v!=a);g.add_edges_from([(a,i),(i,b)]);i+=1;break
                nx.add_cycle(g,[a]+list(range(i,i+k)));i+=k
            if i<n:
                a,b=rng.sample(range(i),2);g.add_edges_from([(a,i),(i,b)])
        else:
            g=nx.cycle_graph(n)
            for u,v in combinations(range(n),2):
                if rng.random()<rng.random()*(.65 if z%3==1 else .16):g.add_edge(u,v)
        if any(nx.articulation_points(g)):cutcores+=1
        assert nx.is_connected(g) and not any(nx.bridges(g))
        E={k:Edge(u,v,rng.randrange(r)) for k,(u,v) in enumerate(g.edges())}
        e=E[0];E[0]=Edge(e.u,e.v,(-n-sum(x.t for k,x in E.items() if k))%r)
        A,P,R=solve(set(g),E,r);tested+=1
        if z<120:
            m={k:r+e.t for k,e in E.items()}
            realize(set(g),E,m,A,P,R,r);realized+=1
    print('residue constructions',tested,'cut-vertex cores',cutcores,'full subdivision partitions',realized)

if __name__=='__main__':main()
