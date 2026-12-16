from fractions import Fraction as F
from itertools import product
from math import prod

def magmas(n):
    # Chain 0..n, greatest identity. Nonidentity positive cells.
    a=[[min(i,j) if i==n or j==n else 0 for j in range(n+1)] for i in range(n+1)]
    cells=[(i,j) for i in range(1,n) for j in range(i,n)]
    def go(t):
        if t==len(cells):yield tuple(map(tuple,a));return
        i,j=cells[t]
        lo=max(a[i-1][j],a[i][j-1])
        for k in range(lo,i+1):
            a[i][j]=a[j][i]=k
            yield from go(t+1)
    yield from go(0)

def associative(a):
    n=len(a)
    return all(a[a[i][j]][k]==a[i][a[j][k]] for i,j,k in product(range(n),repeat=3))

def encode(a):
    n=len(a)-1
    wit={}
    for i in range(1,n):
        for j in range(i,n):
            x=a[i][j]
            if 0<x<i:wit.setdefault(x,(i,j))
    D=sorted(wit);G=[i for i in range(1,n) if i not in wit]
    eq=[next(i for i in range(j,n+1) if a[i][j]==j) for j in range(1,n)]
    rank=lambda x:sum(y<=x for y in D)
    GG=tuple(tuple(rank(a[i][j]) for j in G) for i in G)
    GD=tuple(tuple(rank(a[i][j]) for j in D) for i in G)
    assert all(v<=j+1 for row in GD for j,v in enumerate(row))
    return tuple(G),tuple((i,*wit[i]) for i in D),tuple(eq),GG,GD

def decode(n,code):
    G,W,eq,GG,GD=code; D=[i for i,_,_ in W]; wit={i:(a,b) for i,a,b in W}
    rows={0:(0,)*(n+1),n:tuple(range(n+1))}
    def recover(i,j,v):
        x,y=sorted((i,j))
        if y>=eq[x-1]:return x
        return D[v-1] if v else 0
    for k,i in enumerate(G):
        r=[0]*(n+1);r[n]=i
        for l,j in enumerate(G):r[j]=recover(i,j,GG[k][l])
        for l,j in enumerate(D):r[j]=recover(i,j,GD[k][l])
        rows[i]=tuple(r)
    for i in reversed(D):
        a,b=wit[i];rows[i]=tuple(rows[a][rows[b][j]] for j in range(n+1))
    return tuple(rows[i] for i in range(n+1))

def logbounds(x,K=20):
    x=F(x);r=(x-1)/(x+1);s=2*sum((r**(2*k+1)/F(2*k+1) for k in range(K+1)),F(0));e=2*abs(r)**(2*K+3)/F(2*K+3)/(1-r*r);return s-e,s+e

def bounds(terms):
    lo=hi=F(0)
    for a,x in terms:
        l,u=logbounds(x);lo+=min(a*l,a*u);hi+=max(a*l,a*u)
    return lo,hi

if __name__=='__main__':
    for n in range(1,8):
        r=m=0
        for a in magmas(n):
            r+=1
            if associative(a):
                m+=1;assert decode(n,encode(a))==a
        print(n,r,m,flush=True)
    x=F(7,16);d=1-x
    C=[(2*x-x*x,2),(-(1+x)**2/4,1+x),(x*x/2,x),(-d*d/4,d)]
    D=[(2*d,2),(x,x),(d/2,d),(-(1+x)/2,1+x)]
    assert bounds(C)[1]<F(253,1000)
    assert F(-5,1000)<bounds(D)[0]<=bounds(D)[1]<0
    assert bounds([(F(3,2),3),(-F(2),2)])[0]>F(261,1000)
    print('PASS exact log separation')
