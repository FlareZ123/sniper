#!/usr/bin/env python3
"""Exact local-minimal-witness and finite CSP counting reference.
Uses naive standardized deletion keys for small-instance replay, rather than
production orthogonal range trees. Algorithmic proof replaces those keys by
polylogarithmic comparison queries.
"""
from itertools import combinations,product,permutations
from collections import defaultdict,Counter
from math import factorial
from fixed_k_reference import standardize, restrict, singles, brute

def witnesses(beta,r):
    m=len(beta);groups=defaultdict(list)
    for E in combinations(range(1,m+1),r):
        se=set(E);V=tuple(sorted(beta[e-1] for e in E));key=standardize([b for i,b in enumerate(beta,1) if i not in se]);vo=tuple(sorted(range(r),key=lambda j:beta[E[j]-1]));groups[key].append((E,V,vo))
    W=set();A=singles(beta)
    for members in groups.values():
        for E,V,vo in members:
            for D,U,_ in members:
                # gap count arrays for fixed D/U: list of p at each retained rank
                P=defaultdict(list);Q=defaultdict(list)
                j=0;k=0
                for p in range(m+1):
                    while j<r and D[j]<=p:j+=1
                    while k<r and U[k]<=p:k+=1
                    P[p-j].append(p);Q[p-k].append(p)
                if E[0]-1>=D[0]:continue
                P0=[(E[0]-1,)]+[P[E[i]-i-1] for i in range(1,r)]
                Q0=[Q[V[i]-i-1] for i in range(r)]
                for ps in product(*P0):
                    if tuple(sorted(ps))!=ps:continue
                    for ys in product(*Q0):
                        if tuple(sorted(ys))!=ys:continue
                        qs=[0]*r
                        for i,j in enumerate(vo):qs[j]=ys[i]
                        qs=tuple(qs)
                        if any((p,q) in A for p,q in zip(ps,qs)):continue
                        W.add((ps,qs,vo))
    return W


def components(vertices,edges):
    p={i:i for i in vertices}
    def root(i):
        while p[i]!=i:i=p[i]
        return i
    for a,b in edges:p[root(a)]=root(b)
    groups=defaultdict(list)
    for i in vertices:groups[root(i)].append(i)
    return list(map(tuple,groups.values()))


def local_witnesses(beta,k):
    """Connected target-anchor enumeration and proximity endpoint search."""
    m=len(beta);H=components(range(1,m+1),[(i,j) for i in range(1,m+1) for j in range(i+1,min(m,i+k)+1) if abs(beta[i-1]-beta[j-1])<=k]);h={i:C for C in H for i in C};L=max(map(len,H),default=1);R=2*k*(L+1)
    # Use direct O(m^2) adjacency construction only in this replay.
    G={i:{j for j in range(1,m+1) if i!=j and (abs(i-j)<=R or abs(beta[i-1]-beta[j-1])<=R)} for i in range(1,m+1)}
    prev={1:{( (p,), (q,), (0,)) for p,q in singles(beta)}};A=singles(beta)
    Es={(i,) for i in range(1,m+1)}
    for r in range(2,k+1):
        Es={tuple(sorted(E+(j,))) for E in Es for i in E for j in G[i] if j not in E}
        B=set()
        for E in Es:
            vals=tuple(beta[i-1] for i in E);V=tuple(sorted(vals));vo=tuple(sorted(range(r),key=lambda j:vals[j]));se=set(E);key=standardize([v for i,v in enumerate(beta,1) if i not in se]);
            for D in {tuple(sorted(ds)) for ds in product(*(h[i] for i in E)) if len(set(ds))==r}:
                sd=set(D);key2=standardize([v for i,v in enumerate(beta,1) if i not in sd])
                if key2!=key or E[0]-1>=D[0]:continue
                U=tuple(sorted(beta[i-1] for i in D));P=defaultdict(list);Q=defaultdict(list)
                for p in range(m+1):
                    P[p-sum(d<=p for d in D)].append(p);Q[p-sum(d<=p for d in U)].append(p)
                for ps in product((E[0]-1,),*(P[E[i]-i-1] for i in range(1,r))):
                    if tuple(sorted(ps))!=ps:continue
                    for ys in product(*(Q[V[i]-i-1] for i in range(r))):
                        if tuple(sorted(ys))!=ys:continue
                        qs=[0]*r
                        for i,j in enumerate(vo):qs[j]=ys[i]
                        M=(ps,tuple(qs),vo)
                        if any((p,q) in A for p,q in zip(ps,qs)):continue
                        if any(restrict(M,T) in prev[t] for t in range(2,r) for T in combinations(range(r),t)):continue
                        B.add(M)
        prev[r]=B
    return prev,L


