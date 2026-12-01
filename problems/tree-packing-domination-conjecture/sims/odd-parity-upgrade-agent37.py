"""Exact constructive and DP regression for odd parity upgrades.

Requires sibling odd-parity-split-agent37.py (standard library only).
Run: python3 odd-parity-upgrade-agent37.py
"""
from collections import defaultdict
from pathlib import Path
from random import Random
from runpy import run_path
ns=run_path(str(Path(__file__).with_name("odd-parity-split-agent37.py")))

def constructive(edges,s,t,B,d,X,pi):
    Q=d-B+1; p=2*B+1; N=len(s)
    adj=[[] for _ in s]; legs=[[] for _ in s]; projection=list(range(N))
    def edge(a,b):
        adj[a].append(b); adj[b].append(a)
    for a,b in edges: edge(a,b)
    for h in range(N):
        for length,count in ((Q,s[h]),(Q-1,t[h])):
            for _ in range(count):
                v=h; vs=[]
                for _ in range(length):
                    w=len(adj); adj.append([]); projection.append(h); edge(v,w); v=w; vs.append(v)
                legs[h].append((length==Q,vs))
    D=ns['distances'](adj); chi=[x%2 for x in D[0]]
    hubs={h for h in range(N) if s[h]+t[h]}
    assert hubs and all(chi[x]==pi for x in X)
    assert all(any(D[x][h]<=B for h in hubs) for x in X)
    assert all(D[x][y]>=p+1 for i,x in enumerate(X) for y in X[:i])
    roots=[projection[x] for x in X] if X else [min(hubs)]
    owner=[min(range(len(X)),key=lambda i:(D[v][X[i]],i)) for v in range(N)] if X else [0]*N
    depth=[D[v][roots[owner[v]]] for v in range(N)]
    core_adj=[[w for w in adj[v] if w<N] for v in range(N)]
    par=[next((w for w in core_adj[v] if owner[w]==owner[v] and depth[w]+1==depth[v]),None) for v in range(N)]
    assert all((par[v] is None)==(v==roots[owner[v]]) for v in range(N))
    boundary={v for v in range(N) if any(owner[v]!=owner[w] for w in core_adj[v])}
    r=[min((D[x][h] for x in X),default=10**9) for h in range(N)]
    eligible={h for h in hubs if r[h]>=B+2}
    desired={h for h in eligible if (chi[h]+B)%2==pi}
    tau=[t[h]-(s[h]==0 and t[h]>0) for h in range(N)]
    A=sum(s[h] for h in hubs if r[h]<=B-1)
    P=sum(tau[h] for h in hubs if r[h]<=B)
    G=sum(tau[h] for h in desired)
    H=sum(x>0 for x in s); Traw=sum(t); T=sum(tau); L=sum(s)
    selected=set(X)
    for h in hubs:
        for long,vs in legs[h]:
            if r[h]>(B-1 if long else B) and not selected.intersection(vs):
                selected.add(vs[-1])
    near={}
    for h in eligible:
        long,vs=legs[h][0]
        if h in desired:
            for islong,ls in legs[h]:
                if not islong: selected.discard(ls[-1])
            selected.discard(vs[-1]); v=vs[B-1]
        else:
            selected.discard(vs[-1]); v=vs[B]
        selected.add(v); near[h]=(long,vs,v)
    assert len(selected)<=L+Traw-A-P-G+len(X)
    assert all(D[x][y]>=p+1 for x in selected for y in selected if x<y)
    old=set(selected)
    candidates=sorted([h for h in eligible-desired if h not in boundary and par[h] not in eligible],
                      key=lambda h:(depth[h],h))
    ups=[]
    for h in candidates:
        if all(D[h][g]>=4 for g in ups): ups.append(h)
    for h in ups:
        long,vs=legs[h][0]
        for islong,ls in legs[h]:
            selected.difference_update(ls)
        selected.add(vs[B-2])
        for g in core_adj[h]:
            if g not in hubs: continue
            for islong,ls in legs[g]:
                if not islong: selected.difference_update(set(ls)-set(X))
            if g in desired:
                islong,ls,v=near[g]
                if islong:
                    selected.discard(v); selected.add(ls[-1])
    assert set(X)<=selected
    assert len(selected)<=len(old)
    assert all(D[x][y]>=p+1 for x in selected for y in selected if x<y)
    assert all(any(D[v][x]<=d for x in selected) for v in range(N,len(adj)))
    assert all(any(D[v][x]<=d for x in selected) for v in range(N) if any(D[v][h]<=Q-2 for h in hubs))
    assert all(any(D[v][x]<=d for x in selected) for v in range(N) if any(D[v][h]<=Q-1 for h in desired))
    charges=set(); exceptions=[]; omitted=[]; count=0
    for i,root in enumerate(roots):
        while True:
            undom=[v for v in range(N) if owner[v]==i and all(D[v][x]>d for x in selected)]
            if not undom: break
            x=max(undom,key=lambda v:depth[v])
            path=[x]
            while len(path)<Q-1:
                assert par[path[-1]] is not None
                path.append(par[path[-1]])
            y=path[d-p]; z=path[-1]
            assert not (set(path)&hubs)
            assert not (set(path)&charges)
            assert all(D[y][w]>=p+1 for w in selected)
            selected.add(y); count+=1
            children=[w for v in path for w in core_adj[v] if par[w]==v and w not in path]
            unmarked=[w for w in children if w not in hubs]
            if unmarked:
                w=unmarked[0]; assert w not in charges
                path.append(w)
            elif children:
                for h in children:
                    assert par[h]==z and h in eligible and h not in desired
                    assert h in boundary
                omitted.append(children[0]); exceptions.append(("top",children[0]))
            else:
                bs=[v for v in path if v in boundary]
                assert bs
                exceptions.append(("pendant",bs[0]))
            charges.update(path)
    assert len(exceptions)<=4*max(0,len(X)-1)
    assert Q*count<=N-len(hubs)+4*max(0,len(X)-1)
    assert all(D[x][y]>=p+1 for x in selected for y in selected if x<y)
    assert all(any(D[v][x]<=d for x in selected) for v in range(len(adj)))
    assert len(selected)<=L+Traw-A-P-G+len(X)+count
    delta=len(adj)-Q*len(selected)
    assert delta-H>=Q*(A+P+G)-T-Q*len(X)-4*max(0,len(X)-1)
    return dict(n=len(adj),ups=len(ups),candidates=len(candidates),charges=count,exceptions=len(exceptions),omitted=len(omitted),skipped=len(candidates)-len(ups),boundary=len(boundary))

