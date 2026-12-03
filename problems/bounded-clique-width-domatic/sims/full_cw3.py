#!/usr/bin/env python3
"""Full cw3 palette algorithm: partial top-down deepest-block reservations."""
from all_small_neighbor import Expr, random_expr, layered_hub, adversary
from collections import defaultdict
from random import Random
import sys


def ancestor_ptt(d):
    E = Expr()
    def many(k, label):
        a = E.leaf(label)
        for _ in range(k-1): a = E.union(a,E.leaf(label))
        return a
    def build(h):
        if h == 1:
            return E.join(E.union(E.leaf(0),many(d,2)),0,2)
        a=build(h-1)
        for _ in range(d-1):a=E.union(a,build(h-1))
        a=E.join(E.union(a,many(d,1)),0,1)
        a=E.relabel(E.relabel(a,0,2),1,2)
        return E.join(E.union(a,E.leaf(0)),0,2)
    return E,E.sentinel(build(d))


def alternating_branch(rng, n):
    # Three-label branching construction with deep side blocks, small hubs,
    # arbitrary nonempty label joins and merges.
    E=Expr()
    def build(k):
        if k<=1:return E.leaf(rng.randrange(3))
        p=rng.randrange(1,k)
        a=E.union(build(p),build(k-p))
        i,j,h=rng.sample(range(3),3)
        a=E.join(a,i,j)
        if rng.randrange(2):a=E.join(a,i,h)
        if rng.randrange(4):a=E.relabel(a,i,j)
        if rng.randrange(3)==0:a=E.join(a,j,h)
        return a
    return E,E.sentinel(build(n))