def full_witnesses(beta,k):
    B={1:{((p,),(q,),(0,)) for p,q in singles(beta)}}
    for r in range(2,k+1):
        B[r]={M for M in witnesses(beta,r) if not any(restrict(M,T) in B[t] for t in range(2,r) for T in combinations(range(r),t))}
    return B


def partitions(S):
    if not S:yield ();return
    x=S[0]
    for p in partitions(S[1:]):
        yield ((x,),)+p
        for i in range(len(p)):
            yield p[:i]+(tuple(sorted((x,)+p[i])),)+p[i+1:]


def canonical_partition(p):return tuple(sorted(p))


def coefficients(labels,groups):
    """f(P)=sum_{Q refining P} c(Q), for exact gap equality partition P."""
    ps=sorted({canonical_partition(p) for p in partitions(labels)},key=lambda p:-len(p));out={}
    for p in ps:
        f=1
        for b in p:
            x=factorial(len(b))
            den=1
            for g in groups:den*=factorial(len(set(b)&set(g)))
            assert x%den==0;f*=x//den
        pp={i:j for j,b in enumerate(p) for i in b}
        out[p]=f-sum(c for q,c in out.items() if all(len({pp[i] for i in b})==1 for b in q))
    return [(p,c) for p,c in out.items() if c]


def labelled_domains(F,C,B):
    """A component domain is (positions by C order, values by C order,
    total order on labels in each axis). Enumerate consistent hyperedge glue.
    Replays use full incidence indexing by a cell (gap coordinate pair).
    """
    todo=[e for e in F if set(e)<=set(C)];todo.sort(key=lambda e:(-len(e),e));ordered=[todo.pop(0)];seen=set(ordered[0]);
    while todo:
        j=next(i for i,e in enumerate(todo) if seen.intersection(e));e=todo.pop(j);ordered.append(e);seen.update(e)
    ix={}
    def edge_options(e,cell=None):
        r=len(e)
        if r not in ix:
            d=defaultdict(list)
            for M in B[r]:
                for i,(p,q) in enumerate(zip(M[0],M[1])):d[p,q].append((M,i))
            ix[r]=d
        if cell is None:
            for M in B[r]:
                for order in permutations(e):yield M,order
        else:
            a,p,q=cell
            for M,i in ix[r].get((p,q),[]):
                for others in permutations(tuple(j for j in e if j!=a)):
                    order=others[:i]+(a,)+others[i:];yield M,order
    def rec(t,coords,po,qo):
        if t==len(ordered):
            for P in permutations(C):
                pp={i:j for j,i in enumerate(P)}
                if any(pp[i]>=pp[j] for i,j in po) or any(coords[P[i]][0]>coords[P[i+1]][0] for i in range(len(P)-1)):continue
                for Q in permutations(C):
                    qq={i:j for j,i in enumerate(Q)}
                    if any(qq[i]>=qq[j] for i,j in qo) or any(coords[Q[i]][1]>coords[Q[i+1]][1] for i in range(len(Q)-1)):continue
                    yield tuple(coords[i] for i in C),P,Q
            return
        e=ordered[t];a=next((i for i in e if i in coords),None);cell=None if a is None else (a,*coords[a]);
        for M,P in edge_options(e,cell):
            d=dict(zip(P,zip(M[0],M[1])));Q=tuple(P[j] for j in M[2]);
            if any(i in coords and coords[i]!=xy for i,xy in d.items()):continue
            yield from rec(t+1,{**coords,**d},po+list(zip(P,P[1:])),qo+list(zip(Q,Q[1:])))
    # There is theoretically no duplicate; assert to catch implementation errors.
    out=list(rec(0,{},[],[]));assert len(out)==len(set(out));return out


