"""Finite diagnostic for the arc-gadget equivalence; no proof depends on it."""
from itertools import product

def reachable(n, edges, start=0, undirected=False):
    g=[[] for _ in range(n)]
    for u,v in edges:
        g[u].append(v)
        if undirected: g[v].append(u)
    seen={start}; todo=[start]
    for u in todo:
        for v in g[u]:
            if v not in seen: seen.add(v); todo.append(v)
    return len(seen)==n

def dag(n, edges):
    g=[[] for _ in range(n)]; deg=[0]*n
    for u,v in edges: g[u].append(v); deg[v]+=1
    todo=[v for v in range(n) if deg[v]==0]
    for u in todo:
        for v in g[u]:
            deg[v]-=1
            if deg[v]==0: todo.append(v)
    return len(todo)==n

def original(n, E, r):
    choices=[[i for i,(u,v) in enumerate(E) if v==w] for w in range(n) if w!=r]
    for t in product(*choices):
        I=set(t)
        if reachable(n,[E[i] for i in I],r) and reachable(n,[e for i,e in enumerate(E) if i not in I],r,True):
            return I
    return None

def gadget(n,E,r,root_gate=False):
    fixed=[]; loose=[]; projection={}
    def add(a,b,c,d):
        fixed.extend([(a,b),(a,c),(a,d),(b,c),(b,d),(c,d)])
    N=n
    for i,(u,v) in enumerate(E):
        a,b,x=range(N,N+3);N+=3
        add(u,a,b,x);loose.append((x,v));projection[(x,v)]=i
    if root_gate:
        R,a,b=range(N,N+3);N+=3;add(R,a,b,r);r=R
    return N, fixed, loose, r, projection

def solve_dag(n,E,r):
    # Partition matroid (at most one parent, no parent at r) intersected
    # with cographic matroid (remaining underlying graph connected).
    U=set(range(len(E))); I=set()
    def p(J):
        heads=[E[i][1] for i in J]
        return r not in heads and len(set(heads))==len(heads)
    def c(J):
        return reachable(n,[E[i] for i in U-J],r,True)
    if not c(I): return None
    while len(I)<n-1:
        O=U-I; todo=[j for j in O if p(I|{j})]; prev={j:None for j in todo};end=None
        for j in todo:
            if j in O and c(I|{j}): end=j;break
            if j in O: nxt=(i for i in I if c((I-{i})|{j}))
            else: nxt=(i for i in O if p((I-{j})|{i}))
            for i in nxt:
                if i not in prev: prev[i]=j;todo.append(i)
        if end is None: return None
        while end is not None:
            I.symmetric_difference_update({end});end=prev[end]
        assert p(I) and c(I)
    assert reachable(n,[E[i] for i in I],r)
    return I

def check(n,E,r,gate=False):
    old=original(n,E,r)
    N,F,L,R,P=gadget(n,E,r,gate)
    assert dag(N,F)
    found=False
    for bits in product((False,True),repeat=len(L)):
        A=F+[e if bit else e[::-1] for bit,e in zip(bits,L)]
        if not dag(N,A): continue
        I=solve_dag(N,A,R)
        if I is not None:
            J={P[A[i]] for i in I if A[i] in P}
            assert len(J)==n-1
            assert reachable(n,[E[j] for j in J],r)
            assert reachable(n,[e for j,e in enumerate(E) if j not in J],r,True)
            found=True;break
    assert found==(old is not None),(n,E,r,gate)

def main():
    count=0
    for n in range(1,4):
        edges=[(u,v) for u in range(n) for v in range(n) if u!=v]
        for mask in range(1<<len(edges)):
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            for r in range(n):
                for gate in (False,True): check(n,E,r,gate);count+=1
    print('PASS',count,'rooted and forced-root instances; exact orientation enumeration + matroid intersection')
if __name__=='__main__': main()
