#!/usr/bin/env python3
"""Independent exact fragment, graph-marker and quantitative checks.
The all-input undecidability reduction is analytic; these are finite diagnostics.
"""
from collections import Counter

H = (18, 3, 17, [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),
    (2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),
    (6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),
    (11,15),(12,13),(13,15),(14,16),(16,17)])
D = (4,0,1,[(0,2),(0,3),(1,2),(1,3),(2,3)])
E = (6,0,3,[(i,j) for i in range(3) for j in range(3,6) if (i,j)!=(0,3)])


def adjacency(n, edges):
    a=[set() for _ in range(n)]
    for x,y in edges:
        assert 0<=x<n and 0<=y<n and x!=y and y not in a[x]
        a[x].add(y); a[y].add(x)
    return a


def components(a, vertices):
    left=set(vertices); out=[]
    while left:
        v=left.pop(); c={v}; stack=[v]
        while stack:
            for w in a[stack.pop()] & left:
                left.remove(w); c.add(w); stack.append(w)
        out.append(c)
    return out


def short(a, root):
    def dfs(path):
        if len(path)>=3 and root in a[path[-1]]: return True
        if len(path)==5: return False
        return any(dfs(path+[v]) for v in a[path[-1]] if v not in path)
    return dfs([root])


def table(fragment):
    n,x,y,edges=fragment
    a=adjacency(n,edges)
    assert len(components(a,range(n)))==1
    assert [len(row) for row in a]==[2 if i in (x,y) else 3 for i in range(n)]
    assert y not in a[x] and all(short(a,v) for v in range(n))
    c=[[0,0],[0,0]]; masks=[(1<<u)|(1<<v) for u,v in edges]
    for mask in range(1<<n):
        if all(mask&em!=em for em in masks):
            c[(mask>>x)&1][(mask>>y)&1]+=1
    return c


def payload(t,high):
    a,b,c,d=(11,7,5,4) if high else (4,3,2,1)
    x,y=19,9
    for _ in range(t):x,y=a*x+b*y,c*x+d*y
    return 28*x+19*y


def module_graph(odd, fragment, t):
    # Single tile of matching colors, genuine torus, including the odd dummy port.
    L=4 if odd else 3
    gaps=[1,3,5,7,9] if odd else [1,3,5,7]
    q=sum(gaps); P=L*L*q
    p=lambda x,y,j: ((x%L)*L+(y%L))*q+j
    edge=[]; pairs=[]; offsets=[0]
    for g in gaps[:-1]: offsets.append(offsets[-1]+g)
    for x in range(L):
        for y in range(L):
            edge.extend((p(x,y,j),p(x,y,(j+1)%q)) for j in range(q))
            for start,g in zip(offsets,gaps):
                pairs.extend((p(x,y,start+j),p(x,y,start+j+1)) for j in range(1,g,2))
            pairs.append((p(x,y,offsets[0]),p(x,y+1,offsets[2])))
            pairs.append((p(x,y,offsets[1]),p(x+1,y,offsets[3])))
            if odd and x%2==0:pairs.append((p(x,y,offsets[4]),p(x+1,y,offsets[4])))
    assert Counter(z for pair in pairs for z in pair)==Counter(range(P))
    n=P; ksize=36+t*fragment[0]; expected=[]
    for u,v in pairs:
        prev=u; start=n
        for f,reverse in [(H,False)]+[(fragment,False)]*t+[(H,True)]:
            size,x,y,edges=f
            if reverse:x,y=y,x
            edge.extend((n+i,n+j) for i,j in edges)
            edge.append((prev,n+x)); prev=n+y;n+=size
        edge.append((prev,v));expected.append(set(range(start,n)))
    a=adjacency(n,edge)
    assert all(len(row)==3 for row in a) and len(components(a,range(n)))==1
    S={v for v in range(n) if short(a,v)}
    assert S==set(range(P,n))
    assert {frozenset(c) for c in components(a,S)}=={frozenset(c) for c in expected}
    assert all(len(c)==q for c in components(a,set(range(P))))
    assert n==P+len(pairs)*ksize
    return n


def main():
    assert table(H)==[[1273,603],[608,288]]
    assert table(D)==[[3,1],[1,1]] and table(E)==[[7,4],[4,1]]
    a,b=2,99
    for q in range(401):
        if q>=16: assert 144806**q<=1000**q*a<=144807**q
        a,b=b,99*b+6633*a
    for s in range(1,101):
        for t in range(s):
            gaps=(1,3,5,2*t+7,4*s+5-2*t)
            assert all(g%2==1 for g in gaps) and list(gaps)==sorted(set(gaps))
            assert sum(gaps)==4*s+21
    assert payload(1000,True)*144806**2*1000000**6038>1559200**6038*1000**2
    assert payload(2000,False)*144807**2*1000000**8038<1522540**8038*1000**2
    assert 5*1000000**4<1495349**4 and 15*1000000**6>1570417**6
    sizes=[module_graph(o,f,t) for o in (False,True) for f in (D,E) for t in (0,1,2)]
    print('PASS 262144 H masks, 16 D masks, 64 E masks; 385 trace checks; 5050 odd gap tuples; 2 padded exact inequalities; 12 graph constructions',sizes)


if __name__=='__main__': main()
