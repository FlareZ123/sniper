"""Exact finite certificate for the pivot-layer bound J <= (N-2)M/4 <= 3(N-2)B/(4N).
All identities use ordered samples with replacement, and integer arithmetic.
"""
from itertools import combinations, permutations
import random


def matrix(n, mask):
    a = [[0]*n for _ in range(n)]
    for i, (x, y) in enumerate(combinations(range(n), 2)):
        a[x][y] = a[y][x] = (mask >> i) & 1
    return a


def residual(a,p):
    i,j,k,l=p
    x,y,z,u,v,w=(a[i][j],a[i][k],a[i][l],a[j][k],a[j][l],a[k][l])
    # path centered i; independent pivot l
    cost2=2+2*(v!=w)-(z!=v)-(z!=w)
    sy,sz,su,sv=(1-2*y,1-2*z,1-2*u,1-2*v)
    # Products of two independent copies of the signed functions for roots i,j.
    return (2*x-4*x*y*(1-u)*cost2
            -(1-x)*sy*(1-su)*sz*(1-sv)
            -x*(sy*su*sz*sv+su*sv))


def motif_test():
    for mask in range(64):
        a=matrix(4,mask)
        assert sum(residual(a,p) for p in permutations(range(4)))==0,mask


def profile(a, check_cut_minimal=True):
    n=len(a); V=range(n); M=sum(map(sum,a))//2
    ns=[sum(a[x][y]<<y for y in V) for x in V]; allv=(1<<n)-1
    def q(s):
        return s.bit_count()*(n-s.bit_count())-2*sum((ns[x]&(allv^s)).bit_count() for x in V if (s>>x)&1)
    if check_cut_minimal and any(q(s)<0 for s in range(1<<(n-1))):return None
    B=J2=Jrep=0
    for x,y,z in combinations(V,3):
        k=a[x][y]+a[x][z]+a[y][z]; B+=k%2
        if k==2:
            c=next(v for v in (x,y,z) if sum(a[v][w] for w in (x,y,z))==2)
            u,v=[w for w in (x,y,z) if w!=c]
            for r in V:J2+=2+2*(a[r][u]!=a[r][v])-(a[r][c]!=a[r][u])-(a[r][c]!=a[r][v])
    for x,y in combinations(V,2):
        if a[x][y]: Jrep+=2*sum(a[r][x]==a[r][y] for r in V)
    mu=[n-2*sum(a[x]) for x in V]
    gram=[[n-2*(ns[x]^ns[y]).bit_count() for y in V] for x in V]
    sq=sum((mu[x]-gram[x][y])**2 if not a[x][y] else gram[x][y]**2+mu[y]**2 for x in V for y in V)
    # 4m-16j=S, multiply by N^4; j=(J2+Jrep)/(2N^4).
    assert 4*M*n*n-8*(J2+Jrep)==sq,(n,M,J2,Jrep,sq)
    assert sum(q(s) for s in ns)==3*B-n*M
    assert 2*J2<=M*n*(n-2)
    if check_cut_minimal: assert M*n<=3*B and 2*J2<=3*B*(n-2)
    return B,J2


def exact_minimum(a):
    n=len(a); pairs=list(combinations(range(n),2))
    s=min(range(1<<(n-1)), key=lambda s:sum(a[x][y]^(((s>>x)^(s>>y))&1) for x,y in pairs))
    b=[row[:] for row in a]
    for x,y in pairs:b[x][y]=b[y][x]=a[x][y]^(((s>>x)^(s>>y))&1)
    return b


if __name__=='__main__':
    motif_test(); count=0
    for n in range(2,7):
        k=0
        for m in range(1<<(n*(n-1)//2)):
            a=matrix(n,m)
            assert profile(a,False) is not None
            if profile(a) is not None:k+=1
        count+=k; print('order',n,'cut minima',k,flush=True)
    rng=random.Random(10151215); samples=0
    for n in range(7,13):
        for _ in range(24):
            a=matrix(n,rng.getrandbits(n*(n-1)//2))
            assert profile(a,False) is not None
            assert profile(exact_minimum(a)) is not None; samples+=1
    print('PASS 64 motifs;',count,'labelled minima;',samples,'sampled exact minima')
