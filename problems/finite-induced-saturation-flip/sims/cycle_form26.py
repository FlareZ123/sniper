import networkx as nx
from itertools import combinations

def rank_quad(G,b,affine=False):
    n=len(G); rows=[sum(1<<j for j in G[i]) for i in range(n)]
    def pol(x,y):
        p=0
        while x:
            i=(x&-x).bit_length()-1;x&=x-1
            p^=(rows[i]&y).bit_count()&1
        return p
    def q(x):
        p=b*(x.bit_count()&1)
        while x:
            i=(x&-x).bit_length()-1;x&=x-1
            p^=(rows[i]&x).bit_count()&1
        return p
    basis=[(1<<i)^1 for i in range(1,n)] if affine else [1<<i for i in range(n)]
    r=sg=0
    while True:
        pair=next(((i,j) for i in range(len(basis)) for j in range(i+1,len(basis)) if pol(basis[i],basis[j])),None)
        if pair is None:break
        i,j=pair;u,v=basis[i],basis[j];r+=2;sg^=q(u)&q(v)
        basis=[x^(v if pol(x,u) else 0)^(u if pol(x,v) else 0) for k,x in enumerate(basis) if k not in pair]
    eps=any(q(x) for x in basis)
    c=max((rows.count(x) for x in rows),default=1);z=rows.count(0)
    L=(max(c,z+1) if b==0 and not affine else c)-1
    return r+2*(L.bit_length()+eps),eps,sg,r,basis,q

def fits(res,d,s):
    D,eps,sg,*_=res
    return D<d or (D==d and (eps or s==sg))

def toggle(g,i,j):
    h=g.copy()
    if h.has_edge(i,j):h.remove_edge(i,j)
    else:h.add_edge(i,j)
    return h

def inv_rows(g):
    n=len(g); a=[(1<<i)|sum(1<<j for j in g[i])|(1<<(i+n)) for i in range(n)]
    for i in range(n):
        j=next((j for j in range(i,n) if a[j]>>i&1),None)
        if j is None:return None
        a[i],a[j]=a[j],a[i]
        for j in range(n):
            if i!=j and a[j]>>i&1:a[j]^=a[i]
    return [x>>n for x in a]

def singular_exterior(g):
    # Compute ker(I+A) via row elimination; evaluate complement q0.
    n=len(g); a=[(1<<i)|sum(1<<j for j in g[i]) for i in range(n)]
    piv=[];k=0
    for i in range(n):
        j=next((j for j in range(k,n) if a[j]>>i&1),None)
        if j is None:continue
        a[k],a[j]=a[j],a[k]
        for j in range(n):
            if j!=k and a[j]>>i&1:a[j]^=a[k]
        piv.append(i);k+=1
    basis=[]
    for j in set(range(n))-set(piv):
        x=1<<j
        for i,col in enumerate(piv):
            if a[i]>>j&1:x|=1<<col
        basis.append(x)
    for x in basis:
        vs=[i for i in range(n) if x>>i&1]
        if sum(not g.has_edge(i,j) for i,j in combinations(vs,2))&1:return False
    return True

def cpow(n,k):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,(i+j)%n) for i in range(n) for j in range(1,k+1));return G

def check_pair(C,e,f):
    h0=nx.complement(C)
    if min(dict(h0.degree()).values())==0:return False
    def cap(G):
        rs=[frozenset(G[i]) for i in G]
        return max(rs.count(r) for r in rs)
    c=cap(h0)
    for i,j in [e,f]:
        h1=toggle(h0,i,j)
        if min(dict(h1.degree()).values())==0 or cap(h1)>c:return False
    return True

def certificate(C,F,e,f):
    h=nx.complement(nx.disjoint_union(C,F));h1=toggle(h,*e);h2=toggle(h,*f)
    for b in [0,1]:
        orig,plus,minus=[rank_quad(g,b) for g in [h,h1,h2]]
        for d in [orig[0]-2,orig[0]]:
            for s in [0,1]:
                if d>=2 and not fits(orig,d,s) and fits(plus,d,s) and fits(minus,d,s):return True
    return False

def rankdrop_certificate(C,F,e,f):
    h=nx.complement(nx.disjoint_union(C,F));h1=toggle(h,*e);h2=toggle(h,*f)
    # S(d) thresholds (rank plus capacity only).
    vals=[]
    for g in [h,h1,h2]:
        _,_,_,r,*_=rank_quad(g,0)
        rows=[frozenset(g[i]) for i in g]
        c=max(rows.count(x) for x in rows)
        z=rows.count(frozenset())
        vals.append(r+2*(max(c,z+1)-1).bit_length())
    if max(vals[1:])<=vals[0]-2 and vals[0]-2>=2:return True
    orig,plus,minus=[rank_quad(g,0,affine=True) for g in [h,h1,h2]]
    for d in [orig[0]-2,orig[0]]:
        for s in [0,1]:
            if d>=2 and not fits(orig,d,s) and fits(plus,d,s) and fits(minus,d,s):return True
    return False

if __name__=='__main__':
    import math, random
    atlas=[nx.convert_node_labels_to_integers(g) for g in nx.graph_atlas_g()]
    Fs=[g for g in atlas if singular_exterior(g)]
    print('eligible exteriors',len(Fs),'of',len(atlas),flush=True)
    total=0
    for n,k in [(10,1),(16,1),(22,1),(11,2),(15,3)]:
        C=cpow(n,k)
        for F in Fs:
            assert certificate(C,F,(0,1),(0,k+1)),(n,k,F.edges())
            total+=1
        print('quadratic',n,k,'pass',len(Fs),flush=True)
    print('quadratic total',total,flush=True)
    tested=0
    for n,k in [(8,1),(12,2),(13,2),(16,3)]:
        C=cpow(n,k);r=inv_rows(C)[0]
        e=next((0,j) for j in range(1,k+1) if not (r>>j&1))
        f=next((0,j) for j in range(k+1,n-k) if not (r>>j&1))
        for F in atlas:
            assert rankdrop_certificate(C,F,e,f),(n,k,F.edges())
            tested+=1
        print('rankdrop',n,k,'pass',len(atlas),flush=True)
    print('rankdrop total',tested,flush=True)
    count=0; exc=0
    for k in range(1,13):
        m=2*k+1
        for n in range(2*m+1, 5*m+3):
            C=cpow(n,k);inv=inv_rows(C)
            assert (inv is not None)==(math.gcd(n,m)==1)
            if inv is None:continue
            v=inv[0]
            nonedge={(v>>j)&1 for j in range(k+1,n-k)}
            assert nonedge=={0,1}
            assert all(v>>j&1 for j in range(1,k+1))==(n%m==1)
            if n%m==1:
                assert all((v>>j&1)==(j%m!=k+1) for j in range(n))
                exc+=1
            count+=1
    print('inverse checks',count,'exceptional congruence',exc,flush=True)
