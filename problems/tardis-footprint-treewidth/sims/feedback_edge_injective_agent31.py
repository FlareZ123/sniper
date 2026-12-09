#!/usr/bin/env python3
"""Exact small-instance diagnostic for feedback-edge injective MaxMinTaRDiS.
Explicit local permutations (not the FPT mixed-integer optimizer); independent
literal chronology and exhaustive seed subsets are the oracle. SciPy only
for small Euler-support MILP comparisons."""
from dataclasses import dataclass
from itertools import combinations, permutations, product
import random

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y
def subsets(x):
    y=x
    while True:
        yield y
        if y==0:return
        y=(y-1)&x
def closure(R,mask):
    out=0
    for i in bits(mask):out|=R[i]
    return out
def transfer(mask,source,dest):
    return sum(1<<dest[v] for i,v in enumerate(source) if (mask>>i)&1)
@dataclass
class Profile:
    B:tuple
    R:tuple
    f:dict
    beta:int
    def __post_init__(self):
        self.outs=tuple(sorted({p for p,q in self.f}))

def compose(children,boundary,new_nodes,arcs,seedable,targets):
    C=tuple(sorted(set(boundary)))
    U=tuple(sorted(set(C)|set(new_nodes)|{v for c in children for v in c.B}))
    ids={v:i for i,v in enumerate(U)};cids={v:i for i,v in enumerate(C)}
    R=[1<<i for i in range(len(U))]
    for child in children:
        for i,v in enumerate(child.B):R[ids[v]]|=transfer(child.R[i],child.B,ids)
    for a,b in arcs:
        if a==b:return None
        R[ids[a]]|=1<<ids[b]
    for k in range(len(U)):
        for i in range(len(U)):
            if (R[i]>>k)&1:R[i]|=R[k]
    if any((R[j]>>i)&1 for i in range(len(U)) for j in bits(R[i]) if j!=i):return None
    CM=sum(1<<ids[v] for v in C)
    SB=sum(1<<ids[v] for v in C if v in seedable)
    assert closure(R,SB)&CM==CM
    FS=sum(1<<i for i,v in enumerate(U) if v not in cids and v in seedable)
    FT=sum(1<<i for i,v in enumerate(U) if v not in cids and v in targets)
    Rnew=tuple(transfer(R[ids[v]]&CM,U,cids) for v in C)
    qvals=[closure(R,transfer(q,C,ids)) for q in range(1<<len(C))]
    cmap=[{v:i for i,v in enumerate(child.B)} for child in children]
    outlist=[[(p,transfer(p,child.B,ids)) for p in child.outs] for child in children]
    qcache=[{} for _ in children];raw={}
    for combo in product(*outlist):
        pu=0
        for p,m in combo:pu|=m
        for z in subsets(FS):
            full=closure(R,pu|z);p=transfer(full&CM,U,cids);cost0=z.bit_count()
            for q,qU in enumerate(qvals):
                available=full|qU
                if FT&~available:continue
                cost=cost0;ok=True
                for i,child in enumerate(children):
                    if available not in qcache[i]:
                        qcache[i][available]=sum(1<<j for v,j in cmap[i].items() if (available>>ids[v])&1)
                    zc=child.f.get((combo[i][0],qcache[i][available]))
                    if zc is None:ok=False;break
                    cost+=zc
                if ok:
                    key=(p,q)
                    if cost<raw.get(key,10**9):raw[key]=cost
    allq=(1<<len(C))-1
    beta=min(v for (p,q),v in raw.items() if q==allq)
    cap=SB.bit_count()
    return Profile(C,Rnew,{k:v-beta for k,v in raw.items() if v<=beta+cap},
                   beta+sum(child.beta for child in children))

