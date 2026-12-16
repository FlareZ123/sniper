"""Exact rational arbitrary-gap pressure, including fixed-dictionary saturation."""
from fractions import Fraction as F
import math,random,itertools
import numpy as np
from scipy.optimize import minimize
from scipy.sparse.csgraph import connected_components
from scipy.sparse import csr_matrix
SCALE=10**9
def parts(w,anchor):
    v='b' if anchor=='a' else 'a'
    ss=w.split(anchor)
    assert len(ss)>=2 and all(all(c==v for c in s) for s in ss)
    return len(ss[0]),tuple(map(len,ss[1:-1])),len(ss[-1])
def matmul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]
def exact_kernel(B,H,saturation):
    """Finite geometric sum, or certified inverse with positive contraction vector."""
    n=len(B)
    if saturation=='inverse':
        a=[[F(int(i==j))-B[i][j] for j in range(n)]+H[i][:]+[F(1)] for i in range(n)]
        for j in range(n):
            k=next((k for k in range(j,n) if a[k][j]),None)
            if k is None:return None
            a[j],a[k]=a[k],a[j];v=a[j][j];a[j]=[z/v for z in a[j]]
            for i in range(n):
                if i!=j:
                    v=a[i][j]
                    if v:a[i]=[x-v*y for x,y in zip(a[i],a[j])]
        K=[row[n:2*n] for row in a];h=[row[-1] for row in a]
        if min(h)<=0 or min(map(min,K))<0:return None
        assert all(sum(x*y for x,y in zip(row,h))==hi-1 for row,hi in zip(B,h))
        BK=matmul(B,K)
        assert all(K[i][j]-BK[i][j]==H[i][j] for i in range(n) for j in range(n))
        return K
    K=[r[:] for r in H];Z=K
    for _ in range(saturation):
        Z=matmul(B,Z)
        K=[[x+y for x,y in zip(a,b)] for a,b in zip(K,Z)]
    return K
