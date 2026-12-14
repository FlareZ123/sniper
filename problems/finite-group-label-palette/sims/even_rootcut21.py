"""One-star constructor for even genuine root cut >=4 (Agent 21).
All normal incidence parities are arbitrary. For >=4 even-order roots no
exceptional B assumption is needed. Two roots require distinct B.
"""
from collections import Counter
import random
import networkx as nx
from pinned_factor21 import construct, check
from odd_rootcut21 import root_cut, random_J, cubic_J


def solve(E,R,N,stats):
    J=nx.Graph();J.add_nodes_from(R);J.add_edges_from((u,v) for u,v,t in E if u in R and v in R)
    d=Counter(v for u,w,t in E for v in (u,w));B={v:d[v]//2%2 for v in R}
    assert len(R)%2==0 and nx.is_connected(J) and nx.is_bipartite(J)
    assert all(d[v]%2==0 for v in d)
    assert len(R)>=4 or sum(B.values())%2==1
    c=nx.bipartite.color(J);p=dict(N);p.update({u:c[u]^B[u] for u in R})
    if sum(p.values())%2==0:
        stats['easy']+=1;out=construct(E,{},p)
        assert out is not None
        return out
    v=min(R,key=lambda u:J.degree(u));h=J.degree(v);L=list(J[v]);stats[f'h{h}']+=1
    m=sum(B[u]!=B[v] for u in L)
    # Use middle-zero sector exactly when every neighbor has equal B.
    z=0 if m==0 else 1
    cv={u:c[u]^c[v]^(1-z) for u in R};cv[v]^=1
    p=dict(N);p.update({u:cv[u]^B[u] for u in R})
    if z==0:
        pins={v:4};pins.update({u:0 for u in L});stats['zero_sector']+=1
    else:
        pins={v:2};pins.update({u:2 if B[u]!=B[v] else -2 for u in L});stats['two_sector']+=1
    free={u:p[u] for u in p if u not in pins}
    assert all(((d[u]+s)//2)%2==p[u] for u,s in pins.items())
    out=construct(E,pins,free);assert out is not None,(E,R,N,v,pins)
    assert check(E,pins,free,out)
    r=Counter()
    for (u,w,t),(a,b) in zip(E,out):r[u]+=a;r[w]+=b
    assert all((d[u]//2+r[u]-d[w]//2-r[w])%4!=0 for u,w in J.edges)
    assert all(r[u]%2==q for u,q in N.items())
    return out


def make_case(J,rng,dense,force_same):
    R=sorted(J.nodes());n=len(R);E=[(u,v,0) for u,v in J.edges];N={}
    def add(stubs):
        z=n+len(N);N[z]=rng.randrange(2);E.extend((u,z,0) for u in stubs)
    if dense:
        for i,u in enumerate(R):add([u,R[(i+1)%n]])
    for _ in range(rng.randrange(5)):
        add([rng.choice(R) for j in range(2*rng.randrange(1,4))])
    d=Counter(v for u,w,t in E for v in (u,w))
    bad=[u for u in R if d[u]%2];rng.shuffle(bad);assert len(bad)%2==0
    for u,v in zip(bad[::2],bad[1::2]):add([u,v])
    for u in rng.sample(R,rng.randrange(n+1)):add([u,u])
    if not N:add([R[0]]*4)
    d=Counter(v for u,w,t in E for v in (u,w))
    if n==2 and sum(d[u]//2 for u in R)%2==0:add([R[0]]*2)
    if n>=4 and force_same:
        v=min(R,key=lambda u:J.degree(u));b=d[v]//2%2
        for u in J[v]:
            if d[u]//2%2!=b:add([u,u])
    d=Counter(v for u,w,t in E for v in (u,w));c=nx.bipartite.color(J)
    if (sum(c[u]^(d[u]//2%2) for u in R)+sum(N.values()))%2==0:N[min(N)]^=1
    return E,R,N


def main():
    rng=random.Random(2104116);stats=Counter();eligible=skip=nonexceptional=global2=0
    for i in range(1800):
        if i%6==0:J=cubic_J(rng,rng.randrange(3,8))
        elif i%6==1:J=nx.cycle_graph(2*rng.randrange(2,8))
        elif i%6==2:J=nx.complete_bipartite_graph(4,4)
        elif i%6==3:J=random_J(rng,2*rng.randrange(1,7),rng.random())
        elif i%6==4:J=nx.complete_bipartite_graph(5,5)
        else:J=random_J(rng,2*rng.randrange(2,7),rng.random())
        E,R,N=make_case(J,rng,i%3!=0,i%5==0)
        if root_cut(E,R)<4:skip+=1;continue
        solve(E,R,N,stats);eligible+=1
        d=Counter(v for u,w,t in E for v in (u,w))
        nonexceptional+=sum(d[u]//2 for u in R)%2==0
        global2+=any(d[z]==2 for z in N)
    print(dict(seed=2104116,eligible=eligible,ineligible_rootcut=skip,nonexceptional=nonexceptional,global_connectivity_two=global2,**stats),flush=True)

if __name__=='__main__':main()