def graph_parts(n,E):
    parent=list(range(n));tree=[];chord=[]
    def root(a):
        while parent[a]!=a:a=parent[a]
        return a
    for i,(a,b) in enumerate(E):
        x,y=root(a),root(b)
        if x==y:chord.append(i)
        else:parent[x]=y;tree.append(i)
    adj=[[] for _ in range(n)];inc=[[] for _ in range(n)]
    for i,(a,b) in enumerate(E):
        inc[a].append(i);inc[b].append(i)
        if i in tree:adj[a].append((b,i));adj[b].append((a,i))
    roots=[];parents={};children=[[] for _ in range(n)]
    for v in range(n):
        if v in parents:continue
        roots.append(v);parents[v]=(-1,-1);q=[v]
        for a in q:
            for b,i in adj[a]:
                if b not in parents:parents[b]=(a,i);children[a].append((b,i));q.append(b)
    return chord,roots,parents,children,inc

def order_dag(E,orders):
    m=len(E);succ=[set() for _ in E];ind=[0]*m
    for order in orders:
        for a,b in zip(order,order[1:]):
            if b not in succ[a]:succ[a].add(b);ind[b]+=1
    q=[i for i in range(m) if not ind[i]]
    for i in q:
        for j in succ[i]:
            ind[j]-=1
            if not ind[j]:q.append(j)
    return q if len(q)==m else None

def profile_value(n,E,orders):
    S={2*v for v in range(n)};T={2*v+1 for v in range(n)}
    cc=lambda i:2*n+i
    chord,roots,parents,children,inc=graph_parts(n,E)
    G=set();scaffold=[]
    for i in chord:
        a,b=E[i];G.update((2*a,2*b,cc(i)))
        scaffold.extend(((2*a,cc(i)),(2*b,cc(i))))
    def subtree(v):
        p,pe=parents[v];sv=2*v;tv=sv+1
        external=set(G);extra=list(scaffold)
        if p!=-1:
            external.update((2*p,cc(pe)))
            extra.extend(((2*p,cc(pe)),(sv,cc(pe))))
        fixed=external|{sv}
        cur=compose([],fixed,fixed,extra,S,T);prev=sv
        childmap={i:u for u,i in children[v]}
        for i in orders[v]:
            nxt=cc(i);B=fixed|{nxt}
            if i in childmap:
                ch=subtree(childmap[i])
                if ch is None:return None
                cur=compose([cur,ch],B,{nxt},[(sv,nxt),(prev,nxt)],S,T)
            else:
                assert nxt in fixed
                cur=compose([cur],B,[],[(sv,nxt),(prev,nxt)],S,T)
            if cur is None:return None
            prev=nxt
        return compose([cur],external,{tv},[(sv,tv),(prev,tv)],S,T)
    base=compose([],G,G,scaffold,S,T)
    for v in roots:
        p=subtree(v)
        if p is None:return None
        base=compose([base,p],G,[],[],S,T)
        if base is None:return None
    return compose([base],set(),[],[],S,T).beta

def brute(n,E,seq):
    R=[1<<i for i in range(n)]
    for i in seq:
        a,b=E[i];R[a]=R[b]=R[a]|R[b]
    for k in range(n+1):
        for seed in combinations(range(n),k):
            z=sum(1<<s for s in seed)
            if all(z&r for r in R):return k
    raise AssertionError
def local_orders(n,E,seq):
    orders=[[] for _ in range(n)]
    for i in seq:
        a,b=E[i];orders[a].append(i);orders[b].append(i)
    return orders

def check_graphs():
    rng=random.Random(3107);tests=cycles=all_orders=0
    gs=[(3,[(0,1),(1,2),(2,0)]),(4,[(0,1),(1,2),(2,3),(3,0)]),
        (5,[(0,1),(1,2),(2,3),(3,4),(4,0)]),
        (4,[(0,1),(0,2),(0,3)]),(5,[(0,1),(1,2),(1,3),(3,4)]),
        (1,[]),(4,[(0,1),(2,3)])]
    for n,E in gs:
        inc=[[] for _ in range(n)]
        for i,(a,b) in enumerate(E):inc[a].append(i);inc[b].append(i)
        best=0
        for order in product(*[list(permutations(a)) for a in inc]):
            seq=order_dag(E,order);v=profile_value(n,E,order)
            if seq is None:
                assert v is None;cycles+=1
            else:
                assert v==brute(n,E,seq);tests+=1;best=max(best,v)
        assert best==max(brute(n,E,s) for s in permutations(range(len(E))))
        all_orders+=1
    for _ in range(45):
        n=rng.randrange(2,8);E=[(i,rng.randrange(i)) for i in range(1,n)]
        if n>2 and rng.randrange(3)==0:
            missing=[(i,j) for i in range(n) for j in range(i) if (i,j) not in E]
            E.append(rng.choice(missing))
        seq=list(range(len(E)));rng.shuffle(seq)
        assert profile_value(n,E,local_orders(n,E,seq))==brute(n,E,seq);tests+=1
    rng=random.Random(3108)
    for i in range(8):
        n=4 if i<4 else 5
        E=[(v,rng.randrange(v)) for v in range(1,n)]
        for _ in range(2):
            E.append(rng.choice([(a,b) for a in range(n) for b in range(a) if (a,b) not in E]))
        seq=list(range(len(E)));rng.shuffle(seq)
        assert profile_value(n,E,local_orders(n,E,seq))==brute(n,E,seq);tests+=1
    print('contact-profile chronology comparisons',tests,'rejected cyclic orders',cycles,'full local/global maximizations',all_orders,flush=True)