def count_csp(m,beta,domains,coords,eqp,eqq,forbidden):
    """Domains map variable id to coordinate tuples. coords[(label,axis)]
    maps to (variable id, component index). Values for variables include
    only coordinate tuples, but repeated tuples count distinct orders.
    """
    # Use ids in domains so repeated coordinate tuples are kept separate.
    # constraints entries (var,component,var,component,kind).
    constraints=[]
    for a,eq in enumerate((eqp,eqq)):
        for block in eq:
            for j in block[1:]:constraints.append((*coords[block[0],a],*coords[j,a],0))
    for i in forbidden:constraints.append((*coords[i,0],*coords[i,1],1))
    A=singles(beta);adj=defaultdict(list);unary=defaultdict(list)
    for v,a,w,b,kind in constraints:
        if v==w:unary[v].append((a,b,kind))
        else:adj[v].append((a,w,b,kind,False));adj[w].append((b,v,a,kind,True))
    dom={v:[d for d in D if all((d[a]==d[b]) if kind==0 else ((d[a],d[b]) in A) for a,b,kind in unary[v])] for v,D in domains.items()}
    if any(not D for D in dom.values()):return 0
    indices={v:[defaultdict(list) for _ in D[0]] for v,D in dom.items()}
    for v,D in dom.items():
        for j,d in enumerate(D):
            for a,x in enumerate(d):indices[v][a][x].append(j)
    fp=defaultdict(list);fq=defaultdict(list)
    for p,q in A:fp[p].append(q);fq[q].append(p)
    visited=set();answer=1
    for v in dom:
        if v in visited:continue
        order=[v];visited.add(v);parent={}
        for w in order:
            for a,u,b,kind,rev in adj[w]:
                if u not in visited:visited.add(u);order.append(u);parent[u]=(w,a,b,kind,rev)
        def rec(t,assigned):
            if t==len(order):return 1
            u=order[t]
            if t==0:cands=range(len(dom[u]))
            else:
                w,a,b,kind,rev=parent[u];x=assigned[w][a];allowed=[x] if kind==0 else (fq[x] if rev else fp[x]);cands=[j for y in allowed for j in indices[u][b].get(y,[])]
            n=0
            for j in cands:
                d=dom[u][j];ok=True
                for a,w,b,kind,rev in adj[u]:
                    if w not in assigned:continue
                    x,y=d[a],assigned[w][b]
                    if (kind==0 and x!=y) or (kind==1 and ((y,x) if rev else (x,y)) not in A):ok=False;break
                if ok:assigned[u]=d;n+=rec(t+1,assigned);del assigned[u]
            return n
        answer*=rec(0,{})
    return answer


def count_local(beta,k,B=None):
    m=len(beta);B=full_witnesses(beta,k) if B is None else B;labels=tuple(range(k));events=[e for r in range(2,k+1) for e in combinations(labels,r) if B[r]];answer=0
    for t in range(len(events)+1):
        for F in combinations(events,t):
            U=set(i for e in F for i in e);free=tuple(i for i in labels if i not in U)
            Cs=components(sorted(U),[(e[0],i) for e in F for i in e[1:]]);groups=Cs+[(i,) for i in free];domains={};coords={}
            for C in Cs:
                D=labelled_domains(F,C,B)
                if not D:break
                domains[C]=[tuple(x for pair in xy for x in pair) for xy,_,_ in D]
                for j,i in enumerate(C):coords[i,0]=(C,2*j);coords[i,1]=(C,2*j+1)
            else:
                for i in free:
                    for a in range(2):domains[i,a]=[(x,) for x in range(m+1)];coords[i,a]=((i,a),0)
                cf=coefficients(labels,groups);n=0
                for P,c in cf:
                    for Q,d in cf:
                        for z in range(len(free)+1):
                            for f in combinations(free,z):n+=c*d*(-1)**z*count_csp(m,beta,domains,coords,P,Q,f)
                answer+=(-1)**t*n
    assert answer%factorial(k)==0
    return answer//factorial(k)


if __name__=='__main__':
 import time,random
 t0=time.time();n=0
 for m in range(1,6):
  for b in permutations(range(1,m+1)):
   B,L=local_witnesses(b,3);ref=full_witnesses(b,3);assert B==ref,(b,B,ref)
   for k in (1,2,3):
    a=count_local(b,k,B);c=brute(b,k);assert a==c,(b,k,a,c);n+=1
  print('through m',m,'local CSP count cases',n,'PASS',round(time.time()-t0,2),'seconds',flush=True)
