"""Exact bipartite signed-mode identities and matching-complement diagnostics.
Run next to nb_near_complete2.py; standard library only.
"""
from fractions import Fraction as F
from random import Random
from nb_near_complete2 import graph, inverse, matmul, matvec


def add(a,b):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]


def scale(a,c):
    return [[c*x for x in r] for r in a]


def diag(s):
    return [[x*F(i==j) for j in range(len(s))] for i,x in enumerate(s)]


def cross(m, missing):
    n=2*m
    holes=[(i,j) for i in range(m) for j in range(i+1,m)]
    holes += [(i,j) for i in range(m,n) for j in range(i+1,n)]
    holes += [(i,m+j) for i,j in missing]
    return graph(n,holes)


def centered(A, data):
    out=[]
    for i,row in enumerate(data):
        vals=[x for j,x in enumerate(row) if A[i][j]]
        mean=sum(vals)/len(vals)
        out.extend(x-mean for x in vals)
    return out


def exact(m, missing, p):
    A,d,N,c,base=cross(m,missing); n=2*m; a=p*m; q=1-p
    sig=[1]*m+[-1]*m
    P=[[F(i==j)-F(1,n) for j in range(n)] for i in range(n)]
    Z=[[F(sig[i]*sig[j],n) for j in range(n)] for i in range(n)]
    R=add(P,scale(Z,F(-1,2)))
    s=[a-x for x in d]; mean=sum(s)/n
    W=[[A[i][j]-p*F(sig[i]!=sig[j]) for j in range(n)] for i in range(n)]
    ell=add(diag(s),W)
    c0=1/(1-2/a)
    delta=[[c[i][j]/c0-A[i][j] for j in range(n)] for i in range(n)]
    e=list(map(sum,delta)); E=add(diag(e),scale(delta,-1))
    X=add(ell,scale(E,-1)); f=[x-y for x,y in zip(s,e)]; fbar=sum(f)/n
    Mo=add(W,delta); mof=matvec(Mo,f); g=[x*x-y for x,y in zip(f,mof)]; gbar=sum(g)/n
    K1=matmul(matmul(R,X),R); K2=matmul(matmul(K1,X),R)
    W3=matmul(matmul(W,W),W); ell3=matmul(matmul(ell,ell),ell)
    for i in range(n):
        assert K1[i][i] == f[i]-f[i]/m+fbar/(4*m)
        for j in range(n):
            if not A[i][j]: continue
            assert K1[i][j] == q+delta[i][j]+(f[i]+f[j])/(2*m)-fbar/(4*m)
            assert K2[i][j] == (f[i]+f[j])*(q+delta[i][j])+(g[i]+g[j])/(2*m)-gbar/(4*m)+(2*f[i]-fbar)*(2*f[j]-fbar)/(4*m)
            assert ell3[i][j] == W3[i][j]+q*(s[i]*s[i]+s[i]*s[j]+s[j]*s[j])
            Q=sum(W[i][v]*W[u][v]*W[u][j] for u in range(n) for v in range(n)
                  if u!=i and v!=j and sig[u]==sig[i] and sig[v]==sig[j])
            assert W3[i][j] == Q+q*(2*m*p*q+(p-q)*(s[i]+s[j])-q*q)
    # Full resolvent against the independently solved weighted Laplacian.
    I=diag([F(1)]*n)
    S=matmul(R,inverse(add(I,scale(matmul(X,R),-1/a))))
    t=[(x-mean)/N for x in s]
    assert sum(t)==0 and sum(x*y for x,y in zip(t,sig))==0
    for i in range(n):
        u=matvec(S,[F(j==i)+t[j] for j in range(n)])
        for j in range(n):
            if A[i][j]: assert base[i][j] == (1+delta[i][j])*(u[i]-u[j])/a
    return sum(map(sum,A))


def main():
    rng=Random(20261210); cases=ports=0
    for m in range(4,10):
        for _ in range(7):
            missing=[(i,j) for i in range(m) for j in range(m) if rng.randrange(8)==0]
            if max([sum(i==u for u,v in missing) for i in range(m)]+[sum(j==v for u,v in missing) for j in range(m)])>m-3: continue
            for p in (F(1,2),F(4,5),F(1)):
                if p*m <= 2: continue
                ports+=exact(m,missing,p); cases+=1
    print(f"PASS exact signed-mode cases={cases}, ports={ports}")
    for m in (5,8,12,20):
        for b in (1,2):
            A,d,N,c,base=cross(m,[(i,i) for i in range(b)])
            V=sum(x*x for x in centered(A,base))
            print(f"m={m:2d} missing={b} m^7 V/(2b)={float(V*m**7/(2*b)):.8f}")

if __name__=='__main__': main()
