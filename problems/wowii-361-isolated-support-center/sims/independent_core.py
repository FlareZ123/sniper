"""Exact diagnostics for WOWII 361 and 376. Python 3, networkx >=3.0."""
import sys
from pathlib import Path
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "wowii-348-total-domination-boundary" / "sims"))
from sharp_total_domination import total_domination

def distances(g,root):
    p={root:None}; d={root:0}; order=[root]
    for u in order:
        for v in g[u]:
            if v!=p[u]:
                p[v]=u; d[v]=d[u]+1; order.append(v)
    return p,d,order

def centers_medians(g):
    root=next(iter(g)); p,d,order=distances(g,root)
    a=max(d,key=d.get); _,da,_=distances(g,a)
    diam=max(da.values())
    count={v:1 for v in g}; sums={root:sum(d.values())}; n=len(g)
    for v in reversed(order[1:]):count[p[v]]+=count[v]
    for v in order[1:]:sums[v]=sums[p[v]]+n-2*count[v]
    med=sum(x==min(sums.values()) for x in sums.values())
    return 1+diam%2,med

def check(g):
    s=total_domination(g); n=len(g)
    deg=dict(g.degree()); S={v for v in g if any(deg[w]==1 for w in g[v])}
    I={v for v in S if not (set(g[v])&S)}
    Delta=max(deg.values()); M={v for v in g if deg[v]==Delta}
    Q={v for v in M if not (set(g[v])&M)}
    c,med=centers_medians(g)
    assert s>=len(I)+c,(n,s,len(I),c)
    assert s>=len(Q)+med,(n,s,len(Q),med)
    support_form=(bool(I) and (len(S)==1 or (S==I and
        len({v for v in g if deg[v]>1 and v not in I})==1 and
        all(any(w not in I and deg[w]>1 for w in g[v]) for v in I))))
    assert (s==len(I)+1)==support_form,(n,s,I,S,deg)
    max_form=bool(Q) and any(
        set(g[w])>=Q and all(v in Q or v==w or deg[v]==1 for v in g)
        for w in g if w not in Q and deg[w]<Delta)
    assert (s==len(Q)+1)==max_form,(n,s,Q,deg)
    return int(s==len(I)+c),int(s==len(Q)+med)

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 17
    count=ties1=ties2=0
    for n in range(3,lim+1):
        num=0
        for g in nx.nonisomorphic_trees(n):
            a,b=check(g);ties1+=a;ties2+=b;num+=1
        count+=num;print(f'n={n}: {num} PASS',flush=True)
    print(f'{count} trees; equality counts {ties1}, {ties2}; both exact one-extra-vertex classifications PASS')

if __name__=='__main__':main()
