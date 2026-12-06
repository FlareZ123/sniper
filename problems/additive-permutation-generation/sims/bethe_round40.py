"""Exact degree-three rounding/perfect-matching gadget diagnostic."""
from itertools import product
from random import Random
from collections import defaultdict
from many_carry40 import enumerate_matchings
from padded_blind40 import interval

def instance(H,K,n,V):
    den=2*n; labels=[(j,x) for j in range(3) for x in V]
    p=[(-2*x+(n if j==0 else -n if j==1 else 0))%den for j,x in labels]
    loc=[{(j,x):i+off for i,row in enumerate(M) for j,x in enumerate(row)} for M,off in ((H,0),(K,len(V)))]
    edges={e:(loc[0][z],loc[1][z]) for e,z in enumerate(labels) if p[e]}
    adj=defaultdict(list)
    for e,(v,w) in edges.items():adj[v].append(e);adj[w].append(e)
    b={v:sum(p[e] for e in E)//den for v,E in adj.items()}
    assert all(sum(p[e] for e in E)==b[v]*den and 0<b[v]<len(E)<=3 for v,E in adj.items())
    typ={v:int(b[v]==2) for v in adj}
    side={v:(v>=len(V))^typ[v] for v in adj}
    g=defaultdict(list); q={}; paths={}; nid=2*len(V)
    def add(a,b,z):
        assert side[a]!=side[b] and 0<z<den
        g[a].append(b);g[b].append(a);q[frozenset((a,b))]=z
    for e,(v,w) in edges.items():
        z=p[e] if typ[v]==0 else den-p[e]
        if typ[v]==typ[w]:
            a,c=nid,nid+1;nid+=2;side[a]=not side[v];side[c]=side[v]
            add(v,a,z);add(a,c,den-z);add(c,w,z);paths[e]=(v,a,c,w)
        else:
            a=nid;nid+=1;side[a]=not side[v]
            add(v,a,z);add(a,w,den-z);paths[e]=(v,a,w)
    assert all(sum(q[frozenset((v,w))] for w in N)==den for v,N in g.items())
    assert sum(side[v] for v in g)*2==len(g)
    # Exact bijection via independent enumeration of left-side row decisions.
    left=sorted(v for v in adj if v<len(V));opts=[]
    for v in left:
        opts.append([set(E) for E in __import__('itertools').combinations(adj[v],b[v])])
    expected=set()
    for choices in product(*opts):
        E=set().union(*choices)
        if all(sum(e in E for e in adj[w])==b[w] for w in adj if w>=len(V)):expected.add(frozenset(E))
    def perms(free,chosen):
        if not free:yield chosen;return
        v=min(free,key=lambda x:sum(w in free for w in g[x]))
        for w in g[v]:
            if w in free:yield from perms(free-{v,w},chosen|{frozenset((v,w))})
    found=set();count=0
    for M in perms(set(g),set()):
        E=set()
        for e,P in paths.items():
            minority=frozenset(P[:2]) in M
            if minority!=bool(typ[P[0]]):E.add(e)
            if len(P)==4:assert (frozenset(P[-2:]) in M)==minority
            else:assert (frozenset(P[-2:]) in M)!=minority
        assert frozenset(E) in expected and frozenset(E) not in found
        found.add(frozenset(E));count+=1
    assert found==expected
    return count,len(g)

def main():
    rng=Random(401314); pairs=sol=nodes=0
    for n in (1,3,5,7,9):
        T,Z=enumerate_matchings(n);V=interval(n)
        test=product(T,Z) if n<=5 else ((rng.choice(T),rng.choice(Z)) for _ in range(100))
        for H,K in test:
            a,b=instance(H,K,n,V);pairs+=1;sol+=a;nodes+=b
    print(dict(pairs=pairs,exact_roundings=sol,gadget_nodes=nodes))
if __name__=='__main__':main()
