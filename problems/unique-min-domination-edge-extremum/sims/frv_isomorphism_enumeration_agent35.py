from itertools import product, combinations, combinations_with_replacement
from math import comb

def skeleton(k,h,a=0):
    adj=[1<<i for i in range(3*k)]
    def edge(u,v):
        adj[u]|=1<<v;adj[v]|=1<<u
    for i in range(k):
        for j in (1,2):edge(3*i,3*i+j)
    for i in range(k):
        for j in range(i+1,k):
            if i<h:
                for x in (1,2):edge(3*i+x,3*j+1)
            else:
                edge(3*i,3*j)
                edge(3*i+(2 if a and i==0 and j>a else 1),3*j+1)
    return adj

def allowed(k,h,a,adj):
    priv=sum(6<<(3*i) for i in range(k))
    rows=[]
    for row in product(*(range(3) if i<h else (1,2) for i in range(k))):
        if sum(x!=0 for x in row)<2:continue
        covered=0
        for i,x in enumerate(row):
            mask=adj[3*i+x]&priv
            if covered&mask:break
            covered|=mask
        else:rows.append(row)
    return rows

def predicted(k,h,a):
    if h==k:return [(0,)*(k-2)+(2,2)]
    if h:
        return [(0,)*(h-1)+(x,)+(2,)*(k-h) for x in ((0,1,2) if h==1 else (0,2))]
    if a:return [(x,)+(2,)*(k-1) for x in (1,2)]
    return [(2,)*k]+[tuple(1 if i==j else 2 for i in range(k)) for j in range(k)]

def augment(adj,rows):
    b=adj[:];n0=len(b)
    for j,row in enumerate(rows):
        miss=sum(1<<(3*i+x) for i,x in enumerate(row));m=((1<<n0)-1)^miss
        b.append(m|(((1<<len(rows))-1)<<n0))
        for i in range(n0):
            if m>>i&1:b[i]|=1<<(n0+j)
    return b

def check_full(adj,guards):
    n=len(adj);k=len(guards);full=(1<<n)-1
    assert sum(x.bit_count()-1 for x in adj)//2 == comb(n-k,2)-k*(k-2)
    assert all(x.bit_count()>1 for x in adj)
    hits=[]
    for S in combinations(range(n),k):
        mask=0
        for s in S:mask|=adj[s]
        if mask==full:hits.append(S)
    assert hits==[guards],hits

def reps(k,h,a,rows,r):
    for seq in combinations_with_replacement(rows,r):
        if any(sum(x!=y for x,y in zip(u,v))>1 for u,v in combinations(seq,2)):continue
        if h==k:key=seq
        elif h==1:
            counts=[sum(row[0]==x for row in seq) for x in (0,1,2)]
            key=counts[0],*sorted(counts[1:])
        elif h:key=sum(row[h-1]==2 for row in seq)
        elif a:
            t=sum(row[0]==1 for row in seq);key=min(t,r-t) if 2*a==k-1 else t
        else:key=sum(1 in row for row in seq)
        yield key,seq

