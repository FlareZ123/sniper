"""Exact finite certificate for A82 five-port surgery. Standard library only."""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict

TARGET=F(201,1000)
PORTS=5

def extra(H,L,N):
    if N==0:return F(0)
    ell=F(1,3*H+L)
    def f0(x):return x*min(F(3,5)-x,F(1,2)-F(5,8)*x)
    def f1(x):return f0(x)+x*(1-2*x)
    return min(f0(ell),f0(F(1,2)))+(N-1)*min(f1(ell),f1(F(1,2)))

def lower(B,H,u):
    N=PORTS-B;L=N+u;a=u-H+2
    l=max(F(0),F(a),F(2*N,3*H+L))
    A=F(3*H,4)+F(27*a,20)-F(B,4)
    C=F(4*H-H*H-B+a,4)
    K=F(B-a,36)
    dual=max(K+F(11,180)*l,K+C/10+l/90,K+F(11,288)*A,K+A/99+F(89,990)*C)
    q=max(l,min(5*A/8,10*(A-C)/11))
    s=max(F(0),A-F(8,5)*q,C-q/2)
    assert dual==K+F(11,180)*q+s/10
    return dual+extra(H,L,N)

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for tail in compositions(n-a,k-1):yield (a,)+tail

def connected(b,edges,skip=-1):
    adj=[[] for _ in range(b)]
    for i,(v,w) in enumerate(edges):
        if i!=skip:adj[v].append(w);adj[w].append(v)
    seen={0};queue=[0]
    for v in queue:
        for w in adj[v]:
            if w not in seen:seen.add(w);queue.append(w)
    return len(seen)==b

def invert(A):
    n=len(A)
    a=[list(row)+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i])
        a[i],a[j]=a[j],a[i]
        piv=a[i][i];a[i]=[x/piv for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                c=a[j][i];a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return [row[n:]+[F(0)] for row in a]+[[F(0)]*(n+1)]

def kernel_bound(b,edges,degs,dup):
    rho=[F(1,2)-F(1,d) for d in degs]
    L=[[F(0)]*(b-1) for _ in range(b-1)]
    for v,w in edges:
        c=1/(rho[v]+rho[w])
        if v<b-1:L[v][v]+=c
        if w<b-1:L[w][w]+=c
        if v<b-1 and w<b-1:L[v][w]-=c;L[w][v]-=c
    G=invert(L)
    p=[(G[v][v]+G[w][w]-2*G[v][w])/(rho[v]+rho[w]) for v,w in edges]
    assert sum(p)==b-1 and all(0<a<1 for a in p)
    D=sum(a*(1-a) for a in p)-sum(rho)+F(PORTS-2,6)
    if dup:
        v,w=edges[-1];q=1-p[-1]
        # At least one of the two parallel paths is subdivided.
        D+=q*q*2*rho[v]*rho[w]/(rho[v]+rho[w])**2
    return D

def census(B,H,u):
    N=PORTS-B;L=N+u;b=H+L
    assert 2<=b<=6
    pairs=list(combinations(range(b),2))
    beta_low=(1,)*N+(0,)*u
    want_low=tuple(3-x for x in beta_low)
    alloc=[a for a in compositions(B,H) if list(a)==sorted(a)]
    count=0;best=None; best_witness=None
    # Complete labelled simple kernels plus a single duplicated edge.
    for mask in range(1,1<<len(pairs)):
        E=[e for i,e in enumerate(pairs) if mask>>i&1]
        d=[0]*b
        for v,w in E:d[v]+=1;d[w]+=1
        for j in range(-1,len(E)):
            if j>=0:
                v,w=E[j];d[v]+=1;d[w]+=1
            if min(d)>=2 and tuple(d[H:])==want_low:
                candidates=[beta for beta in alloc if all(d[i]+beta[i]>=4 for i in range(H)) and all(beta[i]!=beta[i+1] or d[i]<=d[i+1] for i in range(H-1))]
                if candidates:
                    edges=E+([E[j]] if j>=0 else [])
                    if connected(b,edges) and all(connected(b,edges,k) for k in range(len(edges))):
                        for beta in candidates:
                            degs=[d[i]+beta[i] for i in range(H)]+[3]*L
                            vbound=kernel_bound(b,edges,degs,j>=0)
                            count+=1
                            if best is None or vbound<best:best=vbound;best_witness=(edges,beta,degs)
                            assert vbound>=TARGET, (B,H,u,vbound,edges,beta,degs)
            if j>=0:d[v]-=1;d[w]-=1
    return count,best,best_witness

def main():
    # h=0, all cubic: b>=5 odd, q=b-3.
    for b in (5,7,9):assert F(b-3,30)+extra(0,b,5)>=TARGET
    assert F(11-3,30)>TARGET
    residual=[];n=0
    for B in range(6):
        N=PORTS-B
        for H in range(1,int(F(324,5)*TARGET-F(22,15)*B)+1):
            for u in range(max(0,1-N),int(F(H-2)+30*(TARGET-F(B,36)))+1):
                n+=1
                if lower(B,H,u)<TARGET:residual.append((B,H,u))
    assert residual==[(4,1,0),(4,2,0),(4,3,0),(4,3,1),(4,4,1),(5,2,1),(5,3,1),(5,3,2),(5,4,1),(5,5,1)]
    print('scalar cases',n,'residual',residual,flush=True)
    assert 10*(TARGET-F(4,36))<1
    # L=0 all high: y=h-2, B=5; h>=5 excluded by base charge.
    assert F(5+3,36)>TARGET
    residual+=[(5,H,0) for H in (2,3,4)]
    total=0;minimum=None
    for B,H,u in residual:
        count,best,witness=census(B,H,u)
        total+=count
        if best is not None:minimum=best if minimum is None else min(minimum,best)
        print((B,H,u),'count',count,'min',best,'witness',witness,flush=True)
    print('PASS',total,'kernels; min',minimum,flush=True)

if __name__=='__main__':main()
