"""Finite Bernoulli sumset moments and cross-fringe moments.
Exact Fraction implementation; no dependence on previous pair-probability code.
Run this file to replay the checks in the manuscript.
"""
from fractions import Fraction as F


def paths(p, length):
    q = 1-p
    A = [F(1), F(1)]
    for _ in range(2, length+1):
        A.append(q*A[-1]+p*q*A[-2])
    return A


def geom(t, count):
    assert count >= 0
    return F(count) if t == 1 else (1-t**count)/(1-t)


def triangle(U, V, k, M):
    """Sum U^i V^j for i,j>=0, (k+1)i+kj<=M; O(1) powers."""
    if M < 0:
        return F(0)
    assert k >= 1 and 0 < U < V
    R = U/V
    L, H = M//(k+1), M//k
    B = L+1
    D = H-L
    ans=geom(V,L+1)-R*geom(U,L+1)
    if D:
        ans+=V**B*geom(V,D)-R**(M+1)*(V/R**k)**B*geom(V/R**k,D)
    return ans/(1-R)


def pair_probability(p,n,m,A=None):
    assert 0<=n<m
    if A is None:
        A=paths(p,2*(m+1)+2)
    d=m-n
    k,x=divmod(m+1,d)
    y=d-x
    q=1-p
    return A[2*k+2]**(x//2)*A[2*k]**(y//2)*(q*A[k])**(x%2)*(q*A[k-1])**(y%2)


def mean(p,N):
    if N < 0:
        return F(0)
    t=1-p*p
    # 2h: q*t^h; 2h+1: t^(h+1).
    return (1-p)*geom(t,N//2+1)+t*geom(t,(N+1)//2)


def second(p,N):
    if N<0:
        return F(0)
    assert 0<p<1
    q=1-p
    A=paths(p,2*(N+1)+2)
    S=F(0)
    for k in range(1,N+2):
        U,V=A[2*k+2],A[2*k]
        for a in range(2):
            for b in range(2):
                i0=int(k==1 and a==0) # n+1=0 iff k=1,x=0
                j0=1-b # y>=1
                h=(k+1)*(2*i0+a)+k*(2*j0+b)
                S+=(q*A[k])**a*(q*A[k-1])**b*U**i0*V**j0*triangle(U,V,k,(N+1-h)//2)
    return mean(p,N)+2*S


def cross_second(p,N):
    """Left missing sums for two independent Bernoulli(p) sets."""
    if N < 0:
        return F(0)
    A=paths(p,2*(N+1)+2)
    t=1-p*p
    S=F(0)
    for k in range(1,N+2):
        U,V=A[2*k+2],A[2*k]
        i0=int(k==1) # x>=1 if k=1
        S+=U**i0*V*triangle(U,V,k,N+1-(k+1)*i0-k)
    return t*geom(t,N+1)+2*S


def pair_graph(p,n,m):
    """Independent graph dynamic programming, no residue decomposition."""
    adj=[set() for _ in range(m+1)]
    forced=set()
    for h in (n,m):
        for u in range(h+1):
            v=h-u
            if u==v:
                forced.add(u)
            else:
                adj[u].add(v)
    seen=set()
    product=F(1)
    for u in range(m+1):
        if u in seen:
            continue
        component={u}
        todo=[u]
        while todo:
            for v in adj[todo.pop()]-component:
                component.add(v)
                todo.append(v)
        seen|=component
        endpoints=[v for v in component if len(adj[v])<=1]
        assert endpoints
        u=endpoints[0]
        prev=None
        w0,w1=F(1),F(0)
        while True:
            w0,w1=(1-p)*(w0+w1),p*w0 if u not in forced else F(0)
            nxt=adj[u]-{prev}
            if not nxt:
                break
            assert len(nxt)==1
            prev,u=u,nxt.pop()
        product*=w0+w1
    return product


def brute_second(p,N):
    size=N+1
    denom=p.denominator**size
    a=p.numerator
    b=p.denominator-a
    total=0
    for mask in range(1<<size):
        sums=0
        for i in range(size):
            if (mask>>i)&1:
                sums|=mask<<i
        holes=size-(sums&((1<<size)-1)).bit_count()
        c=mask.bit_count()
        total+=a**c*b**(size-c)*holes**2
    return F(total,denom)


def brute_cross_second(p,N):
    size=N+1
    weights=[p**mask.bit_count()*(1-p)**(size-mask.bit_count()) for mask in range(1<<size)]
    total=F(0)
    for i,w in enumerate(weights):
        for j,v in enumerate(weights):
            sums=0
            for t in range(size):
                if (i>>t)&1:
                    sums|=j<<t
            holes=size-(sums&((1<<size)-1)).bit_count()
            total+=w*v*holes**2
    return total


def replay():
    tri=0
    for U,V in [(F(2,3),F(4,5)),(F(1,4),F(1,2)),(F(4,9),F(2,3))]:
        for k in range(1,15):
            for M in range(-1,51):
                expected=sum((U**i*V**j for i in range(max(0,M//(k+1)+1))
                              for j in range((M-(k+1)*i)//k+1)),F(0))
                assert triangle(U,V,k,M)==expected
                tri+=1
    pairs=moments=brute=cross=0
    for p in (F(1,2),F(1,3),F(2,5),F(4,5),F(1,11)):
        A=paths(p,164)
        for m in range(1,81):
            for n in range(m):
                assert pair_probability(p,n,m,A)==pair_graph(p,n,m)
                pairs+=1
        S=F(0)
        for N in range(61):
            S+=sum((pair_probability(p,n,N,A) for n in range(N)),F(0))
            assert second(p,N)==mean(p,N)+2*S
            moments+=1
        for N in range(13):
            assert second(p,N)==brute_second(p,N)
            brute+=1
        for N in range(7):
            assert cross_second(p,N)==brute_cross_second(p,N)
            cross+=1
    print('triangles',tri,'pair graph',pairs,'finite moments',moments,
          'subset enumeration',brute,'cross subset enumeration',cross)

if __name__=='__main__':
    replay()
