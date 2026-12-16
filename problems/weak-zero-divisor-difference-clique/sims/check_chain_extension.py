"""Exact finite diagnostics for chain-ring difference graph formulas.
Requires networkx 3.6.1; the mathematical proofs do not depend on these tests.
"""
from itertools import product, combinations
from math import prod
import networkx as nx

def data(k, q):
    n = len(k)
    V = set(product(*(range(a+1) for a in k))) - {(0,)*n, k}
    F = [i for i in range(n) if k[i] == 1]
    axis = {i: tuple(int(i==j) for j in range(n)) for i in F}
    coat = {i: tuple(0 if i==j else k[j] for j in range(n)) for i in F}
    def w(x):
        return prod(1 if a == 0 else (p-1)*p**(a-1) for a,p in zip(x,q))
    def inside(x):
        return x not in coat.values() and any(2*a>b for a,b in zip(x,k))
    def edge(x,y):
        return any(a+b>c for a,b,c in zip(x,y,k)) and (x!=y or inside(x))
    def f(x): return w(x) if inside(x) else 1
    def bar(x): return tuple(a-b for a,b in zip(k,x))
    return V,F,axis,coat,w,inside,edge,f,bar

def formula(k,q):
    n=len(k)
    V,F,axis,coat,w,inside,edge,f,bar=data(k,q)
    if n==1 and k[0]<=2 or n==2 and k==(1,1):
        return (0,0,0,0,None,True)
    if n==1:
        alpha=q[0]**(k[0]//2)-q[0]+k[0]%2
        gamma=1
        diam=1 if k[0]==3 else 2
    else:
        alpha=max([prod(p**(a//2) for a,p in zip(k,q))-1+sum(a%2 for a in k)] + [w(coat[i])+1 for i in F])
        gamma=2
        diam=3 if n==2 else 2
    Mset=V-set(axis.values())-set(coat.values())
    assert all(bar(x) in Mset for x in Mset)
    done=set(); picked=set(); col=[]
    for x in sorted(Mset):
        if x in done: continue
        y=bar(x);done.update((x,y))
        if x==y:
            picked.add(x)
            col.append([(x,0)])
        else:
            picked.add(max((x,y),key=lambda z:(f(z),sum(z),z)))
            col += [[(z,j) for z in (x,y) if j<f(z)] for j in range(max(f(x),f(y)))]
    picked.update(coat.values())
    col += [[(x,0)] for x in coat.values()]
    assert all(edge(x,y) for x,y in combinations(picked,2))
    M=sum(f(x) for x in picked)
    assert M==len(col)
    S=[sum(f(x) for x in V if x[i]==1) for i in F]
    omega=max([M]+S)
    col += [[] for _ in range(omega-M)]
    for i,Si in zip(F,S):
        avail=[c for c in col if not any(x[i]==1 for x,j in c)]
        assert len(avail)==omega-(Si-w(axis[i]))
        for j,c in enumerate(avail[:w(axis[i])]): c.append((axis[i],j))
    assert len({z for c in col for z in c})==sum(f(x) for x in V)
    assert sum(map(len,col))==sum(f(x) for x in V)
    assert all(not edge(x,y) for c in col for (x,i),(y,j) in combinations(c,2))
    return omega,omega,alpha,gamma,diam,2*sum(a>=2 for a in k)+len(F)<=4

def quotient_check(k,q):
    V,F,axis,coat,w,inside,edge,f,bar=data(k,q)
    G=nx.Graph();G.add_nodes_from(V);G.add_edges_from((x,y) for x,y in combinations(V,2) if edge(x,y))
    G.remove_nodes_from([x for x in nx.isolates(G) if f(x)==1])
    omega=max((sum(f(x) for x in C) for C in nx.find_cliques(G)),default=0)
    alpha=max((sum(1 if inside(x) else w(x) for x in C) for C in nx.find_cliques(nx.complement(G))),default=0)
    v=formula(k,q)
    assert (omega,alpha)==(v[0],v[2]), (k,q,omega,alpha,v)
    return v

def literal(k,p):
    mods=tuple(q**a for q,a in zip(p,k))
    allv=list(product(*(range(m) for m in mods)))
    unit=lambda x: all(a%q for a,q in zip(x,p))
    V=[x for x in allv if any(x) and not unit(x)]
    def zprod(x,y): return all(a*b % m == 0 for a,b,m in zip(x,y,mods))
    ann={x:[y for y in V if zprod(x,y)] for x in V}
    G=nx.Graph();G.add_nodes_from(V)
    for x,y in combinations(V,2):
        if not zprod(x,y) and any(zprod(a,b) for a in ann[x] for b in ann[y]): G.add_edge(x,y)
    G.remove_nodes_from(list(nx.isolates(G)))
    w,c,a,g,d,perf=formula(k,p)
    assert max(map(len,nx.find_cliques(G)),default=0)==w
    assert max(map(len,nx.find_cliques(nx.complement(G))),default=0)==a
    if G.number_of_nodes():
        n=len(k);V0,F,axis,coat,w0,inside,edge,f,bar=data(k,p)
        N=len(V)
        def depth(x):
            v=[]
            for a,q,l in zip(x,p,k):
                j=0
                while j<l and a%q==0:
                    j+=1;a//=q
                v.append(l-j)
            return tuple(v)
        def deg(x):
            a=depth(x);B=prod(q**(l-d) for q,l,d in zip(p,k,a))
            return N+1-B-(w0(a) if a in coat.values() else int(any(2*d>l for d,l in zip(a,k))))
        assert all(G.degree(x)==deg(x) for x in G)
        if n>=2:
            Q=prod(q**l for q,l in zip(p,k));q0=min(p)
            delta=N+1-max([Q//q0+int(any(k[i]==1 and p[i]==q0 for i in range(n)))]+[p[i]+w0(coat[i]) for i in F])
        else: delta=N+1-p[0]**(k[0]-2)-int(k[0]==3)
        assert min(dict(G.degree()).values())==delta
        assert nx.diameter(G)==d
        special1=n==1 and k[0]==3 and p[0]==2
        special2=n==2 and sorted(k)==[1,2] and p==(2,2)
        assert nx.girth(G)==(float('inf') if special1 else 4 if special2 else 3)
        gg=1 if any(d0==G.number_of_nodes()-1 for _,d0 in G.degree()) else 2
        assert gg==g
    else: assert g==0
    return G.number_of_nodes()

def test_c5(k):
    n=len(k);r=[i for i,a in enumerate(k) if a>=2];f=[i for i,a in enumerate(k) if a==1]
    if 2*len(r)+len(f)<5:return
    X=[[0]*n for _ in range(5)]
    left={tuple(sorted((v,(v+1)%5))) for v in range(5)}
    for i,v in zip(r[:2],[0,2]):
        X[v][i]=k[i]
        for w in [(v-1)%5,(v+1)%5]:X[w][i]=1;left.remove(tuple(sorted((v,w))))
    rem=r[min(2,len(r)):]+f
    assert len(rem)>=len(left)
    for i,(u,v) in zip(rem,sorted(left)):
        X[u][i]=k[i];X[v][i]=k[i]
    V,F,axis,coat,w,inside,edge,f,bar=data(k,(2,)*n)
    assert len(set(map(tuple,X)))==5 and all(tuple(x) in V for x in X)
    for u,v in combinations(range(5),2):assert edge(tuple(X[u]),tuple(X[v]))==(v-u in (1,4))

def main():
    cases=0; lit=0; c5=0
    for n in range(1,5):
        for k in product(range(1,5),repeat=n):
            if prod(a+1 for a in k)>95: continue
            for q in [(2,)*n,tuple(2+i%3 for i in range(n)),(3,)*n]:
                quotient_check(k,q);cases+=1
            test_c5(k);c5+=2*sum(a>=2 for a in k)+sum(a==1 for a in k)>=5
    for k in [(1,),(2,),(3,),(4,),(5,),(1,1),(1,2),(2,1),(2,2),(1,3),(3,1),(1,1,1),(1,1,2),(1,2,1),(2,1,1),(2,2,1),(2,2,2)]:
        for p in [(2,)*len(k), (3,)+(2,)*(len(k)-1)]:
            if prod(q**a for q,a in zip(p,k))>70:continue
            literal(k,p);lit+=1
    print(f'PASS {cases} independent weighted clique/independence quotient instances; {lit} literal ring cases; {c5} explicit C5 constructions')
if __name__=='__main__':main()
