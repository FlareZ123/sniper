"""Independent exact regression for the companion graph constructions."""
from itertools import combinations
from test_symplectic_cores31 import make_core, connected, union_neighbors


def check(adj, degree, connectors, chosen, expected_gamma, expected_oc, cut):
    n = len(adj)
    full = (1 << n)-1
    assert all(row.bit_count() == degree for row in adj)
    for i, row in enumerate(adj):
        assert not row >> i & 1
        while row:
            bit = row & -row
            row -= bit
            assert adj[bit.bit_length()-1] >> i & 1
    assert connected(adj, full)
    assert union_neighbors(adj, connectors) == full
    assert connectors.bit_count() == expected_gamma
    assert (expected_gamma-1)*(degree+1) < n
    assert chosen.bit_count() == expected_oc
    assert union_neighbors(adj, chosen) | chosen == full
    assert connected(adj, full ^ chosen)
    assert not connected(adj, full ^ cut)
    print(n, degree, expected_gamma, expected_oc, 'passed')


def single_hard(rows, labels):
    v = len(rows); d = v+3; n = 3*d-3
    adj = [0]*n
    x,y,z = range(2*v,2*v+3)
    K = sum(1 << j for j in range(2*v+3,n))
    for layer in range(2):
        c = [x,z][layer]
        for a,row in enumerate(rows):
            cover = row | (1 << a)
            u = layer*v+a
            adj[u] = (cover | (cover << v)) ^ (1 << u)
            adj[u] |= 1 << c
            adj[c] |= 1 << u
    for c in [x,y,z]:
        adj[c] |= sum(1 << j for j in [x,y,z] if j!=c)
    for j in range(2*v+3,n):
        c = x if j==2*v+3 else z if j==2*v+4 else y
        adj[j] = K ^ (1 << j) | (1 << c)
        adj[c] |= 1 << j
    selected = sum(1 << ((i%2)*v+a) for i,a in enumerate(labels)) | (1 << (2*v+5))
    check(adj,d,(1<<x)|(1<<y)|(1<<z),selected,3,len(labels)+1,(1<<x)|(1<<z))
    assert 8*(d+1)<3*n
    for u in range(n): assert connected(adj, ((1<<n)-1) ^ (1<<u))


def binary_hard(m):
    raw=make_core(2,m)
    rows=[row>>1 for row in raw[1:]]
    labels=[(1<<j)-1 for j in [0,*range(2,m)]]
    single_hard(rows,labels)


def circulant():
    v=35;full=(1<<v)-1
    S={1,2,5,7,8,9,11,12};S|={v-s for s in S}
    J=[sum(1<<((x+s)%v) for s in S) for x in range(v)]
    assert all(J[a]&J[b]&J[c] for a,b,c in combinations(range(v),3))
    assert not J[0]&J[1]&J[2]&J[3]
    F=[full ^ J[i] ^ (1<<i) for i in range(v)]
    single_hard(F,[0,1,2,3])


def bipartite(m):
    q=2;r=q**m;n=4*q*r;rows=make_core(q,m)
    adj=[0]*n
    def block(a,t,i):return (a*2*q+t*q+i)*r
    connectors=0;selected=0;cut=0
    for a in range(2):
        for t in range(2):
            for i in range(q):
                b=block(a,t,i);connectors|=1<<b
                if a==0:cut|=1<<b
                if t!=a:selected|=1<<b
                adj[b]=((1<<r)-2)<<b
                adj[b]|=sum(1<<block(a,1-t,j) for j in range(q))
                adj[b]|=1<<block(1-a,1-t,i)
                for x in range(1,r):
                    u=b+x
                    adj[u]=sum(rows[x]<<block(a,1-t,j) for j in range(q))
                    adj[u]|=(1<<(block(a,1-t,i)+x))|(1<<b)
                    if t!=a and x.bit_count()==1 and (x.bit_length()-1)%q==i:
                        selected|=1<<u
    # Connector block index t is the attachment part, not its own bipartition.
    left=sum((((1<<r)-2)<<block(a,0,i)) | (1<<block(a,1,i)) for a in range(2) for i in range(q))
    full=(1<<n)-1
    for u,row in enumerate(adj):
        assert row & (left if left>>u&1 else full^left)==0
    check(adj,r+2,connectors,selected,8,2*m+4,cut)
    assert 23*(r+3)<3*n

if __name__=='__main__':
    for m in [4,6,8]:binary_hard(m)
    circulant()
    bipartite(8)
