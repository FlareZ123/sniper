"""Exact checks for the k-port transport identity; no graph census.
Internal edges are triples (u,v,length); repeated labelled ports are allowed.
"""
from fractions import Fraction as F
from random import Random


def mat(n,m,fn):
    return [[F(fn(i,j)) for j in range(m)] for i in range(n)]


def tr(A): return list(map(list,zip(*A)))
def mul(A,B): return [[sum(x*y for x,y in zip(row,col)) for col in tr(B)] for row in A]
def add(A,B): return [[x+y for x,y in zip(r,s)] for r,s in zip(A,B)]
def sub(A,B): return [[x-y for x,y in zip(r,s)] for r,s in zip(A,B)]
def eye(n): return mat(n,n,lambda i,j: i==j)
def diag(A): return [r[i] for i,r in enumerate(A)]


def inv(A):
    n=len(A); X=[r[:]+e for r,e in zip(A,eye(n))]
    for i in range(n):
        j=next(j for j in range(i,n) if X[j][i]);X[i],X[j]=X[j],X[i]
        d=X[i][i];X[i]=[x/d for x in X[i]]
        for j in range(n):
            if i!=j and X[j][i]:
                d=X[j][i];X[j]=[x-d*y for x,y in zip(X[j],X[i])]
    return [r[n:] for r in X]


def lap(n,edges):
    L=mat(n,n,lambda i,j:0)
    for u,v,l in edges:
        c=1/F(l);L[u][u]+=c;L[v][v]+=c;L[u][v]-=c;L[v][u]-=c
    return L


def cap(n,edges,ports): return list(edges)+[(i,n,F(1)) for i in ports]
def ground(n,edges):
    U=inv([r[:-1] for r in lap(n,edges)[:-1]])
    return [r+[F(0)] for r in U]+[[F(0)]*n]


def R(U,u,v): return U[u][u]+U[v][v]-2*U[u][v]
def extra(l): return (l-1)*(l-2)/(6*l)


def score(n,edges):
    U=ground(n,edges);ans=F(0)
    for u,v,l in edges:
        l=F(l);w=R(U,u,v)/l
        ans+=(l-1)/2+w*w/2+(U[u][u]-U[v][v])**2/(2*l)+extra(l)*(1-w)**2
    return ans


def cap_data(n,edges,ports):
    k=len(ports);U=ground(n+1,cap(n,edges,ports));U=[r[:-1] for r in U[:-1]]
    H=mat(n,k,lambda i,j:U[i][ports[j]]-F(1,k));S=[H[i][:] for i in ports]
    assert S==tr(S) and all(sum(r)==0 for r in S)
    return U,H,S


def transport(A,B):
    na,ea,pa=A;nb,eb,pb=B;k=len(pa);assert len(pb)==k
    U,H,S=cap_data(*A);V,K,T=cap_data(*B)
    M=mul(inv(sub(eye(k),mul(T,S))),T);N=mul(inv(sub(eye(k),mul(S,T))),S)
    assert M==tr(M) and N==tr(N)
    D=mul(mul(H,M),tr(H));E=mul(mul(K,N),tr(K));C=mul(S,M)
    assert C==tr(mul(T,N))
    ci=diag(C);da=[D[i][i] for i in pa];db=[E[i][i] for i in pb]
    ans=F(1,k)-F(2,k)*sum(ci)+sum(c*(a+b-2*c) for c,a,b in zip(ci,da,db))
    for W,X,edges in ((U,D,ea),(V,E,eb)):
        for u,v,l in edges:
            l=F(l);w=R(W,u,v)/l;dw=R(X,u,v)/l
            assert dw>=0
            bracket=(1-1/l)*(W[u][u]+W[v][v]+(X[u][u]+X[v][v])/2)+(2*W[u][v]+X[u][v])/l
            ans+=dw*bracket+extra(l)*((1-w)**2-(1-w-dw)**2)
    joined=list(ea)+[(u+na,v+na,l) for u,v,l in eb]+[(u,v+na,F(1)) for u,v in zip(pa,pb)]
    actual=score(na+1,cap(na,ea,pa))+score(nb+1,cap(nb,eb,pb))-score(na+nb,joined)
    assert ans==actual,(ans,actual)
    return actual


def lower(k,a,b):
    assert 0<=a<=1 and 0<=b<=1 and a*b<1
    p=a*b/(1-a*b);q=(1-F(1,k))*p;s=a+b
    H=2-s if s<=F(4,3) else F(32,27)/s**2
    def f(x):
        c=max(F(1,32)-x*p/2,min(F(1,4),F(2,k)-x-x*p/2))
        return c*(1-x) if c>=0 else c
    return F(1,k)+min(0,-F(2,k)+f(a)+f(b))*(k-1)*p-k*H*q*q


def checks():
    A=F(1674427,8769900);M=F(-4172173,26309700);R0=F(21711973,26309700)
    target=2*(A-M)-R0
    assert target==F(-664213,5261940)
    rows=[(F(1,7),F(1),F(-1187,9408)),(F(1,8),F(1),F(-313,6272)),
          (F(1,3),F(1,3),F(-23,192)),(F(1,5),F(3,5),F(-11021,116160)),
          (F(1,4),F(2,5),F(-121,2160))]
    for a,b,w in rows:
        assert lower(6,a,b)==w and w>target
        print('six-port spectral box',a,b,'bound',w,'slack',w-target)
    assert F(8,27)>F(9,32)
    rng=Random(5720261215);count=0
    for k in (2,4,6,8):
        for trial in range(24):
            shores=[]
            for _ in range(2):
                n=rng.randrange(2,10);pairs={(i,rng.randrange(i)) for i in range(1,n)}
                for i in range(n):
                    for j in range(i):
                        if rng.randrange(3)==0:pairs.add((i,j))
                edges=[(u,v,rng.choice([F(1),F(1),F(2),F(9,4),F(7,2)])) for u,v in sorted(pairs)]
                ports=[rng.randrange(n) for _ in range(k)] if trial%2 or n<k else rng.sample(range(n),k)
                shores.append((n,edges,ports))
            transport(*shores);count+=1
    # Dense 9-shore and 10-shore all-ordinary degree patterns; other shore arbitrary.
    for n in (9,10):
        p=list(range(6));missing={(1,0),(3,2),(5,4)}
        if n==10:missing|={(3,0),(4,1),(5,2),(7,6),(9,8)}
        e=[(i,j,F(1)) for i in range(n) for j in range(i) if (i,j) not in missing]
        assert [sum(u==i or v==i for u,v,_ in e)+(i<6) for i in range(n)]==[8]*n
        other=(7,[(i,j,F(1)) for i in range(7) for j in range(i)],list(range(6)))
        assert transport((n,e,p),other)>target;count+=1
    print('PASS exact arbitrary-port metric identity',count,'instances; five spectral boxes')

if __name__=='__main__': checks()
