#!/usr/bin/env python3
"""Exact local response census and constructive quotient-branch labeling.
Only stdlib. Branch flags: (same_shape, left_private, right_private, center_private).
Root edges are simple bipartite genuine edges; virtual edges can repeat or loop.
"""
from itertools import product, combinations
from collections import defaultdict, deque
from random import Random

def literal_branch(u, v, fresh, flags, z0, z1, mask):
    same, lp, rp, center = flags
    x, y, w, z = range(fresh, fresh+4)
    fresh += 4
    p, q, r, a, b = [1+2*((mask>>i)&1) for i in range(5)]
    E = [(u,x,1+2*z0), (y,v,1+2*z1), (x,w,p)]
    if same:
        E += [(w,y,q),(w,z,r)]
        pairs = [(x,z,a),(z,y,b)]
    else:
        E += [(w,z,q),(z,y,r)]
        pairs = [(x,w,a),(z,y,b)]
    if lp: pairs.append((x,x,1))
    if rp: pairs.append((y,y,1))
    if center: pairs.append((w,w,1))
    for s,t,l in pairs:
        A,B=fresh,fresh+1; fresh+=2
        E += [(s,A,l),(A,B,1),(B,t,4-l)]
    return E,fresh

def weights(E):
    W=defaultdict(int)
    for u,v,l in E:
        W[u]=(W[u]+l)%8
        W[v]=(W[v]+l)%8
    return W

def branch_good(E,u,v,wu,wv):
    W=weights(E); W[u]=wu; W[v]=wv
    return all(W[x]!=W[y] for x,y,_ in E)

def exception(flags,z0,z1,wu,wv):
    same, lp, rp, center=flags
    if center:return False
    if same:return not lp and not rp and z0!=z1 and wu==5+2*z0 and wv==5+2*z1
    return wu==1+2*z0+4*(not lp) and wv==1+2*z1+4*(not rp)

def census():
    total=bad=0
    for p in product(range(2),repeat=6):
        flags=p[:4]; z0,z1=p[4:]
        Es=[literal_branch(0,1,2,flags,z0,z1,m)[0] for m in range(32)]
        for wu,wv in product((1,3,5,7),repeat=2):
            ok=any(branch_good(E,0,1,wu,wv) for E in Es)
            assert ok != exception(flags,z0,z1,wu,wv), (p,wu,wv)
            total+=1;bad+=not ok
    return total,bad

def parts(n,edges):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i));adj[v].append((u,i))
    comps=[]; part=[-1]*n
    for root in range(n):
        if part[root]>=0:continue
        k=len(comps); part[root]=k; vs=[root]
        for u in vs:
            for v,_ in adj[u]:
                if part[v]<0:part[v]=k;vs.append(v)
        comps.append(vs)
    return comps,part,adj

