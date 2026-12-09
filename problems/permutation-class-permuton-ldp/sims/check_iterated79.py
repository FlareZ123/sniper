"""Exact finite regression for ordered Markov correction, Chen, and pair kernels."""
from fractions import Fraction as F
from itertools import product, combinations
from random import Random

def ordered(fs,xs):
    z=[1]+[0]*len(fs)
    for x in xs:
        for i in range(len(fs),0,-1): z[i]+=fs[i-1][x]*z[i-1]
    return z[-1]

def matmul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def inv(a):
    n=len(a); m=[list(row)+[F(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        k=next(k for k in range(i,n) if m[k][i]);m[k],m[i]=m[i],m[k]
        v=m[i][i];m[i]=[x/v for x in m[i]]
        for j in range(n):
            if i!=j:
                v=m[j][i];m[j]=[x-v*y for x,y in zip(m[j],m[i])]
    return [r[n:] for r in m]

def covariance(p, y):
    # p doubly stochastic, y[x][z] centered vector label increment.
    n=len(p); d=len(y[0][0]); pi=F(1,n)
    g=[[sum(p[x][z]*y[x][z][a] for z in range(n)) for a in range(d)] for x in range(n)]
    assert all(sum(row[a] for row in g)==0 for a in range(d))
    h=matmul(inv([[F(x==z)-p[x][z]+pi for z in range(n)] for x in range(n)]),g)
    kap=[[sum(pi*p[x][z]*y[x][z][b]*h[z][a] for x in range(n) for z in range(n)) for a in range(d)] for b in range(d)]
    yy=[[sum(pi*p[x][z]*y[x][z][b]*y[x][z][a] for x in range(n) for z in range(n)) for a in range(d)] for b in range(d)]
    sig=[[sum(pi*p[x][z]*(y[x][z][b]+h[z][b]-h[x][b])*(y[x][z][a]+h[z][a]-h[x][a]) for x in range(n) for z in range(n)) for a in range(d)] for b in range(d)]
    assert sig==[[yy[b][a]+kap[b][a]+kap[a][b] for a in range(d)] for b in range(d)]
    return kap,sig

def main():
    rng=Random(79)
    for t in range(600):
        fs=[[rng.randrange(-3,4) for _ in range(3)] for _ in range(rng.randrange(9))]
        xs=[rng.randrange(3) for _ in range(rng.randrange(13))]
        q=rng.randrange(len(xs)+1)
        assert ordered(fs,xs)==sum(ordered(fs[:i],xs[:q])*ordered(fs[i:],xs[q:]) for i in range(len(fs)+1))
    p=[[F(1,2)]*2 for _ in range(2)]
    y=[[[F(z-x)] for z in range(2)] for x in range(2)]
    kap,sig=covariance(p,y)
    assert kap==[[-F(1,4)]] and sig==[[0]]
    for n in range(1,9):
        for xs in product(range(2),repeat=n+1):
            ys=[b-a for a,b in zip(xs,xs[1:])]
            assert 2*sum(a*b for a,b in combinations(ys,2))==(xs[-1]-xs[0])**2-sum(a*a for a in ys)
    n=3;p=[[{0:F(1,2),1:F(1,3),2:F(1,6)}[(z-x)%3] for z in range(n)] for x in range(n)]
    y=[[[F(z==a)-F(1,3) for a in range(n)] for z in range(n)] for x in range(n)]
    kap,sig=covariance(p,y)
    assert kap[0][1]!=kap[1][0]
    print('600 Chen checks; 1020 coboundary path checks; exact Markov covariance identities')
    print('nonreversible kappa:',kap);print('nonreversible Sigma:',sig)
if __name__=='__main__':main()
