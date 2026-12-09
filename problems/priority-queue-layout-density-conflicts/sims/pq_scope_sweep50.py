#!/usr/bin/env python3
"""Weighted orientation-interval sweep for grounded-L representations (stdlib)."""
from bisect import bisect_left
from collections import defaultdict
from itertools import product, permutations
from random import Random
from pq_scope_clusters50 import graph, components, split


def intervals(h, e, Cs, ci, L, R, J, left_tracked, mode):
    """Grid: component i (zero-based anchor order) at 2*i+2.
    Scoped left intervals have half-gap extensions; unscoped left at anchor gap.
    Right tight spans or anchor/height envelopes (including unscoped).
    """
    q = len(Cs); X = sorted(ci); I = {}
    for u in left_tracked:
        if J[u]:
            I[u] = (2*min(J[u])+1, 2*max(J[u])+3)
        else:
            j = bisect_left(X, u)
            if j == 0: t = 1
            elif j == len(X): t = 2*q+1
            elif ci[X[j-1]] == ci[X[j]]: t = 2*ci[X[j]]+2
            else:
                assert ci[X[j-1]] + 1 == ci[X[j]]
                t = 2*ci[X[j-1]]+3
            I[u] = (t,t)
    if mode == 'tight':
        for u in R:
            assert J[u]
            I[u] = (2*min(J[u])+2, 2*max(J[u])+2)
    else:
        # In increasing component-height order, f is earliest live comp, g is
        # last comp with some lower height. Both use sentinel coordinates.
        rev = list(reversed(Cs)); E = [max(e[x] for x in C) for C in rev]
        H = [min(h[x] for x in C) for C in rev]
        for u in R:
            f = next((i+1 for i, ee in enumerate(E) if ee >= u), q+1)
            gg = max([i+1 for i, hh in enumerate(H) if hh < h[u]]+[0])
            a,b = 2*(q+1-f),2*(q+1-gg)
            I[u] = min(a,b),max(a,b)
    return I


def prepare(h, e):
    G=graph(h,e); p,X,Cs,ci,sig,bip,L0,R0,Z,J0,blocks,scopes=split(h,e,G)
    L=[u for u in range(p) if u not in X]; R=list(range(p+1,len(h)))
    J={u:set(J0.get(u,())) for u in L+R}
    LC=components(G,L); isolated=[C[0] for C in LC if len(C)==1]
    tracked=[u for C in LC if len(C)>1 for u in C]
    return G,p,X,Cs,ci,sig,bip,L,R,J,isolated,tracked