def check_walk_milp():
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    rng=random.Random(349);tests=0
    for trial in range(40):
        q=rng.randrange(2,4);a=0;b=rng.randrange(q);K=2;nc=rng.randrange(1,6)
        tr=[];lookup={}
        for i in range(q):
            for lab in range(K):
                if rng.randrange(5):
                    j=rng.randrange(q);w=rng.randrange(4)
                    lookup[i,lab]=(j,w);tr.append((i,j,lab,w))
        weights=[[rng.randrange(8) if rng.randrange(5) else None for _ in range(K)] for _ in range(nc)]
        bruteval=None
        for perm in permutations(range(nc)):
            for labs in product(range(K),repeat=nc):
                i=a;val=0;ok=True
                for u,lab in zip(perm,labs):
                    if weights[u][lab] is None or (i,lab) not in lookup:ok=False;break
                    i,w=lookup[i,lab];val+=w+weights[u][lab]
                if ok and i==b:bruteval=val if bruteval is None else max(bruteval,val)
        best=None;D=len(tr);N=D+nc*K
        for support in range(1,1<<D):
            active=[e for e in range(D) if support>>e&1]
            seen={a};change=True
            while change:
                old=len(seen)
                for e in active:
                    i,j,lab,w=tr[e]
                    if i in seen or j in seen:seen.update((i,j))
                change=len(seen)>old
            if b not in seen or any(tr[e][0] not in seen for e in active):continue
            rows=[];rhs=[]
            for i in range(q):
                row=np.zeros(N)
                for e,(x,y,lab,w) in enumerate(tr):row[e]=(x==i)-(y==i)
                rows.append(row);rhs.append(int(i==a)-int(i==b))
            for u in range(nc):
                row=np.zeros(N);row[D+u*K:D+(u+1)*K]=1;rows.append(row);rhs.append(1)
            for lab in range(K):
                row=np.zeros(N)
                for e,(x,y,l,w) in enumerate(tr):row[e]=-(l==lab)
                for u in range(nc):row[D+u*K+lab]=1
                rows.append(row);rhs.append(0)
            lo=np.zeros(N);hi=np.ones(N);obj=np.zeros(N)
            for e,(i,j,lab,w) in enumerate(tr):
                lo[e]=int(e in active);hi[e]=nc if e in active else 0;obj[e]=-w
            for u in range(nc):
                for lab in range(K):
                    w=weights[u][lab];hi[D+u*K+lab]=int(w is not None);obj[D+u*K+lab]=-(w or 0)
            res=milp(obj,integrality=np.array([1]*D+[0]*(nc*K)),bounds=Bounds(lo,hi),constraints=LinearConstraint(np.array(rows),np.array(rhs),np.array(rhs)))
            if res.success:
                val=round(-res.fun);assert abs(val+res.fun)<1e-5
                best=val if best is None else max(best,val)
        assert best==bruteval,(trial,tr,weights,a,b,best,bruteval)
        tests+=1
    print('Euler-support mixed-integer walk comparisons',tests,flush=True)
if __name__=='__main__':
    check_graphs();check_walk_milp()
