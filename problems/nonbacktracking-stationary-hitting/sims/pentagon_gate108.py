#!/usr/bin/env python3
"""Exact necessary electrical-response gate for a pentagon in a cubic kernel."""
from itertools import product, combinations
from fractions import Fraction as F
from math import comb
from collections import Counter, defaultdict

N=5
I=[[int(i==j) for j in range(N)] for i in range(N)]
L=[[2 if i==j else -int((i-j)%N in (1,4)) for j in range(N)] for i in range(N)]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def add(A,B):return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]
def sm(c,A):return [[c*x for x in r] for r in A]
def tr(A):return sum(A[i][i] for i in range(len(A)))
def conv(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z

def peval(c,x):
    z=0
    for a in c[::-1]:z=z*x+a
    return z

def nonpositive_tail(c,x):
    return peval(c,x)<0 and all(sum(c[j]*comb(j,i)*x**(j-i) for j in range(i,len(c)))<=0 for i in range(1,len(c))) and c[-1]<0

def dmat(l,a):
    D=[[0]*N for _ in range(N)]
    for i in range(N):
        j=(i+1)%N; k=(i+2)%N
        D[i][j]=D[j][i]=l[i]
        D[i][k]=D[k][i]=2*l[i]+2*l[j]-a[j]
    return D

def profiles():
    for bits in product((1,2),repeat=10):
        l=bits[:5];a=bits[5:]
        orbit=[]
        for r in range(N):
            for s in (1,-1):
                v=[(r+s*i)%N for i in range(N)]
                e=[v[i] if s==1 else v[(i+1)%N] for i in range(N)]
                orbit.append(tuple(l[i] for i in e)+tuple(a[i] for i in v))
        if bits==min(orbit):yield l,a

def numerator(l,a):
    # det(sI+A)=s P(s), adj(sI+A) via Faddeev-LeVerrier.
    A=sm(3,mm(L,dmat(l,a)))
    adj=[I];cs=[1]
    for k in range(1,6):
        AP=mm(A,adj[-1]);t=tr(AP);assert t%k==0
        c=t//k;cs.append(c);adj.append(add(sm(c,I),sm(-1,AP)))
    assert cs[-1]==0 and adj[-1]==sm(0,I)
    P=cs[:5][::-1]
    Q=[mm(B,L) for B in adj[:5]][::-1]
    # L_boundary=6 adj(sI+A)L/(5P(s)), K=I+L-L_boundary.
    Num=[[[5*P[k]*(I[i][j]+L[i][j])-6*Q[k][i][j] for k in range(5)] for j in range(N)] for i in range(N)]
    assert all(Num[i][j]==Num[j][i] for i in range(N) for j in range(N))
    return P,Num

def tripoly(U,i,j,k):
    p=conv(U[i][k],U[j][j]);q=conv(U[i][j],U[j][k]);return [a-b for a,b in zip(p,q)]

def tail_bound(U):
    best=10**9;wit=None
    # consecutive triples: leading coefficient -1.
    for j in range(N):
        i=(j-1)%N;k=(j+1)%N;c=tripoly(U,i,j,k)
        assert c[-1]<0
        hi=1
        while not nonpositive_tail(c,5*hi):hi*=2
        lo=0
        while lo+1<hi:
            mid=(lo+hi)//2
            if nonpositive_tail(c,5*mid):hi=mid
            else:lo=mid
        if hi<best:best=hi;wit=j
    return best,wit

def invert(A):
    n=len(A);B=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        k=next((k for k in range(i,n) if B[k][i]),None)
        if k is None:return None
        B[i],B[k]=B[k],B[i];p=B[i][i];B[i]=[x/p for x in B[i]]
        for j in range(n):
            if i!=j:
                p=B[j][i];B[j]=[x-p*y for x,y in zip(B[j],B[i])]
    return [r[n:] for r in B]

def positive_definite(A):
    B=[[F(x) for x in row] for row in A]
    for i in range(len(A)):
        d=B[i][i]
        if d<=0:return False
        for j in range(i+1,len(A)):
            for k in range(i+1,len(A)):B[j][k]-=B[j][i]*B[i][k]/d
    return True

def direct_sets(K,Li, l,a,m):
    # Only diagonally separated pairs may be joined directly: adjacent ports would make a square.
    pairs=[(i,j) for i in range(5) for j in range(i+1,5) if (j-i)%5 in (2,3) and Li[i][j]<=-1]
    R=[[F(0) if i==j else None for j in range(5)] for i in range(5)]
    D=dmat(l,a)
    for i in range(5):
        for j in range(5):
            if i!=j:R[i][j]=F(2,3) if (i-j)%5 in (1,4) else F(1)
            if i!=j:R[i][j]-=F(D[i][j],m)
    # Resistance in the original network for an edge joining two boundary ports.
    def length(i,j):
        q=[K[t][i]-K[t][j] for t in range(5)]
        r=K[i][i]+K[j][j]-2*K[i][j]-sum(q[t]*R[t][u]*q[u] for t in range(5) for u in range(5))/2
        return m*(F(2,3)-r)
    pairs=[(i,j) for i,j in pairs if length(i,j) in (1,2)]
    for mask in range(1<<len(pairs)):
        edges=[e for b,e in enumerate(pairs) if mask>>b&1];deg=[sum(i in e for e in edges) for i in range(5)]
        if any(d>2 for d in deg):continue
        S=[[3-Li[i][i] if i==j else -Li[i][j]-int((min(i,j),max(i,j)) in edges) for j in range(5)] for i in range(5)]
        if any(S[i][j]<0 for i in range(5) for j in range(5)):continue
        if any(S[i][i]<F(2-deg[i],3) or ((S[i][i]==0)!=(deg[i]==2)) for i in range(5)):continue
        if any(S[i][j]*S[i][j]>S[i][i]*S[j][j] for i,j in combinations(range(5),2)):continue
        yield edges,S

def run():
    stats=Counter();tails=Counter();survivors=[]
    for l,a in profiles():
        stats['profiles']+=1
        P,U=numerator(l,a);bound,j=tail_bound(U);tails[bound]+=1
        # Girth >=5 -> 10 distinct vertices (pentagon and five exterior ports), 15 edges.
        for m in range(15,bound):
            stats['size']+=1
            # fixed ten labels and count of edges E=3n/2, even n>=10.
            if not any(E+sum(x-1 for x in l+a)<=m<=2*E-sum(2-x for x in l+a) for E in range(15,m+1,3)):continue
            stats['edge_budget']+=1
            s=5*m;den=5*peval(P,s)
            if den<=0:continue
            B=[[peval(U[i][j],s) for j in range(5)] for i in range(5)]
            if any(x<=0 for row in B for x in row):continue  # exterior is connected by 3-edge-connectivity
            if any(sum(row)!=den for row in B):raise AssertionError('row sum')
            if any(3*B[i][i]<den for i in range(5)):continue
            if any(B[i][k]*B[j][j]<B[i][j]*B[j][k] for i,j,k in product(range(5),repeat=3)):continue
            stats['inverse_m_matrix_triangle']+=1
            if not positive_definite(B):continue
            K=[[F(x,den) for x in row] for row in B];Li=invert(K)
            if Li is None or any(Li[i][i]>3 or any(Li[i][j]>0 for j in range(5) if j!=i) for i in range(5)):continue
            stats['grounded_response']+=1
            for edges,S in direct_sets(K,Li,l,a,m):
                stats['direct_sets']+=1
                survivors.append((l,a,m,edges,S))
    print('stats',dict(stats));print('tail bounds',sorted(tails.items()));print('survivors',len(survivors))
    by=defaultdict(list)
    for l,a,m,edges,S in survivors:by[l,a].append((m,len(edges)))
    for (l,a),v in by.items():
        print(''.join(map(str,l)),''.join(map(str,a)),len(v),min(m for m,e in v),max(m for m,e in v),sorted(Counter(e for m,e in v).items()))
    print('max m',max(x[2] for x in survivors))
    return survivors
if __name__=='__main__':run()
