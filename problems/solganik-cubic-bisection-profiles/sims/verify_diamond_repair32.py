"""Independent witness verifier: no search or bit-mask component routine.
Usage: python verify_diamond_repair32.py witnesses.csv
The case universe is all 125 capped length triples x 12 port/shape choices.
"""
import csv
import itertools as it
import sys
from collections import Counter

def build(shape,l,m,k,p,q):
    t=l+m+k
    n,r=4*t+6,2*t+4
    a=[(0,1,r),(2,3,r+1)]
    adj=[set() for _ in range(n)]
    def edge(u,v):
        assert u!=v
        adj[u].add(v); adj[v].add(u)
    for vs in a:
        for u,v in it.combinations(vs,2): edge(u,v)
    for j in range(t):
        x,y=4+2*j,r+2+2*j
        edge(x,x+1)
        for u in (x,x+1):
            for v in (y,y+1): edge(u,v)
    if shape==0:
        chains=[(a[0][i],a[1][(i+q)%3],L) for i,L in enumerate((l,m,k))]
    else:
        if m==0 or k==0: return None
        chains=[(a[0][p],a[1][q],l),(a[0][(p+1)%3],a[0][(p+2)%3],m),(a[1][(q+1)%3],a[1][(q+2)%3],k)]
    frozen=set()
    cur=0
    for u,v,L in chains:
        if L==4:
            for j in (cur+1,cur+2):
                frozen.update((4+2*j,5+2*j,r+2+2*j,r+3+2*j))
        for _ in range(L):
            w=r+2+2*cur
            edge(u,w); u=w+1; cur+=1
        edge(u,v)
    if any(len(ns)!=3 for ns in adj): return None
    if any(sum((v<r)==(w<r) for w in adj[v])>1 for v in range(n)): return None
    return adj,set(range(r)),frozen

def comp(adj,vertices):
    rem=set(vertices)
    while rem:
        root=next(iter(rem)); seen={root}; todo=[root]
        while todo:
            u=todo.pop()
            for v in adj[u]&vertices:
                if v not in seen: seen.add(v); todo.append(v)
        rem-=seen
        yield seen

def profile(adj,vertices):
    counts=Counter()
    for cc in comp(adj,vertices):
        ds=[len(adj[v]&cc) for v in cc]
        assert len(cc)<=5 and max(ds)<=2 and sum(ds)==2*(len(cc)-1)
        counts[len(cc)]+=1
    return counts

def phi(adj,red,final=False):
    vs=set(range(len(adj))); blue=vs-red
    assert len(red)==len(blue)
    pr,pb=profile(adj,red),profile(adj,blue)
    v=sum(abs(pr[i]-pb[i]) for i in (3,4,5))
    assert v<=1
    if final: assert v==0 and pr==pb
    return v

def verify(data):
    got={}
    for row in csv.reader(data):
        a=list(map(int,row)); key=tuple(a[:6])
        assert key not in got
        got[key]=(a[6],a[8:])
    counts=Counter(); invalid=0
    for l,m,k in it.product(range(5),repeat=3):
        for shape in range(2):
            for p in range(3 if shape else 1):
                for q in range(3):
                    key=(shape,l,m,k,p,q)
                    g=build(*key)
                    if g is None:
                        invalid+=1; assert key not in got; continue
                    assert key in got
                    d,fl=got.pop(key); counts[d]+=1
                    adj,Q,frozen=g; V=set(range(len(adj)))
                    assert len(list(comp(adj,V)))==1
                    assert all(v in V-frozen for v in fl)
                    assert 1<=d<=4 and len(fl)==1+2*d
                    v=fl[0]
                    assert v in Q and len(adj[v]&Q)==1
                    assert any(not(adj[w]&(V-Q)) for w in adj[v]-Q)
                    red=Q-{v}
                    assert phi(adj,red)==1
                    for x,y in zip(fl[1::2],fl[2::2]):
                        assert x in red and y in V-red
                        red=(red-{x})|{y}
                        phi(adj,red)
                    phi(adj,red,True)
    assert not got and invalid==564 and counts=={1:204,2:447,3:249,4:36},(invalid,counts)
    print("PASS 1500 rows, 936 valid configurations, 564 invalid; exchange counts",dict(sorted(counts.items())))

if __name__=="__main__":
    with open(sys.argv[1]) as f: verify(f)
