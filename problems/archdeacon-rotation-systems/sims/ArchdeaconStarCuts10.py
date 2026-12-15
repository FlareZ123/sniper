"""Exact certificate and finite graph regression. No numerical optimization."""
from itertools import combinations, permutations
from fractions import Fraction as F
import random


def matrix(n, mask):
    a = [[0]*n for _ in range(n)]
    for i, (x, y) in enumerate(combinations(range(n), 2)):
        a[x][y] = a[y][x] = (mask >> i) & 1
    return a


def sep(f, a, b, c, d):
    return ((f >> (2*a+b)) ^ (f >> (2*c+d))) & 1


def residual(a, p):
    i,j,k,l = p
    x,y,z,u,v,w = (a[i][j],a[i][k],a[i][l],a[j][k],a[j][l],a[k][l])
    odd = (x+y+u)%2
    cost2 = 2+2*(v!=w)-(z!=v)-(z!=w)
    s = 1-2*w
    return (52*odd+44*x-190*x*y*(1-u)*cost2+68*x*(y!=z)*s
            -100*(1-x)*sep(2,y,u,z,v)*s-4*(1-x)*sep(7,y,u,z,v)*s
            -121*x*sep(1,y,u,z,v)*s-15*x*sep(7,y,u,z,v)*s
            -144*x*y*z-400*x*y*u*z*v+480*x*y*u*z+48*x*y-80*x*y*u)


def motif_test():
    for mask in range(64):
        a = matrix(4,mask)
        tri_iso = sorted(map(sum,a)) == [0,2,2,2]
        assert sum(residual(a,p) for p in permutations(range(4))) == 768*tri_iso


def graph_profile(a):
    n = len(a); V = range(n)
    N = [sum(a[x][y]<<y for y in V) for x in V]
    allv = (1<<n)-1
    edges = [(x,y) for x,y in combinations(V,2) if a[x][y]]
    M = len(edges); d = list(map(int.bit_count,N))
    def q(S):
        c = sum((N[x] & (allv^S)).bit_count() for x in V if (S>>x)&1)
        return S.bit_count()*(n-S.bit_count())-2*c
    # Full switch-minimality, not merely singleton/pivot minimality.
    if any(q(S)<0 for S in range(1<<(n-1))):
        return None
    B=T=I=0; J2=0; Jrep=0
    for x,y,z in combinations(V,3):
        k=a[x][y]+a[x][z]+a[y][z]
        B+=k%2; T+=k==3
        if k==3:
            I+=sum(not(a[x][r] or a[y][r] or a[z][r]) for r in V if r not in (x,y,z))
        if k==2:
            c=next(v for v in (x,y,z) if sum(a[v][w] for w in (x,y,z))==2)
            u,v=[w for w in (x,y,z) if w!=c]
            for r in V:
                J2+=2+2*(a[r][u]!=a[r][v])-(a[r][c]!=a[r][u])-(a[r][c]!=a[r][v])
    # j infinity counts the additional path samples with identical endpoints.
    for x,y in edges:
        for r in V:
            Jrep+=2*(a[r][x]==a[r][y])  # one for each of the two center choices
    b=n*B; m=n*n*M; j=F(J2+Jrep,2)
    Q=n*(3*B-n*M); DQ=sum(d[x]*q(N[x]) for x in V)
    assert Q == n*sum(q(N[x]) for x in V)
    C0=F(0); C0I=F(sum(q(N[x]) for x in V),2); C1=C2=0
    for x,y in combinations(V,2):
        if a[x][y]:
            C1+=q(allv^(N[x]|N[y])); C2+=q(N[x]&N[y])
        else:
            C0+=F(q(N[x]&~N[y])+q(N[y]&~N[x]),2)
            C0I+=q(N[x]&N[y])
    D=n*sum(x*x for x in d); D3=sum(x**3 for x in d)
    Ce=sum((N[x]&N[y]).bit_count()**2 for x,y in edges)
    DT=sum((N[x]&N[y]).bit_count()*(d[x]+d[y]) for x,y in edges)
    L=F(9*D3,2)+25*Ce-15*DT-F(3*D,2)+15*n*T+F(m,4)
    Ldirect=sum(F((3*(d[x]+d[y])-10*(N[x]&N[y]).bit_count()-n)**2+9*(d[x]-d[y])**2,4) for x,y in edges)
    assert L==Ldirect and L>=0
    nonneg=[Q,F(Q,2)-DQ,C0,C0I,C1,C2,L]
    assert min(nonneg)>=0
    assert 150*b-190*j-7*Q-34*(F(Q,2)-DQ)-100*C0-4*C0I-121*C1-15*C2-8*L == 192*I
    assert 19*J2 <= 30*n*B
    return B,J2


def exact_minimum(a):
    n=len(a); pairs=list(combinations(range(n),2))
    S=min(range(1<<(n-1)),key=lambda s:sum(a[x][y]^((s>>x)^(s>>y))&1 for x,y in pairs))
    b=[row[:] for row in a]
    for x,y in pairs: b[x][y]=b[y][x]=a[x][y]^(((S>>x)^(S>>y))&1)
    return b


if __name__ == '__main__':
    motif_test(); count=0
    for n in range(2,7):
        k=0
        for m in range(1<<(n*(n-1)//2)):
            if graph_profile(matrix(n,m)) is not None: k+=1
        count+=k; print('order',n,'cut minima',k,flush=True)
    rng=random.Random(10151215); samples=0
    for n in range(7,13):
        for _ in range(24):
            a=exact_minimum(matrix(n,rng.getrandbits(n*(n-1)//2)))
            assert graph_profile(a) is not None; samples+=1
    print('PASS 64 motifs;',count,'labelled minima;',samples,'sampled exact minima')