def sweep_count(h, e, weights=None, mode='envelope', prune=True, stats=None):
    """Count exactly, for arbitrary nonnegative integer vertex-color weights."""
    n=len(h)
    W=[[1]*3 for _ in h] if weights is None else [list(w) for w in weights]
    assert len(W)==n and all(len(w)==3 and min(w)>=0 for w in W)
    G,p,X,Cs,ci,sig,bip,L,R0,J,isolated,tracked=prepare(h,e)
    if not bip: return 0
    q=len(Cs)
    Z=[u for u in R0 if not J[u]] if mode=='tight' else []
    R=[u for u in R0 if u not in Z]; right=set(R)
    I=intervals(h,e,Cs,ci,L,R,J,tracked,mode)
    # Check all literal interface invariants, independent of weights.
    assert all(I[u][0]<=2*i+2<=I[u][1] for u in I for i in J[u])
    assert all(not (I[u][1]<I[v][0] or I[v][1]<I[u][0])
               for u in tracked for v in G[u] & set(tracked))
    for u in R:
        for v in R:
            if I[u][1]<I[v][0]: assert v<u and h[v]<h[u], (u,v,I[u],I[v])
    starts=defaultdict(list); ends=defaultdict(list)
    for u,(a,b) in I.items(): starts[a].append(u); ends[b].append(u)
    for vs in starts.values(): vs.sort()
    depth=max((sum(a<=t<=b for a,b in I.values()) for t in range(2*q+3)),default=0)
    if stats is not None:
        stats['depth']=max(stats.get('depth',0),depth)
        stats['Zbranch']=max(stats.get('Zbranch',0),len(Z))
        stats['left_unscoped']=max(stats.get('left_unscoped',0),sum(not J[u] for u in L))
        stats['right_unscoped']=max(stats.get('right_unscoped',0),sum(not J[u] for u in R0))
    if any(not any(w) for w in W): return 0
    total=0
    for zcolors in product(range(3),repeat=len(Z)):
        za=dict(zip(Z,zcolors)); factorZ=1
        for u,c in za.items(): factorZ*=W[u][c]
        if not factorZ or any(za[u]==za[v] for u in Z for v in G[u] if v in za): continue
        M=[w[:] for w in W]
        for u,c in za.items():
            for v in G[u]-set(Z): M[v][c]=0
        for pc in range(3):
            init=factorZ*M[p][pc]
            if not init:continue
            nc=[c for c in range(3) if c!=pc]
            # Allowed color mask of a residual vertex, by each touched component
            # and its orientation. All actual edge tests use these masks.
            allowed={u:{} for u in L+R}
            sides={}
            for u in L+R:
                sides[u]={i:{sig[x] for x in G[u]&X if ci[x]==i} for i in J[u]}
                for i,S in sides[u].items():
                    allowed[u][i]=tuple(7 ^ sum(1<<nc[b^s] for s in S) for b in (0,1))
            cw=[]
            for C in Cs:
                row=[]
                for b in (0,1):
                    f=1
                    for x in C: f*=M[x][nc[b^sig[x]]]
                    row.append(f)
                cw.append(row)
            if any(not any(w) for w in cw):continue
            singleton_end=defaultdict(list)
            for u in isolated:
                if not J[u]:init*=sum(M[u]);continue
                if any(len(S)>1 for S in sides[u].values()):init*=M[u][pc];continue
                a,b=min(J[u]),max(J[u])
                assert all(len(Cs[i])==1 for i in range(a+1,b))
                singleton_end[b].append((u,a))
            if not init: continue
            # Each key is (left singleton summary, forgotten-right minima,
            # colors of the deterministically ordered active vertices).
            states={((-1,-1,0),(n,n,n),()):init}; active=[]

            def groups(t):
                """Partition active scoped vertices into groups sharing an X comp."""
                out=[]
                # Left: one component at an even layer; at a gap use either
                # neighboring component, with deterministic tie choice.
                lg=defaultdict(list)
                for a,u in enumerate(active):
                    if u in right or not J[u]:continue
                    hit=[i for i in J[u] if abs((2*i+2)-t)<=1]
                    assert hit,(u,J[u],t,I[u])
                    lg[min(hit)].append(a)
                out.extend(lg.items())
                # Right: spans overlap iff scopes overlap, and pairwise
                # overlapping scopes have a common component. Greedy clique
                # partition also works when using the larger envelopes.
                todo={a for a,u in enumerate(active) if u in right and J[u]}
                while todo:
                    j=min(max(J[active[a]]) for a in todo)
                    group=[a for a in todo if min(J[active[a]])<=j<=max(J[active[a]])]
                    common=set.intersection(*(J[active[a]] for a in group))
                    assert common,(group,j,[J[active[a]] for a in group])
                    out.append((min(common),group));todo.difference_update(group)
                if mode=='tight':assert sum(1 for i,gg in out if active[gg[0]] in right)<=1
                return out

            def filter_states(states,t):
                if not prune or not states:return states
                gg=groups(t); cache={}; out={}
                for key,val in states.items():
                    cc=key[2]
                    ok=cache.get(cc)
                    if ok is None:
                        ok=all(any(all(allowed[active[a]][i][b] >> cc[a] & 1 for a in inds)
                                   for b in (0,1) if cw[i][b]) for i,inds in gg)
                        cache[cc]=ok
                    if ok:out[key]=val
                if stats is not None:stats['states']=max(stats.get('states',0),len(out))
                return out

            for t in range(2*q+3):
                if not states:break
                for u in starts[t]:
                    adj=[a for a,v in enumerate(active) if v in G[u]]
                    out=defaultdict(int)
                    for (ss,m,cc),val in states.items():
                        for c,ww in enumerate(M[u]):
                            if not ww or (u in right and e[u]>=m[c]) or any(cc[a]==c for a in adj):continue
                            out[(ss,m,cc+(c,))]+=val*ww
                    active.append(u);states=filter_states(out,t)
                if t%2==0 and 2<=t<=2*q:
                    i=t//2-1; out=defaultdict(int)
                    touching=[a for a,u in enumerate(active) if i in J[u]]
                    for (ss,m,cc),val in states.items():
                        for b,wx in enumerate(cw[i]):
                            if not wx or any(not (allowed[active[a]][i][b]>>cc[a]&1) for a in touching):continue
                            l0,l1,last=ss
                            if len(Cs[i])==1:
                                if b==0:l0=i
                                else:l1=i
                            f=wx
                            for u,a in singleton_end[i]:
                                forbidden=0
                                if l0>=a:forbidden|=1<<nc[0]
                                if l1>=a:forbidden|=1<<nc[1]
                                if len(Cs[i])>1:forbidden|=1<<nc[b^next(iter(sides[u][i]))]
                                if a<i and len(Cs[a])>1:forbidden|=1<<nc[last^next(iter(sides[u][a]))]
                                f*=sum(M[u][c] for c in range(3) if not(forbidden>>c&1))
                                if not f:break
                            if f:out[((l0,l1,b if len(Cs[i])>1 else last),m,cc)]+=val*f
                    states=out
                if ends[t]:
                    gone=set(ends[t]); keep=[a for a,u in enumerate(active) if u not in gone]
                    forget=[a for a,u in enumerate(active) if u in gone and u in right]
                    out=defaultdict(int)
                    for (ss,m,cc),val in states.items():
                        mm=list(m)
                        for a in forget:mm[cc[a]]=min(mm[cc[a]],active[a])
                        out[(ss,tuple(mm),tuple(cc[a] for a in keep))]+=val
                    active=[active[a] for a in keep];states=out
                states=filter_states(states,t)
            assert not states or not active
            total+=sum(states.values())
    return total


