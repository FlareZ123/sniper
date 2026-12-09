"""Exact finite certificate for all edge-free trees of diameter 5 or 6.
Requires networkx, numpy, sympy. All sign decisions are exact integers."""
import itertools
from collections import Counter
import networkx as nx
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix

def add_arms(g,root,a,b):
    for _ in range(a):
        u=len(g); g.add_edge(root,u); g.add_edge(u,u+1)
    if b: g.add_edge(root,len(g))
def build5(p,q):
    g=nx.Graph([(0,1)]);add_arms(g,0,*p);add_arms(g,1,*q);return g
def build6(groups,a,b):
    g=nx.Graph();g.add_node(0);add_arms(g,0,a,b)
    for p in groups:
        w=len(g);g.add_edge(0,w);add_arms(g,w,*p)
    return g
def all_shapes():
    types=[(a,b) for a in range(1,8) for b in range(2)]
    for p,q in itertools.combinations_with_replacement(types,2):
        if 1+2*(p[0]+q[0])+p[1]+q[1]<=16:
            yield 5,build5(p,q),("D5",p,q)
    def rec(start,left,groups):
        if len(groups)>=2:
            for a in range(left//2+1):
                for b in range(2):
                    if 2*a+b<=left:
                        yield 6,build6(groups,a,b),("D6",tuple(groups),a,b)
        for i in range(start,len(types)):
            p=types[i];cost=1+2*p[0]+p[1]
            if cost<=left:
                yield from rec(i,left-cost,groups+[p])
    yield from rec(0,16,[])
def tree_data(g):
    n=len(g);m=n-1
    d=np.array([g.degree(i) for i in range(n)],dtype=object)
    D=np.array([[dist[j] for j in range(n)] for i,dist in sorted(nx.all_pairs_shortest_path_length(g))],dtype=object)
    S=int(d@D@d)//2
    pairs=np.argwhere(np.triu(D>1,k=1))
    x,y=pairs.T;r=D[x,y];W=D[:,y]-D[:,x]
    base=d@W
    v=2*(m+1)*(d@(W*W)+2*r*r)-base*base
    mom=d@D
    signs=4*m*(1+r)*(mom[x]+mom[y]+r)-4*(1+r)*S-m*v
    return d,D,S,signs
def independent_sets(D):
    n=len(D)
    nbr=[sum(1<<j for j in range(n) if D[i,j]==1) for i in range(n)]
    def rec(mask,used):
        if not mask:
            if len(used)>=3:yield tuple(used)
            return
        bit=mask&-mask;i=bit.bit_length()-1
        yield from rec(mask^bit,used)
        yield from rec((mask^bit)&~nbr[i],used+[i])
    yield from rec((1<<n)-1,[])
def exact_clique_sign(D,d,S,X):
    n=len(d);m=n-1;k=len(X);e=k*(k-1)//2
    M=(D[0,1:,None]+D[0,None,1:]-D[1:,1:])//2
    ids=[i-1 for i in X if i!=0];V=M[:,ids]
    mat=sp.eye(len(ids))+k*sp.Matrix(M[np.ix_(ids,ids)].tolist())
    num,den=DomainMatrix.from_Matrix(mat).inv_den()
    den=int(den);C=np.array(num.to_Matrix().tolist(),dtype=object)
    C=np.vectorize(int,otypes=[object])(C)
    if den<0:den=-den;C=-C
    M1=den*M-k*(V@C@V.T)
    z=np.zeros(n-1,dtype=object);z[ids]=1
    u=M1@z;d1=den-z@u
    assert den>0 and d1>0
    M2=d1*M1+np.outer(u,u)
    dp=d[1:].copy();dp[ids]+=k-1
    un=dp@np.diag(M2);an=dp@M2@dp
    return m*(2*(m+e)*un-an)-(m+e)*den*d1*S
def local_moments(g,root=0):
    order=[root]+[x for x in g if x!=root]
    L=sp.Matrix(nx.laplacian_matrix(g,nodelist=order).toarray().tolist())[1:,1:]
    M=L.inv();d=sp.Matrix([g.degree(x) for x in order[1:]])
    mu=sum(d[i]*M[i,i] for i in range(len(d)))
    return mu,mu-(d.T*M*d)[0]/(2*g.number_of_edges())
def local_checks():
    p=nx.path_graph(3);assert local_moments(p)==(4,sp.Rational(3,2))
    p.add_edge(0,2);assert local_moments(p)==(sp.Rational(8,3),sp.Rational(4,3))
    s=nx.Graph([(0,1),(1,2),(0,3),(3,4)])
    assert local_moments(s)==(8,sp.Rational(11,2))
    g=s.copy();g.add_edge(2,4);assert local_moments(g)==(8,4)
    g=s.copy();g.add_edges_from([(1,4),(2,4)])
    assert local_moments(g)==(sp.Rational(96,11),sp.Rational(245,66))
    for j,want in [(2,sp.Rational(26,3)),(3,sp.Integer(9))]:
        g=nx.Graph([(0,1),(0,2),(2,3)]);mu,K=local_moments(g);A=2*g.number_of_edges()*(mu-K)
        g.add_edge(1,j);mu1,K1=local_moments(g)
        assert mu==mu1 and 2*g.number_of_edges()*(mu1-K1)-A==want
def main():
    local_checks()
    shapes=Counter();survivors=0;cliques=0
    for diam,g,tag in all_shapes():
        shapes[diam]+=1;d,D,S,sign=tree_data(g)
        assert D.max()==diam
        if max(sign)>0:continue
        survivors+=1
        signs=[exact_clique_sign(D,d,S,X) for X in independent_sets(D)]
        assert all(x<0 for x in signs)
        cliques+=len(signs)
        print(tag,len(signs),"PASS")
    assert shapes=={5:42,6:285} and survivors==12 and cliques==2081
    print("PASS",dict(shapes),survivors,cliques)
if __name__=="__main__":
    main()
