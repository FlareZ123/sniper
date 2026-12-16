#!/usr/bin/env python3
"""Cyclic C25 double+single unit-separated mixed C50 profile census.
Generate all signed moment-compatible arrays by exact prefix/MITM and
then test exact uniformity and C16 first-incidence feasibility.
"""
import numpy as np,itertools as I,math,collections,subprocess,tempfile
from pathlib import Path
from central39_c25_agent52 import affine,null,comps,vectors,ST
R=39;N=math.comb(78,39)
E=(0,0,1)
LOW=((3,3,3,3,3),(6,7,6,6,6),(7,6,6,6,6),(8,5,6,6,6))
MUL=[m for s in range(5) for m in comps(s,10)];idx={m:i for i,m in enumerate(MUL)};L=len(MUL);zero=0
bydeg=[[i for i,m in enumerate(MUL) if sum(m)==d] for d in range(5)]
pairs=[(i,j,idx[tuple(a+b for a,b in zip(MUL[i],MUL[j]))]) for d in range(5) for e in range(5-d) for i in bydeg[d] for j in bydeg[e]]
I0,J0,K0=map(np.array,zip(*pairs))
def mul(a,b):
    c=np.zeros(L,dtype=np.int64);np.add.at(c,K0,a[I0]*b[J0]);return c%5
Q=np.zeros((5,10,L),dtype=np.int64)
for k in range(1,5):
    for a in range(10):
        for j in range(1,k+1):
            m=[0]*10;m[a]=j;Q[k,a,idx[tuple(m)]]=((-1)**(j-1)*math.factorial(j-1)*ST[k][j])%5
D=(Q[:,5:]-Q[:,:5])%5
def data(n,b):
    v=tuple(n-b)+tuple(b);B=np.zeros((5,L,5),dtype=np.int64)
    for i,m in enumerate(MUL):
        if any(x>y for x,y in zip(m,v)):continue
        j=sum(m);F=np.zeros((R-j+1,25),dtype=np.int64);F[0,0]=1
        for a,c in enumerate(v):
            for _ in range(c-m[a]):F[1:]=(F[1:]+(1 if a<5 else -1)*np.roll(F[:-1],a%5,axis=1))%5
        X=(np.roll(F[-1],sum((a%5)*c for a,c in enumerate(m)))*(-1)**sum(m[5:])).reshape(5,5)
        for k in range(5):B[k,i]=(np.arange(5)**k@X)%5
    return B,[(D[k]@B[0]).T%5 for k in range(5)]