def target(B,d,kind):
    Q=d-B+1
    edges=[];s=[1];t=[0]
    def path(v,k,loads=(0,0)):
        for i in range(k):
            w=len(s);s.append(0);t.append(0);edges.append((v,w));v=w
        if k:s[v],t[v]=loads
        return v
    if kind=="siblings":
        z=path(0,2); path(z,Q-2)
        h=path(z,1,(2,1)); path(h,1,(0,3))
        h2=path(z,1,(1,1)); path(h2,1,(0,2))
        return edges,s,t,[],B%2
    if kind=="ancestor":
        z=path(0,2); path(z,Q-2)
        h=path(z,1,(1,1)); path(h,1,(0,2))
        z1=path(h,1); path(z1,Q-2)
        h1=path(z1,1,(2,1)); path(h1,1,(0,4))
        return edges,s,t,[],B%2
    if kind=="boundary":
        z=path(0,B+2); path(z,Q-2)
        h=path(z,1,(1,1))
        y=path(h,B+3,(1,0))
        return edges,s,t,[0,y],0
    raise ValueError(kind)

def exact_check(edges,s,t,B,d,rng):
    Q=d-B+1; p=2*B+1
    edges,s,t=ns['strip'](edges,s,t,Q)
    adj=ns['decorate'](edges,s,t,Q);D=ns['distances'](adj);chi=[x%2 for x in D[0]]
    hubs=[h for h in range(len(s)) if s[h]+t[h]]
    H=sum(x>0 for x in s)
    tau=[t[h]-(s[h]==0 and t[h]>0) for h in range(len(s))];T=sum(tau)
    delta=len(adj)-Q*ns['exact_gamma'](adj,p,d)
    cand=[v for v in range(len(adj)) if any(D[v][h]<=B for h in hubs)]
    def stats(X,pi=None):
        A=P=R=F=G=0
        for h in hubs:
            r=min((D[v][h] for v in X),default=10**9)
            if r<=B-1:A+=s[h]
            if r<=B:P+=tau[h]
            elif r==B+1:R+=tau[h]
            else:
                F+=tau[h]
                if (chi[h]+B)%2==pi:G+=tau[h]
        return A,P,R,F,G
    Xs=[[]]
    for _ in range(10):
        X=[]
        for v in rng.sample(cand,len(cand)):
            if rng.randrange(3)==0 and all(D[v][x]>=p+1 for x in X):X.append(v)
        Xs.append(X)
    minslack=10**30; ring=0;mixed=0
    for X in Xs:
        A,P,R,F,_=stats(X);m=len(X);E=Q*m+3*max(0,m-1)
        ep=0
        for pi in range(2):
            Y=[x for x in X if chi[x]==pi]
            a,b,_,_,g=stats(Y,pi)
            ey=Q*len(Y)+4*max(0,len(Y)-1)
            ep+=ey
            assert delta-H>=Q*(a+b+g)-T-ey
        rhs=2*Q*(Q-1)*A+2*Q*(Q-2)*P+Q*(Q-2)*F-2*(Q-2)*E-2*ep
        slack=2*Q*(delta-H)-rhs
        assert slack>=0
        assert Q*(delta-H)>=(Q-1)*Q*A-(Q*Q+2*Q-2)*m
        minslack=min(minslack,slack);ring+=R>0;mixed+=len({chi[x] for x in X})==2
    return len(adj),len(Xs),minslack,ring,mixed

