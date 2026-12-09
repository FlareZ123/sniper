#!/usr/bin/env python3
"""Independent exact regression for dominant-interface chain replacement.
Only standard library. The checker uses explicit graph reachability and exact
small-context cut-orientation search; it does not implement MSO recognition.
"""
from itertools import combinations
from collections import Counter, defaultdict
from random import Random
from dataclasses import dataclass
import json


def bits(xs):
    z=0
    for x in xs: z|=1<<x
    return z

def verts(s):
    while s:
        t=s&-s; s-=t; yield t.bit_length()-1

def adjacency(n,E):
    a=[0]*n
    for u,v,w in E:
        a[u]|=1<<v; a[v]|=1<<u
    return a

def components(a,s):
    while s:
        c=todo=s&-s
        while todo:
            x=todo&-todo; todo-=x
            y=a[x.bit_length()-1]&s&~c
            c|=y; todo|=y
        yield c; s&=~c

def cutcost(E,S):
    return sum(w for u,v,w in E if ((S>>u)^(S>>v))&1)

def cover(E):
    # Independent exhaustive tiny bipartite vertex cover.
    P=sorted({x for u,v,w in E for x in (u,v)})
    for i in range(len(P)+1):
        for H in combinations(P,i):
            X=set(H)
            if all(u in X or v in X for u,v,w in E): return X
    raise AssertionError('cover')

def blocked(E,H): return all(u in H or v in H for u,v,w in E)

def ports(E): return {x for u,v,w in E for x in (u,v)}

def capacity(E): return sum(w for u,v,w in E)

@dataclass
class Net:
    p:int
    r:int
    bags:list
    interfaces:list # includes two end interfaces
    local:list
    @property
    def n(self):return self.p+sum(map(len,self.bags))
    @property
    def E(self):return self.local+sum(self.interfaces,[])
    @property
    def m(self):return len(self.bags)


def trace(W,H,S):
    a=adjacency(W.n,W.E)
    mask=((1<<W.n)-1)&~bits(H)&~(((1<<W.p)-1)^S)
    C=[X for X in components(a,mask) if X&S]
    U=bits(v for X in C for v in verts(X))
    part=tuple(sorted(X&S for X in C))
    support=tuple(i for i,B in enumerate(W.bags) if U&bits(B))
    return part,support


def reduce_net(W,groups):
    p,r,m=W.p,W.r,W.m; I=W.interfaces
    # Every old port selected at either end gets the same new vertex label.
    end_selected=[]; end_data=[]
    for L in (I[0],I[-1]):
        adj=defaultdict(set); cs=Counter()
        for u,v,w in L:
            t,x=(u,v) if u<p else (v,u)
            assert t<p<=x
            adj[t].add(x);cs[t]+=w
        D={t:sorted(N)[:p] for t,N in adj.items()}
        end_selected.append(set().union(*map(set,D.values())) if D else set())
        end_data.append((D,cs))
    g=len(groups)
    assert (g==0)==(m==1)
    assert sum(groups,[])==list(range(1,m))
    ps=[set().union(*(ports(I[i]) for i in J)) for J in groups]
    ep=(ports(I[0])|ports(I[-1]))-set(range(p))
    assert all(not X&ep for X in ps)
    assert all(not X&Y for X,Y in combinations(ps,2))
    chosen=[]; oldcovers=[]; bc=[];cc=[]
    for J in groups:
        b={i:cover(I[i]) for i in J}
        x={i:min(r,capacity(I[i])) for i in J}
        y={i:min(p,len(b[i])) for i in J}
        j=next(i for i in J if x[i]==min(x.values()) and y[i]==min(y.values()))
        chosen.append(j);oldcovers.append(b[j]);bc.append(y[j]);cc.append(max(y[j],x[j]))
    # Build consecutive labels by bag. End port labels preserved via bijection.
    bags=[];old2new={};N=p;newport_left=[];newport_right=[]
    for j in range(g+1):
        B=[]
        ends=set()
        if j==0:ends|=end_selected[0]
        if j==g:ends|=end_selected[1]
        for x in sorted(ends):
            old2new[x]=N;B.append(N);N+=1
        if j>0:
            P=list(range(N,N+bc[j-1]));N+=len(P);B+=P;newport_right.append(P)
        if j<g:
            P=list(range(N,N+bc[j]));N+=len(P);B+=P;newport_left.append(P)
        bags.append(B)
    ni=[]
    for (D,cs) in end_data:
        L=[]
        for t,neighbors in D.items():
            if not neighbors:continue
            c=max(len(neighbors),min(r,cs[t]));extra=c-len(neighbors)
            L.extend((t,old2new[x],1+(extra if j==0 else 0)) for j,x in enumerate(neighbors))
        ni.append(L)
    middle=[]
    for j in range(g):
        middle.append([(x,y,1+(cc[j]-bc[j] if a==0 else 0)) for a,(x,y) in enumerate(zip(newport_left[j],newport_right[j]))])
    V=Net(p,r,bags,[ni[0]]+middle+[ni[1]],[(u,v,r) for B in bags for u,v in combinations(B,2)])
    assert V.n-p<=2*p*p+2*g*p
    new2old={v:u for u,v in old2new.items()}
    def down(H):
        X={old2new[x] for x in H if x in old2new}
        for j,J in enumerate(groups):
            if any(blocked(I[i],H) for i in J): X.update(newport_left[j])
        assert len(X)<=len(H),(H,X,groups)
        return X
    def up(H):
        X={new2old[x] for x in H if x in new2old}
        for j in range(g):
            if blocked(V.interfaces[j+1],H):X.update(oldcovers[j])
        assert len(X)<=len(H),(H,X,groups)
        return X
    collapse={i:j+1 for j,J in enumerate(groups) for i in J}
    embed={j+1:i for j,i in enumerate(chosen)}
    return V,down,up,collapse,embed


