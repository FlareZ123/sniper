"""Necessary anchor-distance equations for every I=7 unsplit type.
No division over finite fields by any polynomial; chart equations are homogeneous
identities obtained by clearing genuine nonzero real denominators.
"""
from itertools import combinations
from collections import defaultdict
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from cert_gb import certify
import json,sys,time
from inner_census6 import edge

M=[(-10,0,0),(0,20,10),(10,0,0),(0,-20,10),(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
U=[(0,0,0)]*4+[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
V=[(0,0,0)]*4+[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
def geometry(E,k=3):
    E=set(map(tuple,E));A=[set() for _ in range(8+k)]
    for i,j in E:A[i].add(j);A[j].add(i)
    dep=[]
    for v in range(4,8+k):
        if len(A[v])==4:
            pairs=[e for e in combinations(sorted(A[v]),2) if e not in E]
            assert len(pairs)==2 and len(set(sum(pairs,())))==4
            dep.append((v,*pairs))
    D={e:(e,0) for e in combinations(range(8+k),2) if e[1]<8 or e in E}
    while True:
        n=len(D)
        for v,a,b in dep:
            if a in D and b not in D:D[b]=D[a][0],D[a][1]^1
            if b in D and a not in D:D[a]=D[b][0],D[b][1]^1
        if len(D)==n:break
    return E,A,dep,D

class System:
 def __init__(self,E,p,mask,k=3):
    self.E,self.A,self.dep,self.D=geometry(E,k);self.k=k
    R,*t=ring('t0,t1,t2,t3',GF(p),'grevlex');self.R=R;self.p=p
    self.d=[R.one]*4;self.N=[(R.zero,)*3]*4
    for i in range(4):
        x,y=(R.zero,R.one) if mask>>i&1 else (R.one,t[i]);self.d.append(x*x+y*y)
        self.N.append(tuple(U[i+4][j]*(x*x-y*y)+2*V[i+4][j]*x*y for j in range(3)))
    self.fs=[];self.keys=set()
 def dot(self,a,b):return sum(c*x*y for c,x,y in zip((1,3,3),a,b))
 @lru_cache(None)
 def dist(self,i,j):
    if i==j:return self.R.zero
    di,dj=self.d[i],self.d[j];Ni,Nj=self.N[i],self.N[j];w=[a-b for a,b in zip(M[i],M[j])]
    return (self.dot(w,w)+1200*((i>=4)+(j>=4)))*di*dj+2*self.dot(w,Ni)*dj-2*self.dot(w,Nj)*di-2*self.dot(Ni,Nj)
 @lru_cache(None)
 def frac(self,pair):
    a,f=self.D[pair];i,j=a
    if a in self.E:n,d=self.R.one,self.R.one
    else:n,d=self.dist(i,j),1600*self.d[i]*self.d[j]
    if f:n,d=12*d-4*n,4*d-n
    return n,d
 def add(self,f,name):
    f=self.R(f)
    if not f:return
    f=f.monic()
    if f not in self.keys:self.keys.add(f);self.fs.append((name,f))
 @lru_cache(None)
 def det(self,mat):
    if not mat:return self.R.one
    if len(mat)==1:return mat[0][0]
    return sum(((-1)**j)*v*self.det(tuple(tuple(row[:j]+row[j+1:]) for row in mat[1:])) for j,v in enumerate(mat[0]) if v)
 @lru_cache(None)
 def row(self,h,i):
    n,d=self.frac((i,h));r=self.d[i];N=self.N[i];m=M[i]
    X=[m[j]*r+N[j] for j in range(3)]
    norm=(self.dot(m,m)+1200*(i>=4))*r+2*self.dot(m,N)
    return tuple([2*d*X[0],6*d*X[1],6*d*X[2],1600*n*r-d*norm,-d*r])
 @lru_cache(None)
 def cof(self,h,inds):
    rows=[self.row(h,i) for i in inds]
    return tuple((-1)**j*self.det(tuple(row[:j]+row[j+1:] for row in rows)) for j in range(5))
 def init(self,lin=3,sphere=3,joint=1):
    for i,j in sorted(self.E):
        if 4<=i<j<8:self.add(self.dist(i,j)-1600*self.d[i]*self.d[j],f'E{i}{j}')
    for v,a,b in self.dep:
        if a in self.D and b in self.D:
            n,d=self.frac(a);m,e=self.frac(b);self.add((4*d-n)*(4*e-m)-4*d*e,f'D{v}')
    A={}
    for h in range(8,8+self.k):
        I=[i for i in range(8) if (i,h) in self.D]
        cost=lambda L:(sum(i>=4 for i in L)+2*sum((i,h) not in self.E for i in L),L)
        L4=sorted(combinations(I,4),key=cost);L5=sorted(combinations(I,5),key=cost);A[h]=L4
        for L in L5[:lin]:self.add(self.det(tuple(self.row(h,i) for i in L)),f'L{h}{L}')
        for L in L4[:sphere]:
            c=self.cof(h,L);self.add(self.dot(c[:3],c[:3])-c[3]*c[4],f'S{h}{L}')
    if joint:
        for h,k in combinations(range(8,8+self.k),2):
            if (h,k) not in self.D or not A[h] or not A[k]:continue
            n,d=self.frac((h,k))
            for I,J in zip(A[h][:joint],A[k][:joint]):
                x,y=self.cof(h,I),self.cof(k,J);v=[x[i]*y[3]-y[i]*x[3] for i in range(3)]
                self.add(d*self.dot(v,v)-1600*n*(x[3]*y[3])**2,f'J{h}{k}{I}{J}')
 def gb(self):
    if not self.fs:return False
    try:
        n,t,_=certify(self.p,4,[{e:int(c)%self.p for e,c in f.items()} for _,f in self.fs],[{(0,)*4:1}]);return (n,t)
    except AssertionError as e:
        if 'goal not proved' in str(e):return False
        raise

if __name__=='__main__':
    G=json.load(open('inner_census6_k3.json'));a=int(sys.argv[1]);cases=[int(sys.argv[2])] if len(sys.argv)>2 and sys.argv[2]!='all' else range(len(G[a]));primes=[int(p) for p in sys.argv[3:]] or [7,11,13,17,19]
    for j in cases:
        print('CASE',a,j,flush=True)
        for p in primes:
            T=time.time();s=System(G[a][j],p,0);s.init();print('prime',p,'equations',[(n,len(f)) for n,f in s.fs],flush=True)
            v=s.gb();print('affine',v,'time',round(time.time()-T,3),flush=True)
            if not v:continue
            counts=[v]
            for mask in range(1,16):
                s=System(G[a][j],p,mask);s.init();v=s.gb()
                if not v:break
                counts.append(v)
            if len(counts)==16:
                print('FULLPASS',a,j,p,sum(x[0] for x in counts),sum(x[1] for x in counts),flush=True);break
            else:print('chart failed',mask,flush=True)
