#!/usr/bin/env python3
# Exact rational diagnostic for the zero-z Jacobi proof (not a finite proof of the theorem).
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb

def det(A):
    n=len(A); A=[list(map(F,row)) for row in A]; d=F(1)
    for i in range(n):
        p=next((k for k in range(i,n) if A[k][i]),None)
        if p is None: return F(0)
        if p!=i:A[i],A[p]=A[p],A[i];d=-d
        q=A[i][i];d*=q
        for k in range(i+1,n):
            v=A[k][i]/q
            for j in range(i+1,n):A[k][j]-=v*A[i][j]
    return d

def moments(c,N):
    f=[[F(1)]]
    for n in range(1,N+1):
        p=[F(0)]*(n+2)
        for k in range(n,-1,-1):
            p[k]=(f[-1][k-1] if k else 0)+(c+k+1)*p[k+1]
        f.append(p[:-1])
    return f

def truncdet(A):
    r=len(A);out=[F(0)]*3
    for p in permutations(range(r)):
        sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r)); v=[F(1),F(0),F(0)]
        for i,j in enumerate(p):v=[sum(v[k]*A[i][j][d-k] for k in range(d+1)) for d in range(3)]
        for d in range(3):out[d]+=sign*v[d]
    return out

def low(p):return (p+[F(0)]*3)[:3]

def check(c):
    eta=1/(c+1);theta=eta/(c+2);nu=1/(c+2)
    f=moments(c,20);m=[p[0] for p in f]
    for n in range(1,len(f)):
        assert low(f[n])[1:]==[eta*m[n],theta*m[n]-nu*m[n-1]]
    cases=0
    for r in range(1,6):
        C=r*theta+comb(r,2)*eta**2
        for js in combinations(range(8),r):
            H=[[low(f[i+j]) for j in js] for i in range(r)]
            d=truncdet(H);assert min(d)>=0,(c,r,js,d);cases+=1
            if js[0]!=0 or r==1:continue
            R=r-1;A=[[m[i+j-1] for j in js[1:]] for i in range(1,r)]
            v=[m[j-1] for j in js[1:]];u=[m[i-1] for i in range(1,r)]
            P=det([v]+A[1:]);Q=det([[u[i]]+A[i][1:] for i in range(R)]) if js[1]==1 else 0
            T=-det([[0]+v]+[[u[i]]+A[i] for i in range(R)])
            H=[]
            for i in range(1,r):
                row=[]
                for j in js[1:]:
                    p=low(f[i+j-1]);a=low(f[i-1]);b=low(f[j-1]);p[1]-=a[0]*b[0];p[2]-=a[1]*b[0]+a[0]*b[1];row.append(p)
                H.append(row)
            ds=truncdet(H);assert min(ds)>=0
            assert ds[2]==(R*theta+comb(R,2)*eta**2)*det(A)+theta*P+eta*Q-eta*(R+1)*T
            cases+=1
    w=[F(1)];t=[F(0)];d=[F(0)];S=[F(1)]
    for j in range(1,41):
        w.append(w[-1]*(c+2*j-1)/(c+2*j));t.append(1/w[-1]-1);d.append(j-c*t[-1]);S.append(S[-1]+w[-1])
        assert S[-1]==(2*j+c+1)*w[-1]-c
    for R in range(1,41):
        C=R*theta+comb(R,2)*eta**2;V=[]
        for k in range(R+1):V.append(sum(w[j]*(C+theta*d[j]-eta*(R+1)*t[j]) for j in range(k+1)))
        assert min(V)>=0
        for h in range(R):
            for l in range(h+1,R+1):
                assert V[l]-V[h]+eta*((l+1)*S[h]-(h+1)*S[l])>=0
                D=(c+R)/(c+1)**2
                g=(C+c*D-nu*(c+h))*(t[l]-t[h])+(l-h)*(nu*(1+t[h])-D)
                assert g>=0
    return cases

if __name__=='__main__':
    print('exact determinant/band cases:',sum(check(c) for c in map(F,['0','1/3','1','2','10','100'])))
