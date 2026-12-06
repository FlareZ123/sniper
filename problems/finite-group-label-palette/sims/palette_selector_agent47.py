"""Exact local reduction and independent literal witnesses for the order-8 selector.
Python 3, standard library only.  The unbounded claims have analytic proofs.
"""
from itertools import combinations, product


def weights(n, edges, labels, modulus):
    w = [0]*n
    for (u,v),x in zip(edges,labels):
        w[u]=(w[u]+x)%modulus
        w[v]=(w[v]+x)%modulus
    return w


def proper(n,edges,labels,modulus):
    w=weights(n,edges,labels,modulus)
    return all(w[u]!=w[v] for u,v in edges)


def elementary(n,edges,labels):
    w=[0]*n
    for (u,v),x in zip(edges,labels):w[u]^=x;w[v]^=x
    return all(w[u]!=w[v] for u,v in edges)


def path6():
    return 6,[(i,i+1) for i in range(5)]


def fan(j):
    L=(1<<j)-1
    return L+3,[(0,i) for i in range(1,L+1)]+[(0,L+1),(0,L+2),(L+1,L+2)]


def double_fan(t,u):
    edges=[(0,1)]
    for v,k in [(0,t),(1,u)]:
        for _ in range(k):
            x=2+2*((len(edges)-1)//3)
            edges += [(v,x),(v,x+1),(x,x+1)]
    return 2+2*(t+u),edges


def literal_small(G,a,b,n):
    N,E=G
    return any(proper(N,E,L,n) for L in product((a,b),repeat=len(E)))


def fan_feasible(j,a,b,n):
    """All labels represented by # of b leaf edges and inner triangle bit.
    Internal edge forces the two spokes to differ.  No approximations."""
    L=(1<<j)-1
    for k in range(L+1):
        w=((L-k)*a+k*b+a+b)%n
        if (k<L and w==a) or (k>0 and w==b):continue
        if any(w not in ((a+x)%n,(b+x)%n) for x in (a,b)):return True
    return False


def double_fan_feasible(t,u,a,b,n):
    """Exact iff: shared bridge choice; all triangle spokes differ.
    Each inner edge independently may use a or b."""
    for e in (a,b):
        X=(e+t*(a+b))%n;Y=(e+u*(a+b))%n
        if X==Y:continue
        if all(any(w not in ((a+c)%n,(b+c)%n) for c in (a,b)) for w in (X,Y)):return True
    return False


def full_test():
    ps=list(combinations(range(8),2))
    survivors=[]
    gs=[path6(),fan(1),fan(2),double_fan(6,3),double_fan(4,5),double_fan(2,7)]
    for a,b in ps:
        direct=[literal_small(gs[0],a,b,8),literal_small(gs[1],a,b,8),literal_small(gs[2],a,b,8)]
        assert direct[1]==fan_feasible(1,a,b,8)
        assert direct[2]==fan_feasible(2,a,b,8)
        bits=direct+[double_fan_feasible(t,u,a,b,8) for t,u in [(6,3),(4,5),(2,7)]]
        if all(bits):survivors.append((a,b))
    assert survivors==[(1,3),(5,7)]
    # All components have literal witnesses in C2^2 and C8.
    N,E=path6();assert elementary(N,E,[1,1,2,2,1]);assert proper(N,E,[1,1,3,3,1],8)
    for j in range(1,10):
        N,E=fan(j);L=(1<<j)-1
        # All leaves label 1; spokes 1,2; interior 1; center in E: 1 xor 1 xor 2=2.
        assert elementary(N,E,[1]*L+[1,2,1])
        if j==1:
            assert proper(N,E,[1]*L+[1,3,1],8)
        elif j==2:
            assert proper(N,E,[1]*L+[1,3,1],8)
        n=1<<(j+1)
        for a in range(1,min(n,32),2):assert not fan_feasible(j,a,(a+(n>>1))%n,n)
    # Exact mixed-pair obstruction for every effective modulus through 512;
    # use all normalized a=1 pairs (all odd a are units).
    checks=0;edges_checked=0
    for k in range(1,10):
        n=1<<k
        for b in range(0,n,2):
            a=1;inv=pow(a+b,-1,n)
            t=b*inv%n or n;u=a*inv%n or n
            assert t+u==n+1 and (t-u)%2==1
            assert not double_fan_feasible(t,u,a,b,n)
            N,E=double_fan(t,u)
            assert elementary(N,E,[1]+[1,2,1]*(t+u))
            assert proper(N,E,[1]+[1,3,1]*(t+u),8)
            checks+=1;edges_checked+=len(E)
    # Check compressed double-fan formula against genuinely literal enumeration
    # on every small two-hub graph t+u<=3, for all palettes modulo 8.
    replay=0
    for t in range(1,3):
        for u in range(1,4-t):
            G=double_fan(t,u)
            for a,b in ps:
                assert literal_small(G,a,b,8)==double_fan_feasible(t,u,a,b,8)
                replay+=1
    print('surviving unordered pairs in C8:',survivors)
    print('selector vertices/edges:',sum(g[0] for g in gs),sum(len(g[1]) for g in gs))
    print('mixed normalized checks:',checks,'literal edges in each witness family:',edges_checked)
    print('literal vs compressed double-fan checks:',replay)
    print('PASS')


if __name__=='__main__':full_test()
