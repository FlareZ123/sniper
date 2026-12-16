"""Independent exact regression for the Min-Rep to reversible f-critical reduction.
Enumerates canonical states *including* inconsistent labels/constraints; all
noncanonical path states are excluded mathematically by threshold 1.
"""
from itertools import product, combinations
from collections import defaultdict

def build(r, groups):
    pairs=[(j,u,v) for j,es in enumerate(groups) for u,v in (es*2 if len(es)==1 else es)]
    t=[sum(x in (u,v) for j,u,v in pairs) for x in range(r)]
    A=[x+1 for x in t]; s=len(groups); P=len(pairs)
    B=4+2*s+2*sum(A)+2*P
    L=max(4*max(A)+4,B+3*s)
    G=defaultdict(set); f={}; fixed=set(); core=set(); paths=[]
    def edge(u,v):
        G[u].add(v); G[v].add(u)
    def leaf(u):
        v=('leaf',u,len(G[u])); edge(u,v); f[v]=2; fixed.add(v)
    anchors=[('a',j) for j in range(4)]
    labels=[('q',x) for x in range(r)]
    constraints=[('e',j) for j in range(s)]
    core.update(anchors+labels+constraints); fixed.update(anchors)
    for x,q in enumerate(labels):
        for _ in range(A[x]): leaf(q)
        path=[('r',x,i) for i in range(L)]; paths.append(path)
        for u,v in zip(path,path[1:]): edge(u,v)
        for i,v in enumerate(path):
            f[v]=1
            if i%4==0 and i//4<A[x]: edge(v,q); leaf(v)
            else: edge(v,anchors[i%4])
        f[q]=A[x]
    for j,e in enumerate(constraints):
        leaf(e); f[e]=sum(g==j for g,u,v in pairs)
    for h,(j,u,v) in enumerate(pairs):
        path=[('p',h,i) for i in range(3)]; paths.append(path)
        for x,y in zip(path,path[1:]): edge(x,y)
        for x,c in zip(path,(labels[u],constraints[j],labels[v])): edge(x,c); f[x]=1
        leaf(path[0]); leaf(path[2])
    for a in anchors: f[a]=len(G[a])+1
    assert len(fixed)+s==B and len(G)==B+r*(L+1)+3*P
    assert set(f)==set(G) and all(1<=f[v]<=len(G[v])+1 for v in G)
    # Graph structure: exact common-neighbor C4 test, bipartition/connectedness,
    # and direct 2-degenerate peeling.
    visited={anchors[0]:0}; stack=list(visited)
    while stack:
        v=stack.pop()
        for w in G[v]:
            if w not in visited: visited[w]=1-visited[v]; stack.append(w)
            else: assert visited[w]!=visited[v]
    assert len(visited)==len(G)
    for v in G:
        seen=set()
        for u in G[v]:
            for w in G[u]-{v}:
                assert w not in seen; seen.add(w)
    remaining={v:set(ns) for v,ns in G.items()}; todo=[v for v in G if len(G[v])<=2]
    while todo:
        v=todo.pop()
        if v not in remaining: continue
        for w in remaining.pop(v):
            remaining[w].remove(v)
            if len(remaining[w])==2: todo.append(w)
    assert not remaining
    return G,f,fixed,labels,constraints,paths,pairs,B,L

def check(r,groups):
    G,f,fixed,labels,cons,paths,pairs,B,L=build(r,groups)
    s=len(groups); P=len(pairs)
    def critical(S):
        # Literal update: chosen flips iff at least f opposite neighbors;
        # unchosen flips iff at least f chosen neighbors.
        for v in G:
            count=sum(w in S for w in G[v])
            if v in S:
                if len(G[v])-count>=f[v]: return False
            elif count<f[v]: return False
        return True
    opt=r+1
    for bits in product((0,1),repeat=r):
        if all(any(bits[u] and bits[v] for u,v in es) for es in groups): opt=min(opt,sum(bits))
    assert opt<=r
    best=len(G)+1; checked=0; yes=0
    # Keep fixed leaves/anchors; choose q,e independently of module variables.
    for bits in product((0,1),repeat=2*r+s+P):
        q=bits[:r]; e=bits[r:r+s]; m=bits[r+s:2*r+s]; p=bits[2*r+s:]
        expected=(all(e) and q==m and all(not p[h] or (q[u] and q[v]) for h,(j,u,v) in enumerate(pairs))
                  and all(any(p[h] for h,(g,u,v) in enumerate(pairs) if g==j) for j in range(s)))
        S=fixed|{v for v,b in zip(labels,q) if b}|{v for v,b in zip(cons,e) if b}
        S|={v for path,b in zip(paths,m+p) if b for v in path}
        actual=critical(S); checked+=1
        assert actual==expected,(groups,bits,actual,expected)
        if actual:
            yes+=1; best=min(best,len(S)); assert len(S)==B+(L+1)*sum(q)+3*sum(p)
    assert best==B+3*s+(L+1)*opt
    return checked,yes

if __name__=='__main__':
    # All nonempty one-superedge subsets of K_2,2 and every pair of
    # singleton constraints with distinct left/right group pairs.
    cases=[]
    E=[(u,v) for u in (0,1) for v in (2,3)]
    for h in range(1,len(E)+1):
        for es in combinations(E,h): cases.append((4,[list(es)]))
    for es in combinations(E,2): cases.append((4,[[es[0]],[es[1]]]))
    # Two distinct group pairs sharing a left group; all nonempty witnesses.
    for e1 in [[(0,2)],[(1,2)],[(0,2),(1,2)]]:
        for e2 in [[(0,3)],[(1,3)],[(0,3),(1,3)]]: cases.append((4,[e1,e2]))
    totals=[0,0]
    for r,groups in cases:
        a,b=check(r,groups); totals[0]+=a; totals[1]+=b
    print(f'{len(cases)} instances; {totals[0]} canonical states; {totals[1]} critical; all optimum and structural checks passed')
