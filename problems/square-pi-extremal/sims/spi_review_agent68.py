from itertools import combinations
from collections import deque, Counter
from math import comb

def distances(n, edges):
    g=[[] for _ in range(n)]
    for i,j in edges:
        g[i].append(j); g[j].append(i)
    d=[]
    for i in range(n):
        x=[-1]*n; x[i]=0; q=deque([i])
        while q:
            u=q.popleft()
            for v in g[u]:
                if x[v]<0: x[v]=x[u]+1; q.append(v)
        d.append(x)
    return g,d

def deficit(n, edges, root):
    # Coefficients in N for m*((N-1)^2+1)-SPI, N>=n.
    _,d=distances(n,edges)
    A=B=C=0
    for u,v in edges:
        x=sum(d[u][i]<d[v][i] for i in range(n))
        y=sum(d[v][i]<d[u][i] for i in range(n))
        if d[root][u]>d[root][v]: x,y=y,x
        if d[root][u]==d[root][v]:
            A+=1; B-=2; C+=2-x*x-y*y
        else:
            B+=2*(n-x-1); C+=2-(n-x)**2-y*y
    return A,B,C

def spi(n,edges):
    _,d=distances(n,edges)
    return sum(sum(d[u][i]<d[v][i] for i in range(n))**2+sum(d[u][i]>d[v][i] for i in range(n))**2 for u,v in edges)

def poly_cert():
    cnt=Counter(); equal=Counter(); types=set()
    for n in range(4,7):
        for es in combinations(combinations(range(n),2),n+1):
            g,d=distances(n,es)
            if min(map(len,g))<2 or -1 in d[0]: continue
            cnt[n]+=1
            isK23=(n==5 and sorted(map(len,g))==[2,2,2,3,3] and all(len(g[u])!=len(g[v]) for u,v in es))
            for root in range(n):
                A,B,C=deficit(n,es,root); B-=16; C+=56; k=max(5,n)
                aa,bb,cc=A,2*A*k+B,A*k*k+B*k+C
                assert min(aa,bb,cc)>=0,(n,es,root,aa,bb,cc)
                assert (cc==0)==isK23
                assert (aa==bb==cc==0)==(isK23 and len(g[root])==2)
                types.add((n,A,B,C)); equal[(n,cc==0,aa==bb==cc==0)]+=1
    assert cnt=={4:6,5:85,6:990}
    print('bicyclic cores:',dict(cnt),'rooted polynomials',sum(n*c for n,c in cnt.items()),'distinct polynomials',len(types),'equalities',dict(equal))

def numerical_cert():
    tests=0;eq=0
    for n in range(2,201):
        t=(n//2)*((n+1)//2)
        for a in range(1,n):
            for b in range(max(a,n-a),n):
                # n*a*b*(x*x+y*y) <= t*(n*n-2*t)*(a+b)
                l=n*a*b*((n-a)**2+(n-b)**2); r=t*(n*n-2*t)*(a+b)
                assert l<=r and ((l==r)==(a==n//2 and b==(n+1)//2))
                tests+=1; eq+=l==r
    print('fixed-order numerical comparisons:',tests,'equalities',eq)

def cactus_cert():
    # Independent finite graph check over the Atlas. The proof covers all n.
    import networkx as nx
    counts=Counter()
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if not n or not nx.is_connected(G):continue
        es=list(G.edges());val=spi(n,es)
        a,b=n//2,(n+1)//2
        assert n*(n-1)<=val<=a*b*(a*a+b*b)
        assert (val==n*(n-1))==(len(es)==n*(n-1)//2)
        assert (val==a*b*(a*a+b*b))==(n==1 or (nx.is_bipartite(G) and len(es)==a*b))
        counts['connected']+=1
        blocks=list(nx.biconnected_components(G))
        sizes=[len(c) for c in blocks]
        if any(len(c)>2 and G.subgraph(c).number_of_edges()!=len(c) for c in blocks):continue
        t=len(es)-n+1
        M=(n-1)**2+1
        s=min(t,n-2*t-1)
        upper=(n-1+t)*M-(t-s)*(n*n+2*n-6)-s*(8*n-24)
        assert val<=upper
        ccycles=[len(c) for c in blocks if len(c)>2]
        cuts=set(nx.articulation_points(G))
        star=(len(cuts)<=1)
        assert (val==upper)==(star and sorted(ccycles)==[3]*(t-s)+[4]*s)
        if t:
            p=2*((n-1)//2)-2*(t-1)
            lower=(2*n**3-3*n*n+n)//3-2*(t-1)*(n-1)-p*(p*p-3*p+6*n-4)//6
            chain=all(sum(x in cuts for x in c)<=2 for c in blocks) and all(sum(v in c for c in blocks)<=2 for v in cuts)
            antipodal=all(len(c)<=2 or len(c&cuts)<2 or nx.shortest_path_length(G.subgraph(c),*sorted(c&cuts))==len(c)//2 for c in blocks)
            expected=chain and antipodal and sorted(ccycles)==[3]*(t-1)+[p+1] and sizes.count(2)==(n-1)%2
        else:
            lower=(2*n**3-3*n*n+n)//3
            expected=max(dict(G.degree()).values(),default=0)<=2
        assert val>=lower and (val==lower)==expected,(n,es,val,lower,expected)
        counts['cactus']+=1
    print('atlas comparisons:',dict(counts))
if __name__=='__main__':
    numerical_cert();poly_cert();cactus_cert()