def brute_weighted(G,W):
    n=len(G); C=[-1]*n
    def f(left):
        if not left:return 1
        avail={u:[c for c,w in enumerate(W[u]) if w and all(C[v]!=c for v in G[u])] for u in left}
        u=min(left,key=lambda v:(len(avail[v]),-len(G[v])))
        ans=0
        for c in avail[u]:
            C[u]=c;ans+=W[u][c]*f(left-{u})
        C[u]=-1
        return ans
    return f(set(range(n)))


def family_chain(q, hub=True):
    """One right overlap cluster spans all q X comps; both tracked depths <=2."""
    H=list(range(q,0,-1)) if hub else []
    h=H[:]; X={}; L={}; R={}; scale=10*(q+1)
    for i in range(q,0,-1):
        L[i]=len(h);h.append(-i);X[i]=len(h);h.append(scale*i)
    p=len(h);h.append(scale*(q+1))
    for i in range(1,q):R[i]=len(h);h.append(scale*(i+1)+1)
    e=list(range(len(h)))
    for a in range(len(H)):e[a]=X[1]
    for i in range(1,q+1):
        e[L[i]]=L[i-1] if i>1 else X[1]
        e[X[i]]=R[min(i,q-1)]
    for i in R:e[R[i]]=R[min(q-1,i+(2 if i%4==1 else 1))]
    return h,e


def family_unscoped(q):
    """q unscoped vertices on each residual side, all with bounded intervals."""
    h=[]; X={}; U={}; L={}; R={}; V={}
    for i in range(q,0,-1):
        X[i]=len(h);h.append(10*i)
        U[i]=len(h);h.append(10*i-2)
        L[i]=len(h);h.append(10*i+1)
    p=len(h);h.append(10*q+9)
    for i in range(1,q+1):
        R[i]=len(h);h.append(10*i+2)
        V[i]=len(h);h.append(10*i+3)
    e=list(range(len(h)))
    for i in range(1,q+1):
        e[X[i]]=R[i];e[U[i]]=L[i];e[R[i]]=V[i]
        if i<q:e[V[i]]=R[i+1]
    return h,e


def unscoped_formula(q):
    # 3 choices of pivot; left L-U path gives 4 per X; right sequence R_i,V_i.
    # X choice counts (2,1,1) for R color (pivot, other, other).
    t=[2,1,1]
    for _ in range(q-1): t=[w*(sum(t)+t[c]) for c,w in enumerate((2,1,1))]
    return 3*4**q*2*sum(t)


def test():
    rng=Random(504143);stats={m:{} for m in ['tight','envelope']};count=0
    for n in range(1,5):
        for h in permutations(range(n)):
            for e in product(*(range(i,n) for i in range(n))):
                W=[[rng.randrange(4) for _ in range(3)] for _ in h]
                b=brute_weighted(graph(h,e),W)
                for m in stats:assert sweep_count(h,e,W,m,stats=stats[m])==b,(h,e,W,m,b)
                count+=1
    for _ in range(2600):
        n=rng.randrange(1,11);h=list(range(n));rng.shuffle(h)
        e=[rng.randrange(i,n) for i in range(n)]
        W=[[rng.randrange(4) for _ in range(3)] for _ in h]
        b=brute_weighted(graph(h,e),W)
        for m in stats:assert sweep_count(h,e,W,m,stats=stats[m])==b,(h,e,W,m,b)
        count+=1
    print('PASS',count,'independent weighted brute-force comparisons in each mode',stats,flush=True)
    for q in (3,6,12,24):
        h,e=family_chain(q);G,p,X,Cs,ci,sig,bip,L,R,J,isolated,tracked=prepare(h,e)
        assert len(Cs)==q and len(isolated)==q and len(tracked)==q
        assert all(len(J[u])==2 for u in R) and len(components(G,tracked))==1
        s={};c=sweep_count(h,e,mode='tight',stats=s)
        assert c>0 and s['depth']<=4,(q,s)
        print('chain',q,'n',len(h),'count',c,'stats',s,flush=True)
    for q in (1,3,6,12,24):
        h,e=family_unscoped(q);s={};c=sweep_count(h,e,mode='envelope',stats=s)
        assert c==unscoped_formula(q),(q,c,unscoped_formula(q))
        assert s['left_unscoped']==q and s['right_unscoped']==q and s['depth']<=6,(q,s)
        print('unscoped',q,'n',len(h),'count',c,'stats',s,flush=True)


if __name__=='__main__':test()