def skeleton_types(k):
    return [(0,0)]+[(0,a) for a in range(1,(k-1)//2+1)]+[(h,0) for h in range(1,k-1)]+[(k,0)]

def count(k,r):
    return (k-2+(k-2)//2)*(r+1)+(k%2)*(r//2+1)+(r+2)**2//4+1+r

def k2_patterns(n):
    def make(p,b,guard,aa,bb,ab,miss):
        A=range(2,2+p);B=range(2+p,2+p+b);C=range(2+p+b,n)
        H=[0]*n
        def edge(u,v):H[u]|=1<<v;H[v]|=1<<u
        for a in A:edge(1,a)
        for b0 in B:edge(0,b0)
        if guard:edge(0,1)
        for i,j in aa:edge(A[i],A[j])
        for i,j in bb:edge(B[i],B[j])
        for i,j in ab:edge(A[i],B[j])
        for w,(xs,ys) in zip(C,miss):
            for i in xs:edge(w,A[i])
            for j in ys:edge(w,B[j])
        return [((1<<n)-1)^x for x in H]
    for p in range(2,n-3):
        r=n-4-p
        for j in range(r//2+1):
            yield make(p,2,1,[(0,i) for i in range(1,p)],[(0,1)],[(0,0),(0,1)],[((0,),(0,))]*j+[((0,),(1,))]*(r-j))
    r=n-6
    for j in range(r+1):
        yield make(2,2,0,[(0,1)],[(0,1)],[(0,0),(0,1),(1,1)],[((0,),(0,))]*j+[((0,),(1,))]*(r-j))
    if n==7:yield make(2,2,1,[(0,1)],[(0,1)],[],[((0,1),(0,1))])
    if n>=8:yield make(2,2,0,[(0,1)],[(0,1)],[(0,1),(1,0)],[((0,1),(0,))]+[((0,),(1,))]*(r-1))
    if n==8:yield make(4,2,0,[(0,1),(2,3)],[(0,1)],[(0,0),(1,0),(2,1),(3,1)],[])

def oversized(k,p,r):
    n=3*(k-1)+p+1+r;adj=[1<<i for i in range(n)]
    def edge(u,v):adj[u]|=1<<v;adj[v]|=1<<u
    g=3*(k-1);large=range(g+2,g+p+1);R=range(g+p+1,n)
    for i in range(k-1):
        for x in (1,2):edge(3*i,3*i+x)
        for j in range(i+1,k-1):
            for x in (1,2):edge(3*i+x,3*j+1)
        for a in large:
            for x in (1,2):edge(a,3*i+x)
    for a in range(g+1,g+p+1):edge(g,a)
    for u,v in combinations(large,2):edge(u,v)
    for u,v in combinations(R,2):edge(u,v)
    for w in R:
        for a in large:edge(w,a)
        edge(w,g);edge(w,3*(k-2));edge(w,3*(k-2)+1)
        for i in range(k-2):
            for x in (1,2):edge(w,3*i+x)
    return adj,tuple(range(0,g+1,3))

def main():
    import networkx as nx
    def nx_graph(a):
        G=nx.Graph();G.add_nodes_from(range(len(a)))
        G.add_edges_from((i,j) for i in range(len(a)) for j in range(i+1,len(a)) if a[i]>>j&1);return G
    cases=direct=co=iso=c2=0
    for k in range(3,10):
        for h,a in skeleton_types(k):
            adj=skeleton(k,h,a)
            assert set(allowed(k,h,a,adj))==set(predicted(k,h,a)),(k,h,a)
            cases+=1
        for r in range(5):
            total=r
            graphs=[]
            for h,a in skeleton_types(k):
                adj=skeleton(k,h,a);keys={}
                for key,seq in reps(k,h,a,allowed(k,h,a,adj),r):keys.setdefault(key,seq)
                total+=len(keys)
                if k<=5 and r<=3:
                    for seq in keys.values():
                        b=augment(adj,seq);check_full(b,tuple(range(0,3*k,3)));direct+=1
                        graphs.append(nx_graph(b))
            assert total==count(k,r),(k,r,total,count(k,r))
            if k<=5 and r<=3:
                for p in range(3,r+3):
                    adj,guards=oversized(k,p,r-p+2);check_full(adj,guards);co+=1;graphs.append(nx_graph(adj))
                assert len(graphs)==total
                bydeg={}
                for g in graphs:
                    key=tuple(sorted(dict(g.degree()).values()))
                    assert not any(nx.is_isomorphic(g,h) for h in bydeg.get(key,[])),(k,r)
                    bydeg.setdefault(key,[]).append(g);iso+=1
    for n in range(6,13):
        pats=list(k2_patterns(n));assert len(pats)==(n-4)**2//4+n-5+(n>=7)+(n==8)
        gs=[]
        for a in pats:
            check_full(a,(0,1));c2+=1
            g=nx_graph(a);assert not any(nx.is_isomorphic(g,h) for h in gs);gs.append(g)
    print("PASS",cases,"skeleton types, 35 formula comparisons,",direct,"direct all-two domination checks")
    print("PASS",c2,"k=2 direct/isomorphism checks,",co,"oversized direct checks,",iso,"k>=3 distinct representatives")
    for k in range(3,7):print(k,[count(k,r) for r in range(5)])

if __name__=="__main__":main()
