"""Sharp high-overlap linear-excess profile: future-pivot schedules and entry charges."""
from itertools import combinations
from fractions import Fraction
from psd_overlap_capacity_agent10 import graph, components, run
from psd_fixed_time_overlap_agent10 import F, pivots, add
from psd_near_serial_overlap_agent10 import solve, check


def family(k,t,e):
    assert 1<=e<=k-3
    S=set(range(k)); s,w=k-1,k-2
    blocked=S-set(range(e))-{s}
    a=graph(k,list(combinations(range(k-1),2))+[(s,h) for h in blocked])
    order=[]; tails=set()
    for i in range(e):
        H=[h for h in range(i+1,k-2) if h!=e]
        assert len(H)==k-i-4
        Q=add(a,[e if i==0 else i-1,*pivots(H,t),[i,s],[w,s]])
        order.extend(Q[:-1]); tails.add(Q[-1])
    x=order.pop(0)
    v=add(a,[[e-1,s]])[0];y=add(a,[[*sorted(blocked),s]])[0]
    order.extend([v,s]);tails.add(y)
    return a,S,(S-{s})|{x},[{v} for v in order]+[tails]


def gram(a,S,e):
    k=len(S);s=k-1;R=sorted(set(a)-S)
    A=[[4 if u==v else -int(v in a[u]) for v in R] for u in R]
    b={h:[Fraction(int(h in a[v])) for v in R] for h in S}
    u=solve(A,b[s]);assert all(v>0 for v in u)
    for h in range(e):
        I=[i for i,v in enumerate(b[h]) if v]
        assert len(I)>=2
        b[h][I[-1]]=-sum(u[i] for i in I[:-1])/u[I[-1]]
    X={h:solve(A,b[h]) for h in S};c={v:set(a[v]) for v in a}
    for i,j in combinations(S,2):
        cross=sum(x*y for x,y in zip(b[i],X[j]))
        if j==s:assert bool(cross)==(i>=e)
        c[i].discard(j);c[j].discard(i)
        if cross:c[i].add(j);c[j].add(i)
    return c


def comp_bound(K,l,t):
    if t==1:return K
    return F(K,t)-1+(l-1)*(F(K,t-1)-1)+4*(t-1)*l*(K+l)*(K+1)**(t-2)


def charges(a,S,T,fast,slow):
    k=len(S);t=len(fast);e=len(a)-k-len(slow);s=next(iter(S-T));x=next(iter(T-S))
    C=list(components(a,set(a)-S));label={v:i for i,D in enumerate(C) for v in D}
    X=set().union(*(r for r in slow if len(r)>1));B=T|X;pred={}
    for r in slow:
        if len(r)>1:continue
        v=next(iter(r));u=next(u for u in B if a[u]&(set(a)-B)=={v});pred[v]=u;B.add(v)
    assert B==set(a)
    LC=sum(sum(pred.get(v) not in D for v in D) for D in C)
    B=set(T);visited=set();spent=set();total_l=0;entry_checks=0;detached=0;main_targets=0
    for ri,r in enumerate(slow):
        if s in B:break
        M=next(D for D in components(a,set(a)-B) if s in D)
        detached+=len(r-M);main_targets+=len(r&M-S)
        incoming=sorted({label[v] for v in (r&M)-S}-visited)
        for j in incoming:
            W=C[j]&M
            boundary=set().union(*(a[v] for v in W))-W
            assert boundary<=S|{x}
            assert not boundary&spent
            K=len(boundary);l=sum(pred.get(v) not in W for v in W)
            assert K>0 and l>0
            assert len(W)<=comp_bound(K,l,t)
            assert K<=k-len(spent)+int(x in boundary)
            total_l+=l;entry_checks+=1;visited.add(j)
            if x not in C[j]:
                h=next(h for h in S&B if h not in spent and len(a[h]&M)==1 and (a[h]&M)<=(r&W))
                spent.add(h)
        B|=r
    else:ri=len(slow)
    assert detached<=e
    assert len(visited)<=e+2
    assert total_l<=LC+e+1
    # Every target outside the last-completing component after s is charged to excess.
    tail_rounds=[];seen_s=False
    for r in slow:
        if seen_s:tail_rounds.append(r)
        if s in r:seen_s=True
    if tail_rounds:
        D=C[label[next(iter(tail_rounds[-1]))]]
        assert sum(len(r-D) for r in tail_rounds)<=e
    return entry_checks


def atlas():
    import networkx as nx
    graphs=pairs=entries=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        graphs+=1;a=graph(len(G),G.edges())
        for k in range(1,len(a)):
            seeds=[]
            for S in combinations(a,k):
                S=set(S);r=run(a,S)
                if r:seeds.append((S,r))
            if seeds:break
        for S,fast in seeds:
            for T,slow in seeds:
                if len(S&T)!=k-1:continue
                entries+=charges(a,S,T,fast,slow);pairs+=1
    return graphs,pairs,entries


def main():
    import sys
    families=grams=entries=0
    for t in range(1,5):
        for k in range(4,17 if t<=2 else 11):
            for e in range(1,k-2):
                a,S,T,order=family(k,t,e)
                assert len(a)==k+2+sum(F(k-i-4,t)+2 for i in range(e))
                check(a,S,T,k,t,e,order)
                entries+=charges(a,S,T,run(a,S),run(a,T));families+=1
                if k<=8 and len(a)<=24:
                    b=gram(a,S,e);check(b,S,T,k,t,e,order);grams+=1
    print('PASS future-pivot families, rational Grams, entry charges:',families,grams,entries,flush=True)
    if '--atlas' in sys.argv:
        print('PASS atlas graphs, ordered high-overlap pairs, entry checks:',*atlas(),flush=True)


if __name__=='__main__':main()
