"""Independent exact regression for prescribed-connectivity diameter-order witnesses.
The all-parameter proof is analytic; this script checks literal graph semantics.
Requires Python 3 and NetworkX. No random choices.
"""
import networkx as nx


def expected(k,d):
    m=k+k%2
    if d==1: return m+1
    if d==2: return m+3
    if k==2: return 2*d+(d-1)//3
    if k%2==0: return k*(d-1)+2
    return k*(d-1)+(4 if d==3 else 5 if d==4 else 6)


def full(a,b): return {(i,j) for i in range(a) for j in range(b)}
def ferrers(lengths, perm=None):
    return {(i,j if perm is None else perm[j]) for i,l in enumerate(lengths) for j in range(l)}
def transpose(E): return {(j,i) for i,j in E}


def even_width_chain(m,d):
    assert m>=4 and m%2==0 and d>=3
    widths=[1]+[m]*(d-1)+[1]
    if d==3: internal=[full(m,m)]
    else:
        A=ferrers([m-2]+[m]*(m-1))
        p=list(range(m));p[m-3],p[m-1]=p[m-1],p[m-3]
        C=ferrers([m-3]+[m-1]*(m-3)+[m]*2,p)
        B=ferrers([m-1]*(m-2)+[m]*2)
        internal=[A]+[C]*(d-4)+[B]
    return widths,[full(1,m)]+internal+[full(m,1)]


def odd_width_chain(k,d):
    m=k+1
    if d<=4: return even_width_chain(m,d)
    j=d-5
    widths=[1,m,m]+[k]*j+[m,m,1]
    A=full(m,m)-{(0,0),(0,1)}
    if j==0:
        p=list(range(m));p[1],p[m-1]=p[m-1],p[1]
        C=ferrers([m,m,1]+[m-1]*(m-3),p)
        middle=[C]
    else:
        E=ferrers([k-1,0]+[k]*(k-1))
        D=full(k,k)-{(k-1,k-1)}
        middle=[E]+[D]*(j-1)+[transpose(E)]
    return widths,[full(1,m),A]+middle+[transpose(A),full(m,1)]


def two_width_chain(d):
    h=d-1;a,r=divmod(h,3)
    interior=[2]*h
    for i in range(a): interior[(2 if r==2 else 1)+3*i]=3
    widths=[1]+interior+[1]
    odd={}
    i=1
    while i<=h:
        if widths[i]==3:i+=1;continue
        j=i
        while j<h and widths[j+1]==2:j+=1
        assert j-i<=1
        if i!=j:
            odd[i,i-1]=odd[j,j+1]=True
        else:
            left=(i==1 or i!=h)
            if i==h:left=False
            odd[i,i-1]=left;odd[i,i+1]=not left
        i=j+1
    joins=[]
    for i,(a,b) in enumerate(zip(widths,widths[1:])):
        if a==1 or b==1 or a==b==2: J=full(a,b)
        elif a==2 and b==3: J=full(2,3 if odd[i,i+1] else 2)
        elif a==3 and b==2: J=transpose(full(2,3 if odd[i+1,i] else 2))
        else: raise AssertionError((a,b))
        joins.append(J)
    return widths,joins


def witness(k,d):
    m=k+k%2
    if d==1:return nx.complete_graph(m+1),None
    if d==2:
        G=nx.complete_graph(m);G.add_nodes_from(range(m,m+3))
        G.add_edges_from((i,j) for i in range(m) for j in range(m,m+3))
        return G,None
    if k==2: widths,joins=two_width_chain(d)
    elif k%2: widths,joins=odd_width_chain(k,d)
    else: widths,joins=even_width_chain(k,d)
    assert len(widths)==d+1 and len(joins)==d
    G=nx.Graph()
    layers=[[(i,j) for j in range(w)] for i,w in enumerate(widths)]
    for L in layers:
        G.add_nodes_from(L)
        G.add_edges_from((v,w) for a,v in enumerate(L) for w in L[a+1:])
    for i,J in enumerate(joins):
        assert all(0<=a<widths[i] and 0<=b<widths[i+1] for a,b in J)
        G.add_edges_from((layers[i][a],layers[i+1][b]) for a,b in J)
        if i==0: assert J==full(1,widths[1])
        elif i==d-1: assert J==full(widths[-2],1)
        else:
            X=nx.Graph();X.add_nodes_from(layers[i],bipartite=0);X.add_nodes_from(layers[i+1],bipartite=1)
            X.add_edges_from((layers[i][a],layers[i+1][b]) for a,b in J)
            M=nx.algorithms.bipartite.maximum_matching(X,top_nodes=layers[i])
            assert len(M)//2>=k,(k,d,i)
            rows=[{b for a,b in J if a==q} for q in range(widths[i])]
            assert all(x<=y or y<=x for x in rows for y in rows),(k,d,i)
    return G,layers


def check():
    total=exact_conn=0
    for k in range(2,13):
        for d in range(1,19):
            G,L=witness(k,d)
            assert len(G)==expected(k,d),(k,d,len(G),expected(k,d))
            assert nx.is_connected(G) and nx.is_chordal(G),(k,d)
            assert all(z%2==0 for _,z in G.degree()),(k,d,dict(G.degree()))
            assert nx.diameter(G)==d,(k,d,nx.diameter(G))
            if k<=7 and d<=8:
                assert nx.node_connectivity(G)>=k,(k,d)
                exact_conn+=1
            total+=1
    print(f'PASS: {total} literal witnesses; {exact_conn} independent exact connectivity computations; all larger chain joins checked by exact bipartite matching.')

if __name__=='__main__':check()
