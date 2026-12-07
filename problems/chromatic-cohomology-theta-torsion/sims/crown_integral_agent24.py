"""Exact integral certificates for the three crown collars and ternary core."""
from collections import defaultdict

PAIRS = [(31930,18),(310,19058),(49,6779)]

def maximal(faces):
    fs = set(map(frozenset, faces))
    return sorted((tuple(sorted(f)) for f in fs if not any(f < g for g in fs)))

def collar(p,q):
    P = [{j+4 for j in range(4) if p>>(4*i+j)&1} for i in range(4)]
    Q = [{j for j in range(4) if q>>(4*i+j)&1} for i in range(4)]
    assert all(len(s)<4 for s in P+Q)
    f = {i:i for i in range(4)}
    g = {i+4:i for i in range(4)}
    for j in range(4):
        f[j+4] = min(i for i in range(4) if j+4 not in P[i])
        g[j] = min(i for i in range(4) if j not in Q[i])
    F = maximal([(Q[j]-{i}) | (P[i]-{j+4}) for i in range(4) for j in range(4)])
    V = set().union(*map(set,F))
    assert all(len(t)==3 for t in F)
    es = defaultdict(list)
    for i,t in enumerate(F):
        for j in range(3): es[t[:j]+t[j+1:]].append((i,(-1)**j))
    assert all(len(a)==2 for a in es.values())
    assert len(V)-len(es)+len(F)==2
    for v in V:
        link = defaultdict(set)
        for t in F:
            if v in t:
                a,b = [u for u in t if u!=v]
                link[a].add(b); link[b].add(a)
        assert all(len(a)==2 for a in link.values())
        seen={next(iter(link))}; todo=list(seen)
        while todo:
            for u in link[todo.pop()]-seen: seen.add(u); todo.append(u)
        assert seen==set(link)
    adj=defaultdict(list)
    for (i,a),(j,b) in es.values():
        adj[i].append((j,-a*b)); adj[j].append((i,-a*b))
    signs={0:1}; todo=[0]
    while todo:
        i=todo.pop()
        for j,x in adj[i]:
            if j in signs: assert signs[j]==signs[i]*x
            else: signs[j]=signs[i]*x; todo.append(j)
    assert len(signs)==len(F)
    def degree(h):
        out=0
        for i,t in enumerate(F):
            x=[h[v] for v in t]
            if set(x)=={1,2,3}:
                out+=signs[i]*(-1)**sum(x[a]>x[b] for a in range(3) for b in range(a+1,3))
        return out
    d=(degree(f),degree(g))
    assert all(abs(x)==1 for x in d)
    print(p,q,F,[signs[i] for i in range(len(F))],d)
    return P,Q,d

def main():
    core=[{0,3,4},{1,3,4},{2,3,4},{0,1,2,4},{0,1,2,3}]
    dl=[sum(i in F for F in core) for i in range(5)]
    dr=list(map(len,core))
    ds=[]
    for i,(p,q) in enumerate(PAIRS):
        P,Q,d=collar(p,q); ds.append(d)
        L=[j for j in range(5) if j!=i]
        R=[j if j>=3 else 3-i-j for j in L]
        assert all((L[a] in core[R[b]])==(a!=b) for a in range(4) for b in range(4))
        for a in range(4):
            dl[L[a]]+=sum(a in row for row in Q)
            dr[R[a]]+=len(P[a])
            assert 3+sum(a+4 in row for row in P)<=7
            assert 3+len(Q[a])<=7
    assert ds==[(1,-1),(-1,1),(-1,-1)]
    assert dl==dr==[7]*5
    print("PASS: all three integral degree certificates and exact degree-seven center loads")

if __name__=="__main__":
    main()