def label_graph(n,genuine,virtual,c):
    """Returns a literal labeled graph, or None outside the proved criterion.
    virtual entries (u,v,flags). Handles arbitrary quotient components.
    """
    assert all(c[u]!=c[v] for u,v in genuine)
    assert len({tuple(sorted(e)) for e in genuine})==len(genuine)
    comps,part,adj=parts(n,genuine)
    d=[len(a) for a in adj]; t=[0]*len(comps)
    for u,v,_ in virtual:
        d[u]+=1;d[v]+=1;t[part[u]]+=1;t[part[v]]+=1
    assert all(k%2 for k in d)
    D=[((len(V)+t[i])//2)%2 for i,V in enumerate(comps)]
    assert all((len(V)+t[i])%2==0 for i,V in enumerate(comps))
    qedges=[(part[u],part[v]) for u,v,_ in virtual]
    qcomps,qp,qadj=parts(len(comps),qedges)
    f=[0]*len(comps);chosen=[None]*len(comps)
    def grow(root,blocked=None):
        seen={root};Q=[root];tree=set()
        for i in Q:
            for j,e in qadj[i]:
                if e==blocked or j in seen:continue
                seen.add(j);Q.append(j);tree.add(e)
                chosen[j]=(e,int(qedges[e][1]==j))
        return seen,tree
    for C in qcomps:
        root=C[0]; seen,tree=grow(root)
        assert seen==set(C)
        es={e for i in C for j,e in qadj[i]}
        if es-tree:
            e=min(es-tree);root=qedges[e][0]
            # Grow a tree excluding this nonbridge edge; a loop is fine.
            seen,tree2=grow(root,e);assert seen==set(C)
            chosen[root]=(e,0)
        elif any(not D[i] for i in C):
            root=next(i for i in C if not D[i]);grow(root);chosen[root]=None
        else:
            good=[e for e in es if virtual[e][2][0] or virtual[e][2][3]]
            if not good:return None
            e=min(good);i,j=qedges[e];u,v,flags=virtual[e]
            assert i!=j
            left,_=grow(i,e);right,_=grow(j,e);assert left|right==set(C) and not left&right
            chosen[i]=(e,0);chosen[j]=(e,1)
            if flags[0] and not flags[3]:f[j]=c[u]^c[v]^f[i]
    Z=[[1^c[u]^f[part[u]],1^c[v]^f[part[v]]] for u,v,_ in virtual]
    for i,needed in enumerate(D):
        if needed:
            e,s=chosen[i];assert qedges[e][s]==i;Z[e][s]^=1
    demand=[(d[u]//2)^c[u]^f[part[u]] for u in range(n)]
    demand=[p&1 for p in demand]
    for (u,v,_),(z0,z1) in zip(virtual,Z):demand[u]^=z0;demand[v]^=z1
    for V in comps:assert sum(demand[u] for u in V)%2==0
    bits=[0]*len(genuine)
    for V in comps:
        root=V[0];par={root:None};Q=[root]
        for u in Q:
            for v,e in adj[u]:
                if v not in par:par[v]=(u,e);Q.append(v)
        for v in reversed(Q[1:]):
            u,e=par[v];bits[e]=demand[v];demand[u]^=bits[e]
        assert demand[root]==0
    E=[(u,v,1+2*b) for (u,v),b in zip(genuine,bits)]
    W=weights(E)
    for (u,v,_),(z0,z1) in zip(virtual,Z):
        W[u]=(W[u]+1+2*z0)%8;W[v]=(W[v]+1+2*z1)%8
    assert all(W[u]%4==1+2*(c[u]^f[part[u]]) for u in range(n))
    assert all(W[u]!=W[v] for u,v,_ in E)
    fresh=n
    for (u,v,flags),(z0,z1) in zip(virtual,Z):
        assert not exception(flags,z0,z1,W[u],W[v])
        for m in range(32):
            F,new=literal_branch(u,v,fresh,flags,z0,z1,m)
            if branch_good(F,u,v,W[u],W[v]):E+=F;fresh=new;break
        else:raise AssertionError('local witness missing')
    WW=weights(E)
    assert all(WW[u]==W[u] for u in range(n))
    assert all(l in (1,3) and WW[u]!=WW[v] for u,v,l in E)
    assert len({tuple(sorted((u,v))) for u,v,l in E})==len(E)
    assert all(u!=v for u,v,l in E)
    return E

def cubic_shore(C,c):
    H=[];ports=[];c=list(c)
    for u,v in C:
        if c[u]!=c[v]:H.append((u,v))
        else:
            w=len(c);c.append(1-c[u]);ports.append(w);H += [(u,w),(v,w)]
    return H,c,ports

def diagnostics():
    rng=Random(651209);cases=[]
    # Previous matching-cut literal obstruction, and randomized private flags.
    for t in range(1,13):
        if t==1:C=list(combinations(range(4),2));c=[0,0,0,1]
        else:
            L=2*t;C=[(j*L+i,j*L+(i+1)%L) for j in range(2) for i in range(L)]+[(i,i+L) for i in range(L)]
            c=[(i+j)%2 for j in range(2) for i in range(L)]
            for v in [i for i in range(len(c)) if c[i]==0][:2*((t-1)//2)+1]:c[v]^=1
        H,c,P=cubic_shore(C,c);n=len(c)
        assert len(P)%2 and len(P)>=3
        G=H+[(u+n,v+n) for u,v in H]
        for k in range(2):
            V=[(p,p+n,(1,0,0,int(k==0 and i==0))) for i,p in enumerate(P)]
            cases.append((2*n,G,V,c+c))
    # All-bad quotient paths; one same-shape or universal-center branch is enough.
    for k in range(2,31):
        n=4*(k-2)+2;G=[];c=[0]*n;left=[0];right=[0]
        for j in range(k-2):
            u=1+4*j;G.extend((u+i,u+i+1) for i in range(3));c[u:u+4]=[0,1,0,1]
            left.append(u+1);right.append(u+2)
        left.append(n-1);right.append(n-1)
        for mode in (0,1):
            V=[]
            for j in range(k-1):
                flags=(int(mode==0 and j==(k-2)//2),rng.randrange(2),rng.randrange(2),int(mode==1 and j==(k-2)//2))
                V.append((right[j],left[j+1],flags))
            cases.append((n,G,V,c))
    # Arbitrary cyclic quotient, arbitrary degrees, parallel and loop gadgets.
    for _ in range(120):
        n=2*rng.randint(2,32);c=[rng.randrange(2) for _ in range(n)]
        G=[(u,v) for u in range(n) for v in range(u+1,n) if c[u]!=c[v] and rng.random()<0.12]
        d=[0]*n
        for u,v in G:d[u]+=1;d[v]+=1
        V0=[(u,(u+1)%n) for u in range(n)]
        ev=[u for u in range(n) if d[u]%2==0];rng.shuffle(ev)
        V0+=list(zip(ev[::2],ev[1::2]));V0 += [(u,u) for u in range(n) if rng.random()<0.2]
        V=[(u,v,tuple(rng.randrange(2) for _ in range(4))) for u,v in V0]
        cases.append((n,G,V,c))
    # Tree with an even-demand root; an isolated good component is also allowed.
    cases += [(4,[],[(0,j,(0,0,0,0)) for j in range(1,4)],[0]*4)]
    total=0
    for case in cases:
        E=label_graph(*case);assert E is not None
        total+=len(E)
    # A two-vertex all-bad tree of diff branches is explicitly outside the criterion.
    assert label_graph(2,[],[(0,1,(0,1,1,0))],[0,1]) is None
    return len(cases),total

if __name__=='__main__':
    print('exact response profiles, failures:',census())
    print('unbounded-family fixtures and literal edges:',diagnostics())
