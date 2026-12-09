"""Exact diagnostics for the three-leaf cofinal theorem (Python 3; NetworkX for direct graph tests)."""
from itertools import combinations, permutations

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def add(*ps):
    z=[0]*max(map(len,ps))
    for p in ps:
        for i,v in enumerate(p): z[i]+=v
    return z

def neg(p): return [-x for x in p]
def U(a): return [1]*(a+1)
def shift(p,k): return [0]*k+p

def counts(c,roots,hard,marks):
    z=[1]+[0]*(c-2)
    for m in range(1,c-1):
        for s in range(c):
            gap={(s+i)%c for i in range(m)}
            if gap & hard: continue
            q=[i for i in range(m+2) if (s-1+i)%c in marks]
            if not q or q[-1]-q[0]<=1: z[m]+=1
    return z

def poly(c,groups):
    """groups: root -> lengths of its direct terminal arms."""
    roots=sorted(groups); out=[0]
    for mask in range(1<<len(roots)):
        marks={r for i,r in enumerate(roots) if mask>>i&1}
        hard={r for r in roots if r not in marks or len(groups[r])>1}
        w=[1]
        for r in roots:
            ls=groups[r]; a=[1]
            if r not in marks:
                for l in ls: a=mul(a,U(l-1))
            else:
                a=[0]
                for i,l in enumerate(ls):
                    b=shift([1],l)
                    for j,L in enumerate(ls):
                        if i!=j: b=mul(b,U(L-1))
                    a=add(a,b)
            w=mul(w,a)
        out=add(out,mul(w,counts(c,roots,hard,marks)))
    n=c+sum(map(sum,groups.values()))
    return tuple((out+[0]*n)[:n-1])

def drev(c,a,b,t):
    J=list(range(1,c-1))+[1]; K=U(c-3)
    W=add(mul(U(a),U(b)),[-1])[1:]
    return add(mul(mul(J,U(t)),W),mul(K,W),neg(U(a-1)),neg(U(b-1)))

def srev(c,a,b,d):
    A,B,D=U(a),U(b),U(d)
    if c==3: return add(shift(mul(mul(A,B),D),1),mul(A,B),mul(A,D),mul(B,D),[-3])
    J=list(range(1,c-1))+[1]; K=U(c-3); Q=U(c-4)
    R=add(J,neg(K)); X=shift([1],c-3)
    return add(mul(R,mul(mul(A,B),D)),mul(add(mul(K,B),Q),add(A,D)),mul(X,mul(A,D)),neg(mul([2,1],B)),neg(K),neg(Q))

def dominates(a,b): return all(x>=y for x,y in zip(a,b))

def templates(n,c):
    s=n-c; a=s//3; b=(s-a)//2; d=s-a-b
    yield poly(c,{0:[a,b,d]})
    yield poly(c,{0:[b,d],1:[a]})
    for u,v,w in set(permutations((a,b,d))):
        if u<=w: yield poly(c,{0:[u],1:[v],2:[w]})

def frontier(n):
    candidates=set(q for c in range(3,n-2) for q in templates(n,c))
    return {q for q in candidates if not any(r!=q and dominates(r,q) for r in candidates)}

def direct(g):
    n=len(g); adj=[sum(1<<v for v in g[u]) for u in range(n)]; allv=(1<<n)-1; z=[0]*(n-1)
    for blue in range(1,allv+1):
        seen=blue&-blue; old=0
        while seen!=old:
            old=seen
            for u in range(n):
                if seen>>u&1: seen|=adj[u]&blue
        if seen!=blue: continue
        seen=blue
        while seen!=allv:
            old=seen
            for u in range(n):
                if seen>>u&1:
                    w=adj[u]&~seen
                    if w and w&(w-1)==0: seen|=w
            if old==seen: break
        if seen==allv: z[n-blue.bit_count()]+=1
    return tuple(z)

if __name__=='__main__':
    ct=0
    for n in range(6,16):
        for c in range(3,n-2):
            cand=list(templates(n,c)); s=n-c
            for a in range(1,s-1):
                for b in range(1,s-a):
                    d=s-a-b
                    assert any(dominates(q,poly(c,{0:[a,b,d]})) for q in cand)
                    for i in range(1,c):
                        p=poly(c,{0:[a,b],i:[d]})
                        assert any(dominates(q,p) for q in cand); ct+=1
                        if i==1: assert tuple(drev(c,a,b,d))==p[-2::-1]
                    for i,j in combinations(range(1,c),2):
                        p=poly(c,{0:[a],i:[b],j:[d]})
                        assert any(dominates(q,p) for q in cand); ct+=1
                        if (i,j)==(1,2): assert tuple(srev(c,a,b,d))==p[::-1]
    print('path-placement checks',ct,flush=True)
    import networkx as nx
    from random import Random
    rng=Random(20261202); checked=0
    for g in nx.graph_atlas_g():
        if len(g)>=6 and g.number_of_edges()==len(g) and nx.is_connected(g) and sum(d==1 for _,d in g.degree())==3:
            assert any(dominates(q,direct(g)) for q in frontier(len(g))); checked+=1
    print('atlas graphs',checked,flush=True)
    random_checked=0
    for _ in range(800):
        n=rng.randrange(6,12); g=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        g.add_edge(*rng.choice(list(nx.non_edges(g))))
        if sum(d==1 for _,d in g.degree())!=3: continue
        p=direct(g)
        assert any(dominates(q,p) for q in frontier(n)),(n,list(g.edges()),p)
        random_checked+=1
    print('random direct graphs',random_checked,flush=True)
    print('frontier counts 6..25:',[len(frontier(n)) for n in range(6,26)])
