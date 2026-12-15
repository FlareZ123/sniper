#!/usr/bin/env python3
"""Independent exact regression for weighted vertex/edge canonical choices.
All oracles expand the full graph and use literal BFS signatures.
"""
from collections import deque
from itertools import product
from random import Random
import sys


def distances(g):
    out=[]
    for s in range(len(g)):
        d=[-1]*len(g);d[s]=0;q=deque([s])
        while q:
            x=q.popleft()
            for y in g[x]:
                if d[y]<0:
                    d[y]=d[x]+1;q.append(y)
        assert min(d)>=0
        out.append(d)
    return out


def signatures(g,mode):
    d=distances(g)
    if mode=='vertex':
        return d
    E=[(u,v) for u,adj in enumerate(g) for v in adj if u<v]
    return [[min(row[u],row[v]) for u,v in E] for row in d]


def resolves(M,S):
    S=tuple(S)
    return len({tuple(M[s][q] for s in S) for q in range(len(M[0]))})==len(M[0])


def brute(M,weights):
    N=len(weights);best=sum(weights);wit=tuple(range(N))
    for mask in range(1<<N):
        S=tuple(i for i in range(N) if (mask>>i)&1)
        val=sum(weights[s] for s in S)
        if val<best and resolves(M,S):
            best,wit=val,S
    return best,wit


def canonical(ncore,children,weights):
    """Return exact local options (mark set, cap, mandatory projection)."""
    N=len(children)
    options=[]
    def terminal_legs(w):
        legs=[]
        for c in children[w]:
            path=[c]
            while len(children[path[-1]])==1:
                path.append(children[path[-1]][0])
            if not children[path[-1]]:
                z=min(path,key=lambda x:(weights[x],x))
                legs.append((z,len(path)))
        return legs
    for v in range(ncore):
        inside=[];stack=list(children[v])
        while stack:
            w=stack.pop();inside.append(w);stack.extend(children[w])
        mandatory=[]
        for w in inside:
            L=terminal_legs(w)
            if len(L)>1:
                L.sort(key=lambda t:(weights[t[0]],t[0]))
                mandatory.extend(z for z,l in L[:-1])
        rootlegs=terminal_legs(v)
        A=bool(mandatory or len(rootlegs)>=2)
        opts=[]
        if A:
            allz=tuple(z for z,l in rootlegs)
            opts.append((tuple(mandatory)+allz,0,A))
            for z,l in rootlegs:
                opts.append((tuple(mandatory)+tuple(t for t in allz if t!=z),l,A))
        else:
            # With no compulsory leg family the entire attachment is a path.
            assert len(rootlegs)<=1 and len(inside)==sum(l for z,l in rootlegs)
            L=rootlegs[0][1] if rootlegs else 0
            opts=[((),L,False),((v,),L,False)]
            if rootlegs:
                opts.append(((rootlegs[0][0],),0,False))
        options.append(opts)
    return options


def flat(opts):
    return tuple(s for marks,cap,A in opts for s in marks)


def representatives(P,threads,branch):
    P=set(P);R=P&set(branch)
    for path in threads:
        L=len(path)-1
        for half in (range(1,L//2+1),range(L//2+1,L)):
            a=[path[i] for i in half if path[i] in P]
            if len(a)<=3:
                R.update(a)
            else:
                R.update((a[0],a[1],a[-1]))
    assert R<=P
    return R


def check(g,ncore,children,weights,threads,branch,mode,compression=True):
    M=signatures(g,mode)
    options=canonical(ncore,children,weights)
    best,wit=brute(M,weights)
    canbest=sum(weights);feasible=0;compressed=0
    A={v for v,O in enumerate(options) if O[0][2]}
    RA=representatives(A,threads,branch)
    cost=lambda O:sum(weights[s] for s in O[0])
    for opts in product(*options):
        S=flat(opts)
        if not resolves(M,S):
            continue
        feasible+=1
        val=sum(weights[s] for s in S)
        canbest=min(canbest,val)
        if compression:
            P={v for v,O in enumerate(opts) if O[0]}
            R=representatives(P,threads,branch)
            new=[]
            for v,O in enumerate(opts):
                if v in A-RA:
                    new.append(min(options[v],key=cost))
                elif v not in A and v not in R:
                    new.append(next(X for X in options[v] if not X[0]))
                else:
                    new.append(O)
            assert sum(weights[s] for s in flat(new))<=val
            assert resolves(M,flat(new)),(mode,g,weights,opts,new,A,RA,P,R)
            compressed+=1
    assert best==canbest,(mode,g,weights,best,wit,canbest,options)
    return feasible,compressed


def random_case(rng):
    k=rng.randrange(3,8)
    g=[[] for _ in range(k)]
    def add(a,b):
        if b not in g[a]:g[a].append(b);g[b].append(a)
    for v in range(k):add(v,(v+1)%k)
    # Pure cycle or a cycle plus one chord.  In the latter case the two chord
    # endpoints are branch vertices and the two cycle arcs are kernel threads.
    if k>=4 and rng.randrange(3)==0:
        j=rng.randrange(2,k-1);add(0,j)
        branch=[0,j];threads=[list(range(j+1)),list(range(j,k))+[0],[0,j]]
    else:
        branch=[0];threads=[list(range(k))+[0]]
    n=k+rng.randrange(1,7)
    g.extend([] for _ in range(n-k))
    children=[[] for _ in g]
    for v in range(k,n):
        p=rng.randrange(v);add(p,v);children[p].append(v)
    weights=[rng.randrange(10) for _ in g]
    return g,k,children,weights,threads,branch


def test(ncases):
    rng=Random(240616);cnt=0;feas=0;comp=0
    for _ in range(ncases):
        args=random_case(rng)
        for mode in ('vertex','edge'):
            f,c=check(*args,mode);feas+=f;comp+=c;cnt+=1
    # A longer cycle with many positive-cost active projections forces actual
    # deletion of interior marks, not just vacuous small-core compression.
    for mode in ('vertex','edge'):
        k=15;g=[[] for _ in range(k+5)];ch=[[] for _ in g]
        for v in range(k):
            w=(v+1)%k;g[v].append(w);g[w].append(v)
        for i,v in enumerate((1,2,3,4,5)):
            z=k+i;g[v].append(z);g[z].append(v);ch[v].append(z)
        M=signatures(g,mode);weights=[1]*len(g)
        opts=canonical(k,ch,weights)
        # Every core root active, and all path attachments marked at their leaf.
        choice=[next(X for X in O if X[0] and X[1]==0) for O in opts]
        assert resolves(M,flat(choice))
        P=set(range(k));R=representatives(P,[list(range(k))+[0]],[0])
        assert len(R)<k
        new=[O if v in R else next(X for X in opts[v] if not X[0]) for v,O in enumerate(choice)]
        assert resolves(M,flat(new));comp+=1
    print('weighted canonical:',cnt,'full graph exact optima;',feas,'feasible local-choice sets;',comp,'compression checks',flush=True)

if __name__=='__main__':test(int(sys.argv[1]) if len(sys.argv)>1 else 120)