def sample_H(W,rng,limit):
    v=list(range(W.p,W.n));n=len(v)
    total=sum(__import__('math').comb(n,j) for j in range(min(W.p,n+1)))
    if total<=limit:
        return [set(H) for j in range(min(W.p,n+1)) for H in combinations(v,j)]
    # Include explicitly planted blockers and pairs of blockers, not just random H.
    cand=[set(),*[{x} for x in v]]
    for I in W.interfaces[1:-1]:
        H=cover(I)
        if len(H)<W.p:cand.append(H)
    cs=[cover(I) for I in W.interfaces[1:-1]]
    for X,Y in combinations(cs,2):
        if len(X|Y)<W.p:cand.append(X|Y)
    for _ in range(limit):cand.append(set(rng.sample(v,rng.randrange(min(W.p,n+1)))))
    return list(map(set,set(map(frozenset,cand))))


def mapping_checks(W,V,mapper,linkmap,rng,stat,limit=120):
    for i in range(1,W.m):
        assert min(W.r,capacity(V.interfaces[linkmap[i]]))<=min(W.r,capacity(W.interfaces[i]))
    for H in sample_H(W,rng,limit):
        X=mapper(H); assert len(X)<=len(H)<W.p
        stat['deletion_maps']+=1
        for S in range(1,1<<W.p):
            a,L=trace(W,H,S);b,M=trace(V,X,S)
            assert a==b,(W,V,H,X,S,a,b)
            assert bool(L)==bool(M)
            assert (0 in L)==(0 in M)
            assert (W.m-1 in L)==(V.m-1 in M)
            for i,j in linkmap.items():
                # Any possible uniform cut separating a prefix or suffix has a
                # corresponding no-worse cut with the same exterior assignment.
                if L and max(L)<i: assert max(M)<j,(H,X,S,L,M,i,j)
                if L and min(L)>=i: assert min(M)>=j,(H,X,S,L,M,i,j)
                stat['positional_checks']+=1
            stat['terminal_partitions']+=1
    # Capped extension cost for each assignment of terminals and end colors.
    def ext(W,S,left,right):
        z=0
        for I,color in ((W.interfaces[0],left),(W.interfaces[-1],right)):
            for u,v,w in I:
                t=u if u<W.p else v
                if bool(S>>t&1)!=color:z+=w
        if left!=right:
            if W.m==1:return W.r
            z+=min(map(capacity,W.interfaces[1:-1]))
        return min(W.r,z)
    for S in range(1<<W.p):
        for l in (False,True):
            for r in (False,True):
                assert ext(W,S,l,r)==ext(V,S,l,r)
                stat['capped_extension_checks']+=1


