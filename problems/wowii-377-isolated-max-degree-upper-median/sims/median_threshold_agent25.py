#!/usr/bin/env python3
"""Independent exact checks for the upper-median-two sharp threshold.
Requires networkx for the finite equality census only.
"""
from collections import Counter
from itertools import combinations
import networkx as nx

def bound(d,q,r):
    if r<1: return False
    if q==0: return r+2*(r//2)>=2*d
    if d==3: return r>=2 and q<=4*r-2
    if d==4: return q<=3*r-4 and not (q==1 and r==2)
    return (d-3)*q+4 <= r+2*min(r,(q+r)//2)

def threshold(d,q):
    r=1
    while not bound(d,q,r): r+=1
    return r

def construct(d,q,r):
    assert bound(d,q,r)
    G=nx.Graph(); D=set(); marks=set(); selected=[]; ports=[]
    def v(sel=False,mark=False):
        x=len(G); G.add_node(x)
        if sel: D.add(x)
        if mark: marks.add(x)
        return x
    def edge(x,y): G.add_edge(x,y)
    if q==0 or q<r:
        t=q+r; c=t//2
        for i in range(c):
            x=v(True,i<q or q==0 and i==0)
            y=v(True,q==0 and i==0)
            edge(x,y)
            if i==0 and t%2:
                z=v(True); edge(y,z); y=z
            ports.append([x,y])
        for i in range(c-1):
            x,y=v(),v(); edge(ports[i][1],x); edge(x,y); edge(y,ports[i+1][0])
    else:
        s=max(0,(q+1)//2-r) if d in (3,4) else 0
        c=r+s
        assert c+s<=q<=2*c and (d-1)*s<=c-1
        # First construct the loose chain of connector hyperedges on component indices.
        anchor=0; count=1; connectors=[]; centers=set()
        for h in [d]*s+[2]*(c-1-(d-1)*s):
            fresh=list(range(count,count+h-1)); count+=h-1
            comp=[anchor]+fresh; center=fresh[0] if h==d and d!=2 else None
            if center is not None: centers.add(center)
            connectors.append((comp,center)); anchor=fresh[-1]
        assert count==c and len(centers)==s
        extra=q-s-c
        hubs=[]
        for i in range(c):
            w=v(True); a=v(True,True); edge(w,a); hubs.append(w); selected.append(a)
            if i not in centers and extra:
                b=v(True,True); edge(w,b); extra-=1
        assert extra==0
        for comp,center in connectors:
            if center is None:
                x,y=v(),v(); edge(selected[comp[0]],x); edge(x,y); edge(y,selected[comp[1]])
            else:
                o=v(False,True); edge(o,hubs[center])
                for i in comp:
                    if i==center: continue
                    z=v(); edge(o,z); edge(z,selected[i])
    # Add only private leaves to selected vertices to realize the prescribed degrees.
    for a in sorted(D):
        deg=d if a in marks else 2
        assert G.degree(a)<=deg
        while G.degree(a)<deg: edge(a,v())
    assert nx.is_tree(G)
    assert all(any(y in D for y in G[x]) for x in G)
    assert len(D)==q+r
    degrees=dict(G.degree()); M={x for x in G if degrees[x]==d}
    assert max(degrees.values())==d
    assert sum(not any(y in M for y in G[x]) for x in M)==q
    L=sum(x==1 for x in degrees.values()); assert 2*L<=len(G)
    return G,D

def gamma_core(C,target):
    """Independent literal enumeration of core subsets; supports are forced."""
    m=len(C); adj=[sum(1<<j for j in C[i]) for i in range(m)]
    must=sum(1<<i for i in C if C.degree(i)<target[i])
    full=(1<<m)-1
    free=full^must
    best=m
    s=free
    while True:
        mask=must|s
        if mask.bit_count()<best and all(mask&a for a in adj): best=mask.bit_count()
        if not s: break
        s=(s-1)&free
    return best

def canon(G):
    # Canonical rooting at every vertex, independent of center routine.
    def rooted(a,p): return '('+''.join(sorted(rooted(b,a) for b in G[a] if b!=p))+')'
    return min(rooted(a,-1) for a in G)

def census():
    hits=set(); tested=0
    for m in range(2,12):
        for C in nx.nonisomorphic_trees(m):
            for d in (3,4):
                if d==4 and m!=6: continue
                if max(dict(C.degree()).values())>d: continue
                # The degree-four equality case has exactly two degree-four marks and no degree-three vertex.
                if d==4:
                    choices=combinations(range(m),2)
                else:
                    choices=([i for i in range(m) if mask>>i&1] for mask in range(1,1<<m))
                for choice in choices:
                    M=set(choice); target=[d if i in M else 2 for i in range(m)]
                    if any(C.degree(i)>target[i] for i in range(m)): continue
                    q=sum(not any(j in M for j in C[i]) for i in M)
                    if not q or not bound(d,q,2): continue
                    L=2+(d-2)*len(M)
                    if L>m: continue
                    if d==3 and m>q+5: continue
                    tested+=1
                    if gamma_core(C,target)!=q+2: continue
                    T=C.copy()
                    for i in C:
                        for _ in range(target[i]-C.degree(i)): T.add_edge(i,len(T))
                    hits.add((d,q,len(T),canon(T)))
    expected={(3,1):2,(3,2):8,(3,3):5,(3,4):8,(3,5):3,(3,6):1,(4,2):3}
    counts=Counter((d,q) for d,q,n,k in hits)
    assert counts==expected,(counts,expected)
    assert max(n for d,q,n,k in hits)==19
    assert sum(n==19 for d,q,n,k in hits)==1
    print('Equality census PASS:', tested,'marked core candidates;',dict(sorted(counts.items())),'+ P4; max n=19 unique')
    return hits

def main():
    n=0
    for d in range(3,21):
        for q in range(101):
            r=threshold(d,q)
            construct(d,q,r); n+=1
            for rr in (r+1,r+2): construct(d,q,rr); n+=1
    print('Constructive threshold PASS:',n,'exact trees')
    census()
if __name__=='__main__': main()