def check(E, root, K, q):
    N=E.n;ns=len(E.nodes);depth=[0]*ns;order=[];labs=[]
    for A,_,_ in E.nodes:labs.append({v:i for i,L in enumerate(A) for v in L})
    stack=[root]
    while stack:
        a=stack.pop();order.append(a)
        for c in E.nodes[a][1]:depth[c]=depth[a]+1;stack.append(c)
    entry=[root]*N
    for a in reversed(order):
        for A in E.nodes[a][0]:
            if len(A)>=K:
                for v in A:
                    if entry[v]==root:entry[v]=a
    batches=defaultdict(list)
    for x,n in enumerate(entry):batches[n].append(x)
    # Distinct laminar minimal large classes, found bottom-up by inclusion.
    blocks=[];block_of={}
    for a in reversed(order):
        if a==root:continue
        for A in E.nodes[a][0]:
            if len(A)>=K and not any(x in block_of for x in A):
                b=len(blocks);blocks.append((a,A))
                for x in A:
                    assert entry[x]==a
                    block_of[x]=b
    deepest={}
    for n in order:
        A,_,_=E.nodes[n]
        for i,L in enumerate(A):
            if len(L)>=K:
                opts={block_of[x] for x in L if x in block_of}
                assert opts
                b=max(opts,key=lambda b:(depth[blocks[b][0]],-b))
                assert blocks[b][1]<=L
                deepest[n,i]=b
    B=[defaultdict(list) for _ in range(N)]
    S=[defaultdict(list) for _ in range(N)]
    allw=[defaultdict(list) for _ in range(N)]
    big_neigh=[False]*N
    candidates=[[] for _ in range(N)]
    for j in order:
        A,_,op=E.nodes[j]
        if op is None:continue
        for i,k in (op,op[::-1]):
            if not A[i] or not A[k]:continue
            for t in A[k]:
                for x in A[i]:allw[t][x].append(j)
                if len(A[i])>=K:big_neigh[t]=True
            if len(A[i])>=K:continue
            for x in A[i]:
                n=entry[x];assert depth[n]<depth[j]
                if len(A[k])>=K:
                    v=next(iter(A[k]));candidates[x].append((depth[j],j,0,v))
                    for t in A[k]:B[t][x].append(j)
                else:
                    for t in A[k]:
                        S[t][x].append(j)
                        if depth[entry[t]]<depth[n]:candidates[x].append((depth[j],j,1,t))
    for c in candidates:c.sort()
    colors={};Z={};C={};P={};after={};chosen={};selected={};Q=(1<<q)-1
    def mask(xs):
        ans=0
        for x in xs:ans|=1<<colors[x]
        return ans
    for n in order:
        A,_,op=E.nodes[n];pa=E.parents[n]
        p=[0]*3
        if pa is not None:
            PA,_,_=E.nodes[pa]
            for i,L in enumerate(A):
                if not L:continue
                pi=labs[pa][next(iter(L))];assert L<=PA[pi]
                p[i]=after[pa][pi]
        P[n]=p[:]
        for t in batches[n]:C[t]=p[labs[n][t]]
        for x in batches[n]:
            if x not in Z:
                info=None;d=0
                for _,j,kind,t in candidates[x]:
                    pal=p[labs[n][t]] if kind==0 else C[t]
                    if pal!=Q:
                        d=next(i for i in range(q) if not(pal>>i&1));info=(j,kind,t,pal);break
                colors[x]=d;chosen[x]=info
            else:d=colors[x]
            for t in S[x]:
                if depth[entry[t]]<depth[n]:C[t]|=1<<d
        if op is not None:
            for i,j in (op,op[::-1]):
                if not A[i] or not A[j]:continue
                if len(A[i])<K:
                    assert all(x in colors for x in A[i])
                    p[j]|=mask(A[i])
                else:
                    assert all(x not in colors or x in Z for x in A[i])
                    known=mask(x for x in A[i] if x in Z)
                    missing=Q&~(P[n][j]|known)
                    if missing:
                        b=deepest[n,i];birth,R=blocks[b]
                        assert depth[birth]>depth[n] and R<=A[i]
                        for d in range(q):
                            if missing>>d&1:
                                x=min(R-set(colors))
                                colors[x]=d;Z[x]=d;selected[x]=(n,i,j,b)
                                known|=1<<d
                    p[j]|=known
                    assert p[j]==Q
        after[n]=p
    assert len(colors)==N
    for _,R in blocks:
        zs=[colors[x] for x in R if x in Z]
        assert len(zs)==len(set(zs))<=q
    stats=[0]*10;max_deg=0;worst=0
    for t in range(N):
        N_t=set(allw[t]);r=mask(N_t).bit_count()
        if r==q:continue
        assert not big_neigh[t],(t,K,q)
        stats[0]+=1;max_deg=max(max_deg,len(N_t))
        b=set(B[t])-Z.keys();s=set(S[t])-Z.keys();z=N_t&Z.keys()
        assert N_t==b|s|z
        assert len(b)<=7*r*(K-1)
        assert len(s)<=(3*r+6)*(K-1)
        assert len(z)<=8*r,(t,K,q,r,len(z))
        assert len(N_t)<=(10*r+6)*(K-1)+8*r
        for d in set(colors[x] for x in N_t):
            M=min((j for x in N_t if colors[x]==d for j in allw[t][x]),key=lambda j:depth[j])
            assert all(len(E.nodes[j][0][labs[j][x]])<K for x in N_t for j in allw[t][x])
            zz=[x for x in z if colors[x]==d]
            top=[];selfsource=[];other=[]
            for x in zz:
                J,i,j,bid=selected[x]
                birth,R=blocks[bid]
                assert t in labs[J] and labs[J][t]!=j
                assert t in labs[birth]
                assert not(P[J][j]>>d&1)
                if depth[J]<=depth[M]:top.append(x)
                elif labs[J][t]==i:selfsource.append(x)
                else:other.append(x)
            assert len(top)<=3,(t,d,'top',top)
            assert len(selfsource)<=3,(t,d,'self',selfsource)
            assert len(other)<=2,(t,d,'other',other)
            stats[1]+=len(top);stats[2]+=len(selfsource);stats[3]+=len(other)
            stats[4]=max(stats[4],len(zz))
            if other:
                x=min(other,key=lambda x:depth[selected[x][0]])
                J,i,j,bid=selected[x]
                A=E.nodes[J][0]
                # After the first third-label reservation, only the source
                # lineage can still lack d; check every later third event.
                for y in other:
                    J2,i2,j2,bid2=selected[y]
                    if depth[J2]==depth[J]:continue
                    A2=E.nodes[J2][0]
                    assert A2[j2]<=A[i]
                    if A2[i2]<=A[i]:
                        assert blocks[bid][1]<=A2[j2]
                    assert all(not L or after[J2][k]>>d&1 for k,L in enumerate(A2))
                    stats[5]+=1
        stats[6]+=len(b);stats[7]+=len(s);stats[8]+=len(z)
        stats[9]=max(stats[9],len(N_t))
    return stats,len(Z),N


if __name__=='__main__':
    rng=Random(31120261203);runs=0;targets=0;reserves=0;stats=[0]*10
    def test(E,root):
        global runs,targets,reserves,stats
        for K in (2,3,4,5,7,10):
            q=rng.randrange(2,K+1)
            s,z,N=check(E,root,K,q);runs+=1;targets+=N;reserves+=z
            stats=[max(a,b) if i in (4,9) else a+b for i,(a,b) in enumerate(zip(stats,s))]
    for i in range(int(sys.argv[1]) if len(sys.argv)>1 else 250):
        test(*random_expr(rng,rng.randrange(8,100),bool(i%2),bool(i%3)))
        if i%4==0:test(*alternating_branch(rng,rng.randrange(15,100)))
    for _ in range(20):test(*layered_hub(rng,30))
    for d in (2,3,4):test(*adversary(d));test(*ancestor_ptt(d))
    print('PASS runs',runs,'targets',targets,'reserves',reserves,'stats',stats)