def build(rng,p,r,m,mode,overlap=False,extra=False):
    # Reserve actual terminal labels; assign distinct local ports as needed.
    bags=[[] for _ in range(m)];I=[[] for _ in range(m+1)];n=p
    def fresh(b):
        nonlocal n
        x=n;n+=1;bags[b].append(x);return x
    # Widths/cover shapes. Two groups alternate matching/star when requested;
    # each group individually has a dominating type, and boundary ports are disjoint.
    if m==1:groups=[];kinds=[]
    elif mode=='two-groups' and m>=3:
        z=rng.randrange(1,m-1);groups=[list(range(1,z+1)),list(range(z+1,m))]
        kinds=['match']*z+['star']*(m-1-z)
    elif mode=='star':groups=[list(range(1,m))];kinds=['star']*(m-1)
    else:groups=[list(range(1,m))];kinds=['match']*(m-1)
    groupof={i:j for j,J in enumerate(groups) for i in J}
    prev=[]
    for i,kind in enumerate(kinds,1):
        width=rng.randrange(1,4) if mode!='small' else rng.randrange(1,3)
        if kind=='match':a=b=width
        else:a=1;b=width
        P=[]
        if overlap and i>1 and groupof[i]==groupof[i-1] and prev and rng.random()<.75:
            P=rng.sample(prev,min(a,len(prev),rng.randrange(1,a+1)))
        P+= [fresh(i-1) for _ in range(a-len(P))]
        Q=[fresh(i) for _ in range(b)]
        if kind=='match':I[i]=[(u,v,1) for u,v in zip(P,Q)]
        else:I[i]=[(P[0],v,rng.randrange(1,4)) for v in Q]
        prev=Q
    # Terminal attachments both ends, possibly shared terminal labels and
    # shared port neighbors among terminals. Occasionally exceed p neighbors.
    tgroups=[[],[]]
    for t in range(p):tgroups[rng.randrange(2)].append(t)
    for j in range(2):
        if not tgroups[j]:tgroups[j].append(rng.randrange(p))
        if rng.random()<.3:tgroups[j]=sorted(set(tgroups[j]+[rng.randrange(p)]))
    prior_end_ports=[]
    for j,Bidx in enumerate((0,m-1)):
        P=[];L=[]
        for t in tgroups[j]:
            d=rng.randrange(1,p+3) if extra and rng.random()<.45 else rng.randrange(1,3)
            pool=P+(prior_end_ports if m==1 else [])
            pool=list(set(pool));sel=rng.sample(pool,min(len(pool),rng.randrange(d+1)))
            sel+=[fresh(Bidx) for _ in range(d-len(sel))]
            P=sorted(set(P+sel))
            L.extend((t,x,rng.randrange(1,4)) for x in sel)
        I[0 if j==0 else m]=L
        prior_end_ports=P
    local=[]
    for i,B in enumerate(bags):
        P=list(B)
        if extra and rng.random()<.4:
            # p independent hubs give port connectivity after <p deletions;
            # nonport leaves may be cheap-cut-separated.
            hubs=[fresh(i) for _ in range(p)]
            local.extend((u,v,r) for u in P for v in hubs)
            if rng.random()<.5:local.append((rng.choice(P),fresh(i),1))
        else:
            local.extend((u,v,r) for u,v in combinations(P,2))
            if extra and rng.random()<.35:local.append((rng.choice(P),fresh(i),1))
    # Reindex by bag for compact full graph labels, preserving terminals.
    rel={t:t for t in range(p)};N=p
    for B in bags:
        for x in B:rel[x]=N;N+=1
    F=lambda E:[(rel[u],rel[v],w) for u,v,w in E]
    return Net(p,r,[[rel[x] for x in B] for B in bags],[F(L) for L in I],F(local)),groups


def glue(W,n,A):
    f=lambda v:v if v<W.p else v+n-W.p
    return n+W.n-W.p,A+[(f(u),f(v),w) for u,v,w in W.E],[[f(v) for v in B] for B in W.bags]


