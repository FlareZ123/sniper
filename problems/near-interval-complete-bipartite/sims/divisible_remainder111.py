#!/usr/bin/env python3
"""Construct an optimal near-interval coloring when m=g*r, n=q*m+r.
Use r copies of each column palette, group rows into g groups of size r.
Zero-based colors. Group-level assignments expand to Latin r-by-r blocks.
"""
def construct(g,r,q,full=False):
    assert g>=2 and 1<=q<r
    m=g*r;d=r-q;L=m+1;n=q*m+r;s=d*(g-1);t=n+s;B=q*g+1
    groups=[]
    def add(a):
        i=len(groups);groups.append([a,None]);return i
    def hole(i,c):
        a,h=groups[i];assert h is None and a<=c<a+L
        groups[i][1]=c
    A=[[add(j*d) for j in range(g)]]
    E=[]
    for k in range(q):
        if k:
            A.append([None]+[add(k*L+j*d) for j in range(1,g)])
        v=g*(r-k-1)
        E.append(add(k*L+v))
        # Every current ordinary and new extra has exactly one hole.
        active=A[k][(1 if k else 0):]+[E[k]]
        for j,i in enumerate(active): hole(i,k*L+v+j)
    assert len(groups)==B
    # Merge the boundary pairs of time colors c and c+n.
    at=[{} for _ in range(n)]
    for i,(a,h) in enumerate(groups):
        assert 0<=a<=a+L-1<t and h is not None
        for c in range(a,a+L):
            if c==h: continue
            j=c%n
            assert i not in at[j]
            at[j][i]=c
    assert all(len(v)==g for v in at)
    # Choose one d-block at each transition. Initial/terminal boundary pairs
    # are represented by their smaller color. No chosen block overlaps holes.
    starts=list(range(0,s,d))+[s]
    for k in range(1,q):
        # After the preceding overlap, then each ordinary replacement.
        # First segment may start at kL or earlier; kL works.
        starts.extend(k*L+j*d for j in range(g))
    # After final overlap, all final groups active at qL..qL+d-1.
    starts.append(q*L)
    assert len(starts)==B
    used=set()
    entry={}
    for b,a in enumerate(starts):
        S=set(at[a]);prev=set(at[starts[b-1]])
        new=S-prev
        assert len(new)==1,(g,r,q,b,new,prev,S)
        j=new.pop();assert j not in entry;entry[j]=b
        for c in range(a,a+d):
            assert c not in used and set(at[c])==S,(g,r,q,b,c)
            used.add(c)
    assert len(entry)==B and len(used)==B*d
    by_group=[[[] for _ in range(g)] for _ in range(B)]
    for b,a in enumerate(starts):
        for c in range(a,a+d):
            labels=set()
            for j,col in at[c].items():
                label=(b-entry[j])%B
                assert label<g and label not in labels
                labels.add(label)
                by_group[j][label].append(col)
                assert label*d<=col<label*d+n,(g,r,q,b,c,j,col,label)
            assert len(labels)==g
    assert all(len(x)==d for v in by_group for x in v)
    # The residual times occur in q segments of length g*q+1.
    # Each consists of constant-active-set chunks of length g and
    # one g+1-time complete bipartite graph minus a perfect matching.
    def regular_chunk(a):
        js=sorted(at[a]);assert len(js)==g
        for l in range(g):
            c=a+l;assert c not in used and set(at[c])==set(js)
            used.add(c)
            for i,j in enumerate(js):
                by_group[j][(i+l)%g].append(at[c][j])
    def exceptional_chunk(a):
        times=range(a,a+g+1)
        js=sorted(set().union(*(set(at[c]) for c in times)))
        assert len(js)==g+1
        missing=[(set(js)-set(at[c])).pop() for c in times]
        assert sorted(missing)==js
        for c,h in zip(times,missing):
            assert c not in used and len(at[c])==g
            used.add(c)
            for j in at[c]:
                label=(js.index(j)-js.index(h))%(g+1)-1
                assert 0<=label<g
                by_group[j][label].append(at[c][j])
    for k in range(q):
        a=k*L+g*d
        for _ in range(q-k-1):
            regular_chunk(a);a+=g
        assert a==k*L+g*(r-k-1)
        exceptional_chunk(a);a+=g+1
        for _ in range(k):
            regular_chunk(a);a+=g
        assert a==(k+1)*L
    assert len(used)==n
    assert all(len(x)==r for v in by_group for x in v)
    for label in range(g):
        cs=[c for v in by_group for c in v[label]]
        assert len(cs)==n and sorted(cs)==list(range(label*d,label*d+n))
    for j,(a,h) in enumerate(groups):
        assert sorted(c for x in by_group[j] for c in x)==[c for c in range(a,a+L) if c!=h]
    # Rows (label,u), columns (j,v), with u,v in Z/r. Latin block expansion.
    if full:
        mat=[[by_group[j][i][(u+v)%r] for j in range(B) for v in range(r)] for i in range(g) for u in range(r)]
        assert all(sorted(row)==list(range((i//r)*d,(i//r)*d+n)) for i,row in enumerate(mat))
        for j,col in enumerate(zip(*mat)):
            a,h=groups[j//r];assert sorted(col)==[c for c in range(a,a+L) if c!=h]
        return mat
    return by_group

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--g',type=int,default=10);p.add_argument('--r',type=int,default=10)
    a=p.parse_args();count=0
    for g in range(2,a.g+1):
        for r in range(2,a.r+1):
            for q in range(1,r):
                construct(g,r,q,full=(g*r<=30));count+=1
    print(count,'parameter triples passed')
