"""Construct an optimal independent dominating set after adding a complement matching.
DP stores actual sets for clarity (the manuscript's backpointer version is O(n^2)).
Compare against brute-force independent partial sets on nonstar trees through n=10;
construct and check witnesses through n=14.
"""
from itertools import combinations
import networkx as nx

def forest_match(T, R):
    R = list(R)
    assert len(R)%2==0
    P = [tuple(R[i:i+2]) for i in range(0,len(R),2)]
    while True:
        bad = next((i for i,(x,y) in enumerate(P) if T.has_edge(x,y)),None)
        if bad is None: return P
        x,y=P[bad]; groups=[[],[]]; repaired=False
        for i,(a,b) in enumerate(P):
            if i==bad: continue
            for u,v in ((a,b),(b,a)):
                if not T.has_edge(x,u) and not T.has_edge(y,v):
                    P[bad],P[i]=(x,u),(y,v); repaired=True; break
            if repaired: break
            if T.has_edge(x,a) and T.has_edge(x,b): groups[0].append(i)
            elif T.has_edge(y,a) and T.has_edge(y,b): groups[1].append(i)
            else: raise AssertionError('impossible forest obstruction')
        if repaired: continue
        assert groups[0] and groups[1], 'spanning star'
        i,j=groups[0][0],groups[1][0]; a,b=P[i]; c,d=P[j]
        P[bad],P[i],P[j]=(x,c),(y,a),(b,d)

def uncovered(T,D):
    return set(T)-D-set().union(*(set(T[v]) for v in D))

def partial(T):
    """Returns a smallest independent set leaving at most its size uncovered."""
    def visit(v,parent):
        children=[visit(w,v) for w in T[v] if w!=parent]
        out={}
        for p in (0,1):
            for x in (0,1):
                if p and x: continue
                a={(x,0):(0,{v} if x else set())}
                for child in children:
                    b={}
                    for (k,y),(j,D) in a.items():
                        for (pp,z,l),(h,E) in child.items():
                            if pp!=x or x*z: continue
                            key=(k+l,y|z); cost=j+h
                            if key not in b or cost<b[key][0]: b[key]=(cost,D|E)
                    a=b
                for (k,y),(j,D) in a.items():
                    key=p,x,k; cost=j+(not (p or x or y))
                    if key not in out or cost<out[key][0]:out[key]=(cost,D)
        return out
    states=visit(next(iter(T)),None)
    return min((D for (p,x,k),(j,D) in states.items() if not p and j<=k), key=len)

def spanning_star(T,R):
    return next((v for v in R if sum(w in R for w in T[v])==len(R)-1),None)

def augment(T,D):
    V=set(T); n=len(V); D=set(D); K=len(D)
    def pair_equal(D,U):
        return list(zip(D,U))+forest_match(T,V-D-U)
    if n<=6:
        def gen(R):
            if not R:yield [];return
            v=min(R)
            for w in R-{v}:
                if not T.has_edge(v,w):
                    for P in gen(R-{v,w}):yield [(v,w)]+P
        for P in gen(V):
            H=T.copy();H.add_edges_from(P)
            for k in range(1,K+1):
                for E in combinations(V,k):
                    E=set(E)
                    if not any(H.has_edge(a,b) for a,b in combinations(E,2)) and not uncovered(H,E): return E,P
        raise AssertionError('small exception')
    assert n-2*K>=4
    z=max(V,key=T.degree)
    if T.degree(z)>=n-K-1:
        D={z}; U=uncovered(T,D); w=min(U)
        if len(U)==1:return D,[(z,w)]+forest_match(T,V-{z,w})
        while len(U)>=len(D):
            D.add(min(U-{w})); U=uncovered(T,D)
    else:
        U=uncovered(T,D)
        if len(U)==len(D):
            Q=V-D-U; z=spanning_star(T,Q)
            if z is None:return D,pair_equal(D,U)
            X=D.intersection(T[z]); r=len(X); D=(D-X)|{z}; U=uncovered(T,D)
            if r==1 and len(U)==len(D):return D,pair_equal(D,U)
            while len(U)>=len(D):D.add(min(U));U=uncovered(T,D)
    Q=V-D-U; todo=list(D)
    if U:
        bad=next((d for d in D if all(T.has_edge(d,q) for q in Q)),None)
        if bad is not None:todo.remove(bad);todo.insert(0,bad)
    P1=list(zip(todo[:len(U)],U)); free=set(Q); P2=[]
    for d in todo[len(U):]:
        x=next((v for v in free if not T.has_edge(d,v)),None)
        if x is not None:P2.append((d,x));free.remove(x);continue
        i=next(i for i,(_,v) in enumerate(P2) if not T.has_edge(d,v))
        e,x=P2[i]; y=next(v for v in free if not T.has_edge(e,v))
        P2[i]=(e,y);P2.append((d,x));free.remove(y)
    z=spanning_star(T,free)
    if z is not None:
        idx=next((i for i,(d,x) in enumerate(P2) if not T.has_edge(d,z)),None)
        if idx is not None:
            d,x=P2[idx];P2[idx]=(d,z)
        else:
            idx=next(i for i,(d,u) in enumerate(P1) if not T.has_edge(d,z)); d,u=P1[idx]
            e,x=P2[0];P1[idx]=(e,u);P2[0]=(d,z)
        free.remove(z);free.add(x)
    return D,P1+P2+forest_match(T,free)

def check():
    counts={}
    for n in (4,6,8,10,12,14):
        worst=0; count=0
        for T in nx.nonisomorphic_trees(n):
            if max(dict(T.degree()).values())==n-1:continue
            D=partial(T); k=len(D)
            if n<=10:
                exact=next(s for s in range(1,n+1) if any(not any(T.has_edge(a,b) for a,b in combinations(E,2)) and len(uncovered(T,set(E)))<=s for E in combinations(T,s)))
                assert k==exact
            E,P=augment(T,D);H=T.copy();H.add_edges_from(P)
            assert len(E)==k and not uncovered(H,E) and not any(H.has_edge(a,b) for a,b in combinations(E,2))
            assert len(P)==n//2 and set(x for e in P for x in e)==set(T) and not any(T.has_edge(*e) for e in P)
            worst=max(worst,k);count+=1
        assert worst==(2*n+4)//7
        counts[n]=(count,worst); print(n,count,worst,flush=True)
    print('PASS',sum(x[0] for x in counts.values()),'trees')

if __name__=='__main__':check()
