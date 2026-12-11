"""Exact degree-four distance dependency elimination for I=6.
All polynomial identities are separately homogeneous in the four center pairs.
"""
from six_nonadj37 import A,M,U,V,xs,dot,certify
from alltopos37 import adjacent,one
from itertools import combinations
from functools import lru_cache
import sympy as s
from time import time
import argparse

CASES={'adj':adjacent(),'one':one()}

def geometry(case):
    a,b,E=case
    m=lambda i:i if i<4 else i+4
    E={tuple(sorted((m(i),m(j)))) for i,j in E}
    E|={tuple(sorted((i,4+i))) for i in range(4)}|{tuple(sorted((i,4+(i+1)%4))) for i in range(4)}|{tuple(sorted((4+i,4+(i+1)%4))) for i in range(4)}
    E.add((4+a,8))
    if b<4:E.add((4+b,9))
    N={i:sorted(j if i==k else k for k,j in E if i in (k,j)) for i in range(10)}
    dep=[]
    for i in [0,1,2,3,8,9]:
        if len(N[i])!=4:continue
        non=[p for p in combinations(N[i],2) if p not in E]
        assert len(non)==2 and len(set(non[0]+non[1]))==4,(i,N[i],non)
        dep.append((i,*non))
    return E,N,dep

def prop(E,dep):
    D={p:(p,0) for p in combinations(range(10),2) if p in E or p[1]<8}
    while True:
        changed=False
        for i,p,q in dep:
            if p in D and q not in D:D[q]=(D[p][0],D[p][1]^1);changed=True
            if q in D and p not in D:D[p]=(D[q][0],D[q][1]^1);changed=True
        if not changed:break
    return D

