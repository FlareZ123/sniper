#!/usr/bin/env python3
# Exact independent finite central collision certificates. Python stdlib only.
from math import comb
from collections import defaultdict
from itertools import product
import sys, json
CERTS=[]

def factor(n):
    p=2
    while p*p<=n:
        if n%p==0:
            mod=1
            while n%p==0:n//=p;mod*=p
            yield p,mod
        p+=1
    if n>1:yield n,n

def dp(r,n):
    d=len(n);F=[[0]*d for _ in range(r+1)];F[0][0]=1
    for x,k in enumerate(n):
        for _ in range(k):
            for i in range(r,0,-1):
                for y,a in enumerate(F[i-1]):F[i][(y+x)%d]+=a
    return F

def isuniform(r,n):
    return len(set(dp(r,n)[r]))==1

def incidence(r,n):
    d=len(n);F=dp(r,n);I=[x for x,c in enumerate(n) if c]
    assert len(set(F[r]))==1 and sum(F[r])==comb(sum(n),r)
    D=[[0]*len(I) for _ in range(d)]
    for i,x in enumerate(I):
        E=F[0][:]
        for k in range(1,r):E=[F[k][y]-E[(y-x)%d] for y in range(d)]
        for y in range(d):D[y][i]=E[(y-x)%d]
    A=[[D[y][i]-D[0][i] for i in range(len(I))] for y in range(1,d)]
    return I,A

def diagonal(A,p,M):
    h,w=len(A),len(A[0]);Q=[[x%M for x in row] for row in A]
    R=[[int(i==j) for j in range(h)] for i in range(h)]
    C=[[int(i==j) for j in range(w)] for i in range(w)]
    def val(x):
        a=1
        while a<M and x%(p*a)==0:a*=p
        return a
    piv=[M]*w
    for k in range(min(h,w)):
        v,i,j=min((val(Q[i][j]),i,j) for i in range(k,h) for j in range(k,w))
        if v==M:break
        piv[k]=v;Q[k],Q[i]=Q[i],Q[k];R[k],R[i]=R[i],R[k]
        for row in Q+C:row[k],row[j]=row[j],row[k]
        u=pow(Q[k][k]//v,-1,M);Q[k]=[(x*u)%M for x in Q[k]];R[k]=[(x*u)%M for x in R[k]]
        for i in range(k+1,h):
            assert Q[i][k]%v==0;t=Q[i][k]//v
            Q[i]=[(a-t*b)%M for a,b in zip(Q[i],Q[k])];R[i]=[(a-t*b)%M for a,b in zip(R[i],R[k])]
        for j in range(k+1,w):
            assert Q[k][j]%v==0;t=Q[k][j]//v
            for row in Q+C:row[j]=(row[j]-t*row[k])%M
    assert all(Q[i][j]==(piv[j]%M if i==j else 0) for i in range(h) for j in range(w))
    return R,C,piv

def witness(r,n):
    d=len(n);N=comb(sum(n),r);assert N%d==0;K=N//d;I,A=incidence(r,n)
    moduli=[0,d];keys=[[n[x],n[x]*x%d] for x in I];blocks=[]
    for p,M in factor(K):
        R,C,piv=diagonal(A,p,M);blocks.append((M,R,C,piv))
        for j,v in enumerate(piv):
            if v>1:
                moduli.append(v)
                for i,key in enumerate(keys):key.append(C[i][j]%v)
    seen={};w=len(I);cur=[0]*len(moduli);prev=0;hit=None
    # Gray-code enumeration of all unions of full fibres. Equal signatures
    # yield two subsets whose difference is a collision after cancellation.
    for k in range(1<<w):
        g=k^(k>>1)
        if k:
            bit=g^prev;i=bit.bit_length()-1;s=1 if g&bit else -1
            cur=[(a+s*b)%M if M else a+s*b for a,b,M in zip(cur,keys[i],moduli)]
        sig=tuple(cur)
        if sig in seen:hit=(g,seen[sig]);break
        seen[sig]=g;prev=g
    assert hit is not None, (r,n,'no full-fibre collision')
    U,V=hit;wvec=[((U>>i)&1)-((V>>i)&1) for i in range(w)]
    a=sum(n[x] for x,s in zip(I,wvec) if s==1);b=sum(n[x] for x,s in zip(I,wvec) if s==-1)
    assert 0<a==b<=r and sum(n[x]*x*s for x,s in zip(I,wvec))%d==0
    # Verify a literal row combination for every primary exponent of K.
    # This check is independent of the correctness of the diagonalizer.
    lams=[]
    for M,R,C,piv in blocks:
        t=[sum(wvec[i]*C[i][j] for i in range(w))%M for j in range(w)]
        assert all(x%v==0 for x,v in zip(t,piv))
        z=[(t[i]//piv[i]) if i<w else 0 for i in range(len(A))]
        lam=[sum(z[i]*R[i][j] for i in range(len(A)))%M for j in range(len(A))]
        assert all((sum(lam[y]*A[y][i] for y in range(len(A)))-wvec[i])%M==0 for i in range(w))
        lams.append((M,lam))
    # CRT-combine the row coefficients; the final certificate uses K itself.
    lam=[sum(a[y]*(K//M)*pow(K//M,-1,M) for M,a in lams)%K for y in range(d-1)]
    assert all((sum(lam[y]*A[y][i] for y in range(d-1))-wvec[i])%K==0 for i in range(w))
    ww=[0]*d
    for x,s in zip(I,wvec):ww[x]=s
    CERTS.append({'r':r,'n':list(n),'w':ww,'lam':lam})
    return [I[i] for i,x in enumerate(wvec) if x==1],[I[i] for i,x in enumerate(wvec) if x==-1],a,k+1

def affine(n):
    p=len(n)
    return min(tuple(n[(u*x+b)%p] for x in range(p)) for u in range(1,p) for b in range(p))

def main(path):
    profiles=defaultdict(set);signed5=[]
    for l in open(path):
        r,p,*a=map(int,l.split());minus=a[:p];plus=a[p:]
        assert len(plus)==p and sum(a)==2*r
        if r==5:
            n=[0]*(2*p)
            for x in range(p):
                n[x+p*(x%2)]=plus[x];n[x+p*((x%2)^1)]=minus[x]
            signed5.append(n)
        else:profiles[r].add(affine([x+y for x,y in zip(minus,plus)]))
    cnt=0
    for n in signed5:
        for high in product(*(range(x+1) for x in n)):
            cnt+=1;lift=tuple(x-y for x,y in zip(n,high))+high
            if isuniform(5,lift):profiles[5].add(lift)
    assert cnt==4992
    assert {r:len(s) for r,s in profiles.items()}=={4:1,5:20,8:5,9:1,11:2}
    for r in sorted(profiles):
        for n in sorted(profiles[r]):
            U,V,a,steps=witness(r,n)
            print('r',r,'d',len(n),'profile',n,'collision',U,V,'size',a,'hashsteps',steps)
    print('PASS: all',sum(map(len,profiles.values())),'profiles')
if __name__=='__main__':
    main(sys.argv[1])
    if len(sys.argv)>2:
        with open(sys.argv[2],'w') as f:json.dump(CERTS,f,separators=(',',':'))