def main():
    rng=Random(0x3718aabb);tot=defaultdict(int)
    for B in range(2,7):
        for d in (2*B+1,2*B+2,2*B+4):
            for _ in range(50):
                n=rng.randrange(2,25); edges=[(v,rng.randrange(v)) for v in range(1,n)]
                s=[rng.randrange(1,4) if rng.random()<.30 else 0 for _ in range(n)]
                t=[rng.randrange(1,4) if rng.random()<.35 else 0 for _ in range(n)]
                s[rng.randrange(n)]+=1
                Q=d-B+1; e,s,t=ns['strip'](edges,s,t,Q)
                adj=ns['decorate'](e,s,t,Q);D=ns['distances'](adj)
                hubs=[h for h in range(len(s)) if s[h]+t[h]]
                cand=[v for v in range(len(adj)) if any(D[v][h]<=B for h in hubs)]
                for pi in range(2):
                    X=[]
                    for v in rng.sample(cand,len(cand)):
                        if D[0][v]%2==pi and rng.randrange(3)==0 and all(D[v][x]>=2*B+2 for x in X):
                            X.append(v)
                    for Y in ([],X):
                        r=constructive(e,s,t,B,d,Y,pi)
                        for key,v in r.items():tot[key]+=v
                        tot['cases']+=1
                        tot['max_order']=max(tot['max_order'],r['n'])
    print("Constructive random:",dict(tot))
    for B in range(2,7):
        for d in (2*B+1,2*B+2,2*B+4):
            for kind in ("siblings","ancestor","boundary"):
                e,s,t,X,pi=target(B,d,kind)
                ee,ss,tt=ns['strip'](e,s,t,d-B+1)
                assert len(s)==len(ss)
                r=constructive(ee,ss,tt,B,d,X,pi)
                if kind=="boundary": assert r['omitted']>=1,r
                else: assert r['ups']>=1 and r['skipped']>=1,r
    print("45 targeted checks passed")
    rng=Random(0x3718aabb)
    trees=checks=maxn=ring=mixed=0;slack=10**30
    for B in range(2,7):
        for d in (2*B+1,2*B+2,2*B+4):
            for _ in range(80):
                n=rng.randrange(2,23);e=[(v,rng.randrange(v)) for v in range(1,n)]
                s=[rng.randrange(1,5) if rng.random()<.30 else 0 for _ in range(n)]
                t=[rng.randrange(1,6) if rng.random()<.40 else 0 for _ in range(n)]
                s[rng.randrange(n)]+=1
                N,k,z,r,m=exact_check(e,s,t,B,d,rng)
                trees+=1;checks+=k;maxn=max(maxn,N);slack=min(slack,z);ring+=r;mixed+=m
    print("Exact DP:",dict(trees=trees,checks=checks,maxn=maxn,min_cleared_slack=slack,ring=ring,mixed=mixed))
if __name__=="__main__":
    main()