class System:
    def __init__(self,kind,num,p,mask):
        self.kind,self.num,self.p,self.mask=kind,num,p,mask
        self.case=CASES[kind][num];self.E,self.N,self.dep=geometry(self.case);self.D=prop(self.E,self.dep)
        self.var=[x for i,x in enumerate(xs) if not mask>>i&1] or [s.Symbol('dummy')]
        self.P=lambda f:s.Poly(f,*self.var,modulus=p)
        d=[];N=[]
        for i in range(4):
            x,y=(0,1) if mask>>i&1 else (1,xs[i]);d.append(self.P(x*x+y*y));N.append([self.P(v) for v in U[i]*(x*x-y*y)+2*V[i]*x*y])
        self.ds=d+[self.P(1)]*4;self.ms=M+A;self.ns=N+[[self.P(0)]*3 for i in range(4)]
        self.polys=[];self.keys=set()
    def pdot(self,a,b):return a[0]*b[0]+3*a[1]*b[1]+3*a[2]*b[2]
    @lru_cache(None)
    def dist(self,i,j):
        if i==j:return self.P(0)
        dm=self.ms[i]-self.ms[j];di,dj=self.ds[i],self.ds[j];Ni,Nj=self.ns[i],self.ns[j]
        return (dot(dm,dm)+(1200 if i<4 else 0)+(1200 if j<4 else 0))*di*dj+2*self.pdot(list(dm),Ni)*dj-2*self.pdot(list(dm),Nj)*di-2*self.pdot(Ni,Nj)
    def unit(self,i,j):return self.dist(i,j)-1600*self.ds[i]*self.ds[j]
    @lru_cache(None)
    def frac(self,pair):
        base,flip=self.D[pair]
        i,j=base
        if base in self.E:num,den=self.P(1),self.P(1)
        else:
            assert j<8
            num,den=self.dist(i,j),1600*self.ds[i]*self.ds[j]
        if flip:num,den=12*den-4*num,4*den-num
        return num,den
    def add(self,f,name):
        if f.is_zero:return
        key=tuple(f.monic().terms())
        if key in self.keys:return
        self.keys.add(key);self.polys.append((name,f))
    def init(self):
        for i,j in sorted(self.E):
            if j<4:self.add(self.unit(i,j),f'E{i}{j}')
        for i,p,q in self.dep:
            if p not in self.D or q not in self.D:continue
            a,b=self.frac(p);c,d=self.frac(q)
            self.add((4*b-a)*(4*d-c)-4*b*d,f'D{i}')
    @lru_cache(None)
    def row(self,h,i):
        # [2q-metric X_i, -q(X_i)+L_i, -1] * [Hx,Hy,Hz,1,q(H)]^T=0
        n,d=self.frac((i,h))
        r=self.ds[i];N=self.ns[i];M=self.ms[i]
        coords=[M[k]*r+N[k] for k in range(3)]
        norm=(dot(M,M)+(1200 if i<4 else 0))*r+2*self.pdot(list(M),N)
        return [2*d*coords[0],6*d*coords[1],6*d*coords[2],1600*n*r-d*norm,-d*r]
    @lru_cache(None)
    def det(self,mat):
        if not mat:return self.P(1)
        if len(mat)==1:return mat[0][0]
        return sum(((-1)**j)*v*self.det(tuple(tuple(row[:j]+row[j+1:]) for row in mat[1:])) for j,v in enumerate(mat[0]) if not v.is_zero)
    def determinant(self,rows):return self.det(tuple(tuple(r) for r in rows))
    @lru_cache(None)
    def cof(self,h,inds):
        rows=[self.row(h,i) for i in inds]
        return tuple((-1)**k*self.determinant([row[:k]+row[k+1:] for row in rows]) for k in range(5))
    def sphere(self,h,inds):
        z=self.cof(h,inds)
        return self.pdot(z[:3],z[:3])-z[3]*z[4]
    def distcof(self,h,inds,k,jnds):
        x,y=self.cof(h,inds),self.cof(k,jnds)
        v=[x[i]*y[3]-y[i]*x[3] for i in range(3)]
        return self.pdot(v,v)-1600*(x[3]*y[3])**2
    def anchor_sets(self,h,size):
        I=[i for i in range(8) if (i,h) in self.D]
        def cost(L):
            special=sum((i,h) not in self.E for i in L)
            return (sum(i<4 for i in L)+2*special,special,L)
        return sorted(combinations(I,size),key=cost)
    def linear(self,limit=4):
        for h in (8,9):
            for I in self.anchor_sets(h,5)[:limit]:
                self.add(self.determinant([self.row(h,i) for i in I]),f'L{h}'+''.join(map(str,I)))
    def spheres(self,limit=2):
        for h in (8,9):
            for I in self.anchor_sets(h,4)[:limit]:self.add(self.sphere(h,I),f'S{h}'+''.join(map(str,I)))
    def joint(self):
        I,J=self.anchor_sets(8,4),self.anchor_sets(9,4)
        if I and J:self.add(self.distcof(8,I[0],9,J[0]),'J')
    def gb(self):
        fs=[f for _,f in self.polys]
        G=s.groebner(fs,*self.var,modulus=self.p,order='grevlex')
        return G.contains(s.Integer(1)),G

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('kind',choices=CASES);ap.add_argument('num',type=int);ap.add_argument('p',type=int);ap.add_argument('--mask',type=int,default=0);ap.add_argument('--linear',type=int,default=4);ap.add_argument('--sphere',type=int,default=2);ap.add_argument('--joint',action='store_true');ap.add_argument('--cert',action='store_true');ap.add_argument('--all-masks',action='store_true');args=ap.parse_args()
    for mask in (range(16) if args.all_masks else [args.mask]):
        t=time();S=System(args.kind,args.num,args.p,mask);S.init();S.linear(args.linear);S.spheres(args.sphere)
        if args.joint:S.joint()
        print('built',mask,[(n,f.total_degree(),len(f.terms())) for n,f in S.polys],round(time()-t,2),flush=True)
        if args.cert:
            nn,terms,_=certify(args.p,len(S.var),[f.as_dict() for _,f in S.polys],[S.P(1).as_dict()]);print('cert',mask,nn,terms,round(time()-t,2),flush=True)
        else:
            ok,G=S.gb();print('gb',mask,ok,len(G),round(time()-t,2),flush=True)
            if not ok and len(G)<10:print(G,flush=True)
