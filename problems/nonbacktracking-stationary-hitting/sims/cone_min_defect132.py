#!/usr/bin/env python3
"""All-order two-degree cone screen at prescribed minimum F deficiency.
Usage: g++ -O3 -std=c++17 cone_min_column132.cpp -o /tmp/cone132
       python3 cone_min_defect132.py /tmp/cone132 13
Only Python's standard library. D<=23 is a previously proved input.
"""
from fractions import Fraction as Q
from itertools import product
from collections import Counter, defaultdict
from functools import lru_cache
import subprocess,sys
def profiles(r):
    # L,N: low/high sizes, m,n: high->low/low->high missing counts,
    # f,g: high/low internal complement degrees
    for m in range(2,r):
        f=r-m
        for g in range(1,2*m-2):
            A=2*m-g-2
            C=m*(m-1)
            Lmax=max(m*m,1+m*g+f*r)
            for L in range(max(m+1,g+2,C//A+1),Lmax+1):
                u=L-1-g
                D=A*L-C
                R=(f+1)*u+L-m+1
                num=L*R
                if num%D: continue
                N=num//D
                if N*m%L:continue
                n=N*m//L
                if N<=f+1 or n<=0 or n>=N or n+g<=r:continue
                a,b=N-n,L-m
                v=N-1-f
                k,l=a+u,b+v
                s=L+N
                assert (a+1)*(b+1)==u*v and n*L==m*N
                assert s-1-l==r and s-1-k==n+g
                if L*u%2 or N*v%2:continue
                if k<2 or l<=k:continue
                if N-1>f+f*(f-1)+m*(n-1): continue
                if L>m+f*m+m*g: continue
                if L-1>g+g*(g-1)+n*(m-1):continue
                if N>n+g*n+n*f:continue
                yield (s,k,l,L,N,m,n,g,f)
def scalars(p,j):
    s,k,l,L,N,m,n,g,f=p
    K=Q(k*L+l*N,s); t=Q(1,s); q=[Q(1,k+1),Q(1,l+1)]; h=2*t/(K+2)
    C=[[1/(1-x-y)for y in q]for x in q]; G=[1/(1-t-x)for x in q]
    P=[[L-1-g,N-n],[L-m,N-1-f]];F=[[g,n],[m,f]]
    U=[[(1-2*t)*(t-h/2)+(x-t)*(y-t)for y in q]for x in q]
    D=[(1-t-x)*(x+t-h)for x in q]
    B=[G[i]+sum(P[i][a]*C[i][a]for a in range(2))for i in range(2)]
    z=[(1-2*t)*(q[j]-h/2)*G[i]-(q[j]-t)/(q[i]*(K+1)) for i in range(2)]
    a,b=P[0][1],P[1][0];det=(G[0]+a*C[0][1])*(G[1]+b*C[0][1])-a*b*C[0][1]**2
    S=[[ (G[1]+b*C[0][1])/det,a*C[0][1]/det], [b*C[0][1]/det,(G[0]+a*C[0][1])/det]]
    Ns=[L,N]; sizes=F[j]
    target=[Ns[i]*U[i][j]+(D[j]-U[j][j] if i==j else 0)-S[j][i]for i in range(2)]
    return C,B,z,target,F,Ns,sizes

def mod(a,p):
    return a.numerator*pow(a.denominator,-1,p)%p

def solve(A,b):
    A=[row[:]+[x]for row,x in zip(A,b)];n=len(b)
    for j in range(n):
        i=next(i for i in range(j,n)if A[i][j]);A[i],A[j]=A[j],A[i]
        for k in range(j+1,n):
            if not A[k][j]:continue
            v=A[k][j]/A[j][j]
            for u in range(j+1,n+1):A[k][u]-=v*A[j][u]
            A[k][j]=0
    x=[Q(0)]*n
    for i in range(n-1,-1,-1):x[i]=(A[i][-1]-sum(A[i][j]*x[j]for j in range(i+1,n)))/A[i][i]
    return x

def intervals(p,j):
    C,B,C0,T,F,N,sizes=scalars(p,j)
    lo=[[max(0,F[a][b]-N[b]+sizes[b]) for b in range(2)]for a in range(2)]
    hi=[[min(F[a][b]-(b==j),sizes[b]-(a==b))for b in range(2)]for a in range(2)]
    if min(C0)<0:return None,lo,hi
    if min(T)<0:return [],lo,hi
    Lam=[B[i]+C[i][i]for i in range(2)]
    C1=[C0[i]+sum(C[i][a]*T[a]for a in range(2))for i in range(2)]
    L=[Q(0)]*2;U=[C1[i]/Lam[i]for i in range(2)]
    for _ in range(8):
        L=[max(L[i],T[i]-(sizes[i]-1)*U[i],(C1[i]-sum(C[i][a]*min(hi[i][a]*U[a],T[a])for a in range(2)))/Lam[i])for i in range(2)]
        U=[min(U[i],T[i]-(sizes[i]-1)*L[i],(C1[i]-sum(C[i][a]*lo[i][a]*L[a]for a in range(2)))/Lam[i])for i in range(2)]
        if any(L[i]>U[i]or T[i]<sizes[i]*L[i]or T[i]>sizes[i]*U[i]for i in range(2)):return [],lo,hi
    R=[sizes[i]*C1[i]-Lam[i]*T[i]for i in range(2)]
    for i in range(2):
        if not sum(C[i][a]*lo[a][i]*T[a]for a in range(2))<=R[i]<=sum(C[i][a]*hi[a][i]*T[a]for a in range(2)):return [],lo,hi
    if j==0:return None,lo,hi
    e0=range((sizes[0]*lo[0][0]+1)//2,sizes[0]*hi[0][0]//2+1)
    e1=range((sizes[1]*lo[1][1]+1)//2,sizes[1]*hi[1][1]//2+1)
    e01=range(max(sizes[0]*lo[0][1],sizes[1]*lo[1][0]),min(sizes[0]*hi[0][1],sizes[1]*hi[1][0])+1)
    E=[]
    for a,b,c in product(e0,e1,e01):
        Z=[[2*a,c],[c,2*b]]
        if all(sum(C[i][j]*Z[i][j]*L[j]for j in range(2))<=R[i]<=sum(C[i][j]*Z[i][j]*U[j]for j in range(2))for i in range(2)):E.append((a,b,c))
    return E,lo,hi

def val(x,p):
 if not x:return 10**9
 a,b=x.numerator,x.denominator;r=0
 while a%p==0:r+=1;a//=p
 while b%p==0:r-=1;b//=p
 return r
@lru_cache(None)
def factors(n):
 n=abs(n);ps=set()
 if n<=1:return ps
 p=2
 while p*p<=n:
  if n%p==0:
   ps.add(p)
   while n%p==0:n//=p
  p=3 if p==2 else p+2
 if n>1:ps.add(n)
 return ps

def pdata(p):
 s,k,l,L,N,m,n,g,f=p;t=Q(1,s);M=Q((k+1)*L+(l+1)*N,s);q=[Q(1,k+1),Q(1,l+1)];h=2*t/(M+1)
 U=[[(1-2*t)*(t-h/2)+(x-t)*(y-t)for y in q]for x in q];D=[(1-t-x)*(x+t-h)for x in q]
 C,B,_,_,_,_,_=scalars(p,1)
 S=[Q(1,1)/(1-t-x)for x in q];a=N-n;b=L-m;det=(S[0]+a*C[0][1])*(S[1]+b*C[0][1])-a*b*C[0][1]**2
 Qdiag=[(S[1]+b*C[0][1])/det,(S[0]+a*C[0][1])/det]
 return C,B,U,D,Qdiag,[g,f]

def pole_conditions(p):
 C,B,U,D,Qdiag,F=pdata(p)
 primes=set().union(*(factors(x.denominator)for x in B))
 for prime in primes:
  v=lambda x:val(x,prime)
  for i in [0,1]:
   j=1-i;t=-v(B[j]);u=v(U[j][j]);e=2*t-u
   if t<=0 or u>=t or min(v(x)for row in C for x in row)<0 or v(B[i])<0 or v(C[i][i])!=0:continue
   if e<=max(0,-v(D[i]),-v(U[i][i]),-v(Qdiag[i])):continue
   lam=-(B[i]+C[i][i])/C[i][i]
   beta=lam.numerator*pow(lam.denominator,-1,prime)%prime
   yield i,prime,beta,F[i],e

def rank(A,p):
 A=[r[:]for r in A];n=len(A[0]);i=0
 for j in range(n):
  k=next((k for k in range(i,len(A))if A[k][j]%p),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=pow(A[i][j]%p,-1,p)
  for k in range(i+1,len(A)):
   w=A[k][j]*v%p
   if w:A[k]=[(x-w*y)%p for x,y in zip(A[k],A[i])]
  i+=1
 return i

def graph_reps(binary,n):
    out=defaultdict(list)
    for line in subprocess.check_output([binary,'--graphs',str(n)],text=True).splitlines():
        k,mask=map(int,line.split());out[k].append(mask)
    assert [len(out[k])for k in range(1,n+1)]==[1,2,4,11,34,156,1044][:n]
    return out

def decode(n,mask):
    A=[[0]*n for _ in range(n)]
    for j in range(1,n):
        for i in range(j):A[i][j]=A[j][i]=mask>>(j*(j-1)//2+i)&1
    return A

def make_support_gate(graphs):
    @lru_cache(None)
    def impossible(p,beta,f):
        if f>max(graphs):return False
        for n in range(1,f+1):
            for mask in graphs[n]:
                A=decode(n,mask)
                A=[[A[i][j]-beta*(i==j)for j in range(n)]for i in range(n)]+[[1]*n]
                if rank(A,p)<n:return False
        return True
    return impossible

def exact(p,rows):
    C,B,z,target,F,Ns,sizes=scalars(p,1);m,f=sizes;r=m+f;types=[0]*m+[1]*f
    assert len(rows)==r
    A=[[B[a]if i==j else -C[a][b] for j,b in enumerate(types)]for i,a in enumerate(types)]
    for j in range(1,r):
        for i in range(j):
            if rows[j]>>i&1:A[i][j]=A[j][i]=0
    x=solve(A,[z[a]for a in types])
    return [sum(x[:m]),sum(x[m:])]==target

def residual(binary,ps):
    inputs=[]
    for cid,p in enumerate(ps):
        C,B,z,target,F,Ns,sizes=scalars(p,1);E,lo,hi=intervals(p,1)
        assert E is not None and E
        scal=B+sum(C,[])+z+target;prime=1000000007;assert all(x.denominator%prime for x in scal)
        inputs.append(' '.join(map(str,[cid,sum(sizes),sizes[0],prime]+sum(lo,[])+sum(hi,[])+[mod(x,prime)for x in scal]+[len(E)]+[v for a in E for v in a])))
    if not ps:return [],[]
    cmd=subprocess.run([binary],input='\n'.join(inputs)+'\n',text=True,stdout=subprocess.PIPE,check=True)
    seen=set();fallback=Counter();surv=[];counts=[]
    for line in cmd.stdout.splitlines():
        tag,*v=line.split();cid,*vals=map(int,v);p=ps[cid]
        if tag=='fallback':
            fallback[cid]+=1
            if exact(p,vals):surv.append((p,vals))
        elif tag=='count':
            assert cid not in seen;seen.add(cid);assert fallback[cid]==sum(vals[1:]);counts.append((p,vals));print('column',p,vals,flush=True)
        else:raise AssertionError(line)
    assert len(seen)==len(ps)
    return surv,counts

def main(binary,R):
    assert 3<=R<=13
    impossible=make_support_gate(graph_reps(binary,7));rem=[];summary=[]
    for r in range(3,R+1):
        counts=[0]*5
        for p in profiles(r):
            counts[0]+=1
            if p[1]==2 or p[0]-1-p[1]<=23:continue
            counts[1]+=1
            if intervals(p,0)[0]==[]:continue
            counts[2]+=1
            if intervals(p,1)[0]==[]:continue
            counts[3]+=1
            hit=next((x for x in pole_conditions(p) if impossible(x[1],x[2],x[3])),None)
            if hit is not None:
                print('pole',p,hit,flush=True);continue
            counts[4]+=1;rem.append(p)
        summary.append(counts);print('r',r,'counts',counts,flush=True)
    surv,columns=residual(binary,rem)
    print('Exact survivors:',surv,flush=True)
    assert not surv
    if R==13:
        assert rem==[(66,32,54,8,58,4,29,4,7),(44,10,32,8,36,6,27,6,5),(30,5,17,10,20,8,16,8,4)]
        assert [v for p,v in columns]==[[7299,0,0],[903548,0,0],[5084334,0,0]]
    return summary

if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 13)