def records(b,stream):
    nfull=np.array([3+E.count(i) for i in range(25)])
    n=nfull.reshape(5,5).sum(axis=0)
    nT=np.array([[sum(int(nfull[a+5*h])*h**k for h in range(5))%5 for a in range(5)] for k in range(5)])
    fixed=np.array([nT[k]@Q[k,:5]%5 for k in range(5)])
    B,M=data(n,b);t1,K1=affine(M[1],-B[1,zero]-fixed[1]@B[0],5)
    assert t1 is not None
    T1=(t1+vectors(len(K1))@K1)%5;Z2=vectors(len(null(M[2],5)))@null(M[2],5)%5
    prefix=[]
    for a in range(5):
        arr=[]
        for c in comps(int(b[a]),5):
            if any(c[h]>nfull[a+5*h] for h in range(5)):continue
            t=tuple(sum(c[h]*h**k for h in range(5))%5 for k in range(1,5));arr.append(t)
        prefix.append([set(t[:k] for t in arr) for k in range(5)])
    T1=[t for t in T1 if all((t[a],) in prefix[a][1] for a in range(5))]
    stats=collections.Counter()
    Q22=np.array([[3*mul(a,b)@B[0] for b in D[2]] for a in D[2]])%5
    print(*E,*b,file=stream)
    for t in T1:
        A=(fixed[1]+t@D[1])%5;A2=mul(A,A);A3=mul(A2,A);A4=mul(A3,A)
        b2=(A2@B[0]+2*A@B[1]+B[2,zero]+fixed[2]@B[0])%5
        t2,_=affine(M[2],-b2,5)
        if t2 is None:continue
        T2=(t2+Z2)%5
        T2=np.array([u for u in T2 if all((t[a],u[a]) in prefix[a][2] for a in range(5))],dtype=np.int64).reshape(-1,5)
        if not len(T2):continue
        b3=(A3@B[0]+3*A2@B[1]+3*A@B[2]+B[3,zero]+fixed[3]@B[0]+3*(mul(A,fixed[2])@B[0]+fixed[2]@B[1]))%5
        b4=(A4@B[0]+4*A3@B[1]+6*A2@B[2]+4*A@B[3]+B[4,zero]+fixed[4]@B[0]+4*(mul(A,fixed[3])@B[0]+fixed[3]@B[1])+3*mul(fixed[2],fixed[2])@B[0]+6*(mul(A2,fixed[2])@B[0]+2*mul(A,fixed[2])@B[1]+fixed[2]@B[2]))%5
        C32=np.array([3*(mul(A,x)@B[0]+x@B[1]) for x in D[2]]).T%5
        C43=np.array([4*(mul(A,x)@B[0]+x@B[1]) for x in D[3]]).T%5
        C42=np.array([6*(mul(A2,x)@B[0]+2*mul(A,x)@B[1]+x@B[2]+mul(fixed[2],x)@B[0]) for x in D[2]]).T%5
        A34=np.block([[M[3],np.zeros((5,5),dtype=np.int64)],[C43,M[4]]]);J=null(A34.T,5)
        rhs3=(-b3-T2@C32.T)%5;rhs4=(-b4-T2@C42.T-np.einsum('ia,aby,ib->iy',T2,Q22,T2))%5
        rhs=np.concatenate([rhs3,rhs4],axis=1);mask=np.all(rhs@J.T%5==0,axis=1)
        stats['records']+=int(mask.sum())
        if np.any(mask):
            print(1,*t,*A34.reshape(-1),int(mask.sum()),file=stream)
            for u,v in zip(T2[mask],rhs[mask]):print(*u,*v,file=stream)
    print(0,file=stream)
    return stats['records']

def check():
    here=Path(__file__).parent
    expected=[(3125,17,1,1,1,1,1),(390625,20640090,211396,8214,6877,6875,19),(390625,21307785,218426,8305,6883,6875,19),(78125,3458776,35998,2085,1876,1875,10)]
    allpass=[]
    with tempfile.TemporaryDirectory() as d:
        search=Path(d)/'search';exact=Path(d)/'exact'
        for name,exe in [('central39_c50_unit_search_agent52.cpp',search),('central39_c50_unit_exact_agent52.cpp',exact)]:
            subprocess.run(['g++','-O3','-std=c++17',str(here/name),'-o',str(exe)],check=True)
        for b,ex in zip(LOW,expected):
            path=Path(d)/'records'
            with open(path,'w') as f:assert records(np.array(b),f)==ex[0]
            with open(path) as f:p=subprocess.run([str(search)],stdin=f,text=True,capture_output=True,check=True)
            st=tuple(int(x) for x in p.stderr.split() if x.isdigit());assert st==ex[:5],st
            p2=subprocess.run([str(exact)],input=p.stdout,text=True,capture_output=True,check=True)
            st2=tuple(int(x) for x in p2.stderr.split() if x.isdigit());assert st2==(ex[4],ex[5],ex[6]),st2
            allpass.extend(tuple(map(int,x.split())) for x in p2.stdout.splitlines())
            print(b,st,st2,flush=True)
    assert len(set(allpass))==len(allpass)==49
    for b in sorted(allpass):print(*b)
    print('PASS: 49 C16-first-lift compatible signed arrays')
if __name__=='__main__':check()
