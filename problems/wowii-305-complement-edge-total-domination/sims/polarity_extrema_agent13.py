import itertools
import math
import networkx as nx

def gamma_t(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    a = [sum(1 << y for y in g[x]) for x in range(n)]
    full = (1 << n)-1
    for k in range(2, n+1):
        for s in itertools.combinations(range(n),k):
            c = 0
            for i in s:
                c |= a[i]
            if c == full:
                return k
    raise AssertionError('no TDS')

def check(g, t):
    h = nx.complement(g)
    n = len(h)
    if not h.number_of_edges() or t < 3:
        return False
    q = max(len(set(h[x]) | set(h[y])) for x,y in h.edges)
    d = max(dict(h.degree()).values())
    assert 2*d >= q
    r = t-2
    assert n <= 1 + q*q//4
    if n > q:
        b = q-d-1
        l = n-d-1
        assert b >= r and l > r
        assert math.comb(l,r) <= d*math.comb(b,r)
        assert (2*l-r+1)**r <= d*(2*b-r+1)**r
    if n == 1 + q*q//4 and n>q:
        k = q//2
        assert t==3
        assert all(h.degree(x) in ({k} if q%2==0 else {k,k+1}) for x in h)
        for x,y in itertools.combinations(h,2):
            c = len(set(h[x]) & set(h[y]))
            if h.has_edge(x,y):
                assert c == int(q%2==1 and h.degree(x)==h.degree(y)==k+1)
            else:
                assert c==1
    return True

def points(p,k):
    return [tuple([0]*i+[1]+list(z)) for i in range(k+1)
            for z in itertools.product(range(p),repeat=k-i)]

def polarity(p,k):
    v = points(p,k)
    h = nx.Graph()
    h.add_nodes_from(v)
    h.add_edges_from((x,y) for x,y in itertools.combinations(v,2)
                     if sum(a*b for a,b in zip(x,y))%p==0)
    g = nx.complement(h)
    n = (p**(k+1)-1)//(p-1)
    s = (p**k-1)//(p-1)
    a = (p**(k-1)-1)//(p-1)
    q = 2*s-a
    assert len(v)==n
    assert set(dict(h.degree()).values()) <= {s-1,s}
    assert all(len(set(h[x])|set(h[y]))==q for x,y in h.edges)
    assert n-q==p**k-p**(k-1)>0
    basis = [tuple([1]+[0]*k)] + [tuple([1]+[int(i==j) for i in range(k)]) for j in range(k)]
    assert all(set(g[x]) & set(basis) for x in g)
    if math.comb(n,k)<=100000:
        assert gamma_t(g)==k+1
    assert check(g,k+1)
    return n,q

if __name__=='__main__':
    a=sum(check(g,gamma_t(g)) for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g))
    for h in [nx.cycle_graph(5),nx.petersen_graph(),nx.hoffman_singleton_graph()]:
        g=nx.complement(h)
        assert gamma_t(g)==3 and check(g,3)
    data=[(p,k,*polarity(p,k)) for p,k in [(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(3,4),(5,2),(5,3),(7,2)]]
    print('PASS atlas t>=3:',a,'; Moore graphs: 3; projective spaces:',data)