def oracle(W,n,A,R,h,full=False):
    N,E,B=glue(W,n,A);allv=(1<<N)-1
    if N<h:return False
    a=adjacency(N,E)
    if full:
        cuts=[s for s in range(1,1<<(N-1)) if cutcost(E,s)<W.r]
    else:
        # Every directed separated pair has a bag-uniform no-worse cut.
        Bmask=list(map(bits,B));cuts=[]
        for s in range(1,1<<(n+len(B)-1)):
            C=s&((1<<n)-1)
            for j,X in enumerate(Bmask):
                if s>>(n+j)&1:C|=X
            if cutcost(E,C)<W.r:cuts.append(C)
    sig={};choices=set()
    for hh in combinations(range(N),h-1):
        opts=[]
        for C in components(a,allv^bits(hh)):
            if not C&R:continue
            if C not in sig:
                x=y=0
                for i,S in enumerate(cuts):
                    if C&~S==0:x|=1<<i
                    elif C&S==0:y|=1<<i
                sig[C]=(x,y)
            opts.append(sig[C])
        if not opts:return False
        choices.add(tuple(sorted(set(opts))))
    failed=set()
    def dfs(x,y,L):
        if x&y or (x,y) in failed:return False
        while True:
            nxt=[];old=(x,y)
            for opts in L:
                opts=tuple((a,b) for a,b in opts if not (a&y or b&x))
                if not opts:return False
                if any(a&~x==0 and b&~y==0 for a,b in opts):continue
                if len(opts)==1:
                    x|=opts[0][0];y|=opts[0][1]
                    if x&y:return False
                else:nxt.append(opts)
            L=nxt
            if old==(x,y):break
        if not L:return True
        B=min(L,key=len);L.remove(B)
        for a,b in B:
            if dfs(x|a,y|b,L):return True
        failed.add((x,y));return False
    return dfs(0,0,list(choices))


def main():
    rng=Random(231542026);stat=Counter()
    for trial in range(160):
        p=rng.randrange(1,5);r=rng.randrange(2,7);m=rng.randrange(1,7)
        mode=rng.choice(['match','star','two-groups'])
        W,J=build(rng,p,r,m,mode,overlap=True,extra=True)
        V,down,up,f,g=reduce_net(W,J)
        mapping_checks(W,V,down,f,rng,stat,limit=70)
        mapping_checks(V,W,up,g,rng,stat,limit=70)
        stat['networks']+=1;stat['strict_vertex_reductions']+=V.n<W.n
        stat['original_vertices']+=W.n;stat['replacement_vertices']+=V.n
        stat['multi_group_networks']+=len(J)>1
        stat['within_group_overlapping_links']+=sum(bool(ports(W.interfaces[i])&ports(W.interfaces[i+1])) for K in J for i in K[:-1])
        stat['large_end_neighbors']+=sum(len({v if u==t else u for u,v,w in L if t in (u,v)})>p for L in (W.interfaces[0],W.interfaces[-1]) for t in range(p))
    for trial in range(160):
        p=rng.randrange(1,4);r=rng.randrange(2,6);m=rng.randrange(1,5)
        W,J=build(rng,p,r,m,'small',overlap=True,extra=False)
        V,*_=reduce_net(W,J)
        n=p+rng.randrange(1,4);A=[]
        for u,v in combinations(range(n),2):
            if rng.random()<.6:A.append((u,v,rng.randrange(0,5)))
        R=bits(rng.sample(range(n),rng.randrange(1,n+1)))
        h=rng.randrange(2,5)
        x=oracle(W,n,A,R,h);y=oracle(V,n,A,R,h)
        assert x==y,(W,V,A,R,h,x,y)
        stat['exact_directional_decisions']+=1;stat['directional_yes']+=x
        stat['strict_decision_reductions']+=V.n<W.n
        stat['zero_exterior_decisions']+=any(w==0 for u,v,w in A)
        if W.n+n-p<=15:
            assert oracle(W,n,A,R,h,full=True)==x
            stat['full_cut_cross_checks']+=1
        if V.n+n-p<=15:
            assert oracle(V,n,A,R,h,full=True)==y
            stat['full_cut_cross_checks']+=1
    assert stat['strict_vertex_reductions'] and stat['multi_group_networks'] and stat['within_group_overlapping_links']
    assert stat['directional_yes'] and stat['directional_yes']<stat['exact_directional_decisions']
    print(json.dumps(dict(sorted(stat.items())),indent=2))

if __name__=='__main__':main()