class GapLaw:
    def __init__(self,base,ws,marker,anchor='a'):
        self.anchor=anchor
        self.marker=marker if anchor=='a' else 0
        self.ws=ws;self.base=base
        self.bidx=[i for i,w in enumerate(base) if anchor in w]
        self.widx=[i for i,w in enumerate(ws) if anchor in w]
        self.words=[base[i] for i in self.bidx]+[ws[i] for i in self.widx]
        self.nb=len(self.bidx)
        self.parts=[parts(w,anchor) for w in self.words]
        self.n=1+max(max(l,r) for l,g,r in self.parts)
        self.k=max(2*self.n-1,1+max((max(g,default=0) for l,g,r in self.parts),default=0))
        self.l=np.array([l for l,g,r in self.parts])
        self.r=np.array([r for l,g,r in self.parts])
        self.G=np.array([[g.count(j) for j in range(self.k)] for l,g,r in self.parts],dtype=int)
        self.Hmap=np.zeros((self.n,self.n,self.k))
        for r,l in itertools.product(range(self.n),repeat=2):
            for j in range(r+l,self.k):
                if (self.marker and (j-r-l)%self.marker==0) or j==r+l:self.Hmap[r,l,j]=1
    def numerical(self,p,x):
        z=np.prod(np.power(p[None,:],self.G),axis=1)
        H=self.Hmap@p
        b=np.zeros((self.n,self.n));a=b.copy()
        np.add.at(b,(self.l[:self.nb],self.r[:self.nb]),z[:self.nb])
        np.add.at(a,(self.l[self.nb:],self.r[self.nb:]),z[self.nb:]*x[self.widx])
        B=H@b
        return H,B,H@a,z
    def exact(self,weights):
        assert min(weights)>=0 and sum(weights)>0
        p=[F(int(z),int(sum(weights))) for z in weights]
        n=self.n;H=[[sum(p[j] for j in range(r+l,len(p)) if j==r+l or self.marker and (j-r-l)%self.marker==0) for l in range(n)] for r in range(n)]
        Z=[math.prod(p[j] for j in g) for l,g,r in self.parts]
        B=[[F(0) for _ in range(n)] for _ in range(n)]
        for (l,g,r),z in zip(self.parts[:self.nb],Z[:self.nb]):
            for i in range(n):B[i][r]+=z*H[i][l]
        return H,B,Z
    def rank_rows(self,R,ntrial=20,saturation=0,seed=192655):
        rng=random.Random(seed)
        for t in range(ntrial):
            if t<7:
                p0=(t+2)/10
                weights=[max(1,int(10**6*p0*(1-p0)**j)) for j in range(self.k)]
            elif t%3==0:weights=[rng.randrange(1000),rng.randrange(1000)]+[rng.randrange(20) for _ in range(self.k-2)]
            else:weights=[rng.randrange(1,100) for _ in range(self.k)]
            if not any(weights):continue
            H,B,Z=self.exact(weights)
            K=exact_kernel(B,H,saturation)
            if K is None:continue
            us=[list(col) for col in zip(*K)]
            us.extend([[F(int(i==j)) for j in range(self.n)] for i in range(self.n)])
            for k,u in enumerate(us):
                if not any(u):continue
                v=[min(K[r][l]/u[r] for r in range(self.n) if u[r]) for l in range(self.n)]
                assert all(u[r]*v[l]<=K[r][l] for r in range(self.n) for l in range(self.n))
                values=[z*u[r]*v[l] for (l,g,r),z in zip(self.parts,Z)]
                budget=F(1) if saturation else 1-sum(values[:self.nb])
                assert budget>=0
                row=[0]*len(self.ws)
                for i,z in zip(self.widx,values[self.nb:]):row[i]=min(int(SCALE*z),int(SCALE*budget)+1)
                R.add(row,int(SCALE*budget),('rank-gap2',self.anchor,self.marker,saturation,tuple(weights),k))
    def propose(self,x,ntrial=18):
        x=np.asarray(x);rng=np.random.default_rng(81926)
        def spec(p):
            H,B,A,z=self.numerical(p,x)
            return max(abs(np.linalg.eigvals(B+A)),default=0.)
        ps=[]
        for p0 in (.15,.25,.35,.45,.55,.65,.75,.85,.95):
            p=p0*(1-p0)**np.arange(self.k);ps.append(p/p.sum())
        for _ in range(ntrial):
            ps.append(rng.dirichlet(np.ones(self.k)*(.6 if _%2 else 3.)))
        mass=np.r_[np.ones(self.nb),x[self.widx]]
        p=mass@self.G
        L=np.bincount(self.l,weights=mass,minlength=self.n)
        R=np.bincount(self.r,weights=mass,minlength=self.n)
        b=np.convolve(L,R)/max(1e-10,mass.sum())
        p[:len(b)]+=b;ps.append((p+0.001)/(p.sum()+0.001*self.k))
        scores=sorted([(float(spec(p)),i) for i,p in enumerate(ps)],reverse=True)
        for _,i in scores[:2]:
            p=ps[i];v=np.log(np.maximum(p,1e-10))
            def softmax(v):
                a=np.exp(v-max(v));return a/a.sum()
            result=minimize(lambda v:-spec(softmax(v)),v,method='L-BFGS-B',
                            bounds=[(-20,20)]*len(v),options={'maxiter':30})
            ps.append(softmax(result.x))
        best=None
        for p in ps:
            weights=[max(1,int(round(10**6*z))) for z in p]
            p=np.array(weights,dtype=float);p/=p.sum()
            H,B,A,z=self.numerical(p,x)
            if max(abs(np.linalg.eigvals(B+A)))<=1.00001:continue
            options=[('total',B+A)]
            if max(abs(np.linalg.eigvals(B)))<1-1e-7:
                options.append(('inverse',np.linalg.solve(np.eye(self.n)-B,A)))
            for mode,T in options:
                T=np.maximum(T,0)
                nc,lab=connected_components(csr_matrix(T>1e-12),directed=True,connection='strong')
                for t in range(nc):
                    S=np.flatnonzero(lab==t)
                    E=T[np.ix_(S,S)]
                    vals,vecs=np.linalg.eig(E)
                    k=np.argmax(vals.real)
                    if vals[k].real<=1.00001:continue
                    v=np.abs(vecs[:,k].real)
                    if min(v)<=1e-12:continue
                    q={int(i):max(1,int(round(10**6*vj/max(v)))) for i,vj in zip(S,v)}
                    rows=self.disjunction(weights,q,mode)
                    if rows is None:continue
                    slack=[(sum(a*x[i] for i,a in row.items())-rhs)/max(1,abs(rhs),max(row.values(),default=1)) for row,rhs,tag in rows]
                    if not slack or min(slack)<=1e-6:continue
                    value=min(slack)/(1+.15*len(rows))
                    if best is None or value>best[0]:best=(value,rows)
        return best
    def disjunction(self,weights,q,mode):
        H,B,Z=self.exact(weights)
        K=H if mode=='total' else exact_kernel(B,H,mode)
        if K is None:return None
        ans=[]
        for t in sorted(q):
            values=[z*K[t][l]*F(q.get(r,0),q[t]) for (l,g,r),z in zip(self.parts,Z)]
            budget=F(1)-sum(values[:self.nb]) if mode=='total' else F(1)
            if budget<0:continue
            rhs=int(SCALE*budget)
            row={i:min(int(SCALE*z),rhs+1) for i,z in zip(self.widx,values[self.nb:]) if z}
            ans.append((row,rhs,('gap-disjunction',self.anchor,self.marker,mode,tuple(weights),tuple(sorted(q.items())),t)))
        assert ans
        return ans
def best_disjunction(base,ws,marker,x):
    best=None
    for anchor in ('a','b'):
        if not any(anchor in w for w in base+ws):continue
        L=GapLaw(base,ws,marker,anchor)
        z=L.propose(x)
        if z is not None and (best is None or z[0]>best[0]):best=z
    return None if best is None else best[1]
