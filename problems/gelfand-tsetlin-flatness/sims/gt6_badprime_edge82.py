"""Exact local S6 edge-kernel certificate. Python 3 + NumPy; no float ranks."""
import itertools as it
import numpy as np
import sys
P=list(it.permutations(range(6))); N=len(P); idx={g:i for i,g in enumerate(P)}
E=list(it.combinations(range(6),2)); d=len(E)
def swap(i,j):
    g=list(range(6));g[i],g[j]=g[j],g[i];return tuple(g)
def mul(a,b):return tuple(a[b[i]] for i in range(6))
T=np.array([[idx[mul(g,swap(*e))] for g in P] for e in E])

def local_basis(p):
    # Closure under all right J_i, using actual monomials as the raw basis.
    bas={};raw=[];v=np.zeros(N,dtype=np.int16);v[0]=1
    def add(v):
        x=v.copy()
        for i,b in bas.items():
            if x[i]:x=(x-x[i]*b)%p
        nz=np.flatnonzero(x)
        if len(nz):
            i=nz[0];bas[i]=x*pow(int(x[i]),-1,p)%p;raw.append(v.copy())
    add(v);i=0
    while i<len(raw):
        x=raw[i];i+=1
        for j in range(1,6):
            add(sum((x[T[E.index((a,j))]] for a in range(j)),np.zeros(N,dtype=np.int16))%p)
    assert len(raw)==76,(p,len(raw))
    return np.array(raw,dtype=np.int16)

class BitRows:
    # One disjoint bit mask per nonzero residue; zero is the complement.
    def __init__(self,p,n):self.p=p;self.n=n;self.mask=(1<<n)-1;self.B={}
    def encode(self,v):
        return tuple(int.from_bytes(np.packbits(v==j,bitorder='little').tobytes(),'little') for j in range(1,self.p))
    def leading(self,x):
        u=0
        for q in x:u|=q
        return (u&-u).bit_length()-1
    def scale(self,x,c):
        if c==0:return (0,)*(self.p-1)
        if c==1:return x
        return tuple(x[(j*pow(c,-1,self.p))%self.p-1] for j in range(1,self.p))
    def add(self,x,y):
        p=self.p
        if p==2:return (x[0]^y[0],)
        if p==3:
            a,b=x;c,d=y
            return ((a&~(c|d))|(c&~(a|b))|(b&d),(b&~(c|d))|(d&~(a|b))|(a&c))
        a=(self.mask^sum(x),)+x;b=(self.mask^sum(y),)+y
        out=[]
        for j in range(1,p):
            z=0
            for i in range(p):z|=a[i]&b[(j-i)%p]
            out.append(z)
        return tuple(out)
    def value(self,x,i):return next((j for j,z in enumerate(x,1) if z>>i&1),0)
    def insert(self,x):
        while any(x):
            i=self.leading(x);c=self.value(x,i)
            if i not in self.B:self.B[i]=self.scale(x,pow(c,-1,self.p));return
            x=self.add(x,self.scale(self.B[i],(-c)%self.p))
    def decode(self,x):
        r=np.zeros(self.n,dtype=np.int16)
        for i,m in enumerate(x,1):
            r+=i*np.unpackbits(np.frombuffer(m.to_bytes((self.n+7)//8,'little'),dtype=np.uint8),bitorder='little')[:self.n]
        return r
    def nullspace(self):
        piv=sorted(self.B);free=sorted(set(range(self.n))-set(piv))
        a=np.array([self.decode(self.B[i]) for i in piv],dtype=np.int32)
        v=np.zeros((len(free),self.n),dtype=np.int32);v[np.arange(len(free)),free]=1
        for i,row in zip(piv[::-1],a[::-1]):v[:,i]=-(v@row)%self.p
        assert np.all((a@v.T)%self.p==0)
        return v.astype(np.int16)

def basis_rows(a,p):
    a=a.copy().astype(np.int16)%p;r=0
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[r:,j])
        if not len(nz):continue
        q=nz[0]+r;a[[r,q]]=a[[q,r]];a[r]=(a[r]*pow(int(a[r,j]),-1,p))%p
        a[r+1:]=(a[r+1:]-a[r+1:,j:j+1]*a[r:r+1])%p;r+=1
        if r==len(a):break
    return a[:r]
def rank(a,p):return len(basis_rows(a,p))

def parity_basis(A,p):
    H=[]
    for parity in [0,1]:
        y=np.array([sum(g[i]>g[j] for i in range(6) for j in range(i+1,6))%2==parity for g in P],dtype=np.int16)
        Z=np.column_stack([A.T,y]).astype(np.int16);r=0
        for j in range(76):
            q=np.flatnonzero(Z[r:,j])[0]+r;Z[[r,q]]=Z[[q,r]]
            Z[r]=Z[r]*pow(int(Z[r,j]),-1,p)%p
            sel=np.arange(len(Z))!=r;Z[sel]=(Z[sel]-Z[sel,j:j+1]*Z[r:r+1])%p;r+=1
        assert np.all(Z[76:,-1]==0);H.append(Z[:76,-1])
    H=np.array(H);assert rank(H,p)==2
    return H

def cert(p):
    A=local_basis(p);R=BitRows(p,d*76);B=A[:,T].transpose(1,2,0)
    for t in [swap(i,j) for i,j in E]:
        ti=[E.index(tuple(sorted((t[i],t[j])))) for i,j in E]
        mat=((B[ti]-B)%p).transpose(1,0,2).reshape(N,-1)
        for row in mat:
            if row.any():R.insert(R.encode(row))
    ns=R.nullspace().reshape(-1,d,76);H=parity_basis(A,p)
    D=basis_rows((ns[:,1:]-ns[:,0:1]).reshape(-1,76),p)
    assert rank(np.vstack([D,H]),p)==len(D)
    quads=[]
    for i,j,k,l in it.permutations(range(6),4):
        a,b,c,d0=[E.index(tuple(sorted(x))) for x in [(i,j),(k,l),(i,k),(j,l)]]
        quads.append(ns[:,a]+ns[:,b]-ns[:,c]-ns[:,d0])
    V=basis_rows(np.vstack([H]+quads),p)
    assert rank(np.vstack([D,V]),p)==len(D)
    stars=np.stack([ns[:,[i for i,e in enumerate(E) if j in e]].sum(axis=1) for j in range(6)],axis=1)
    if p==2:
        assert rank(np.vstack([H,(stars[:,1:]-stars[:,0:1]).reshape(-1,76)]),p)==2
    want={2:(906,20,10),3:(956,18,2),5:(986,12,2)}[p]
    assert (len(R.B),len(D),len(V))==want
    # Dimension of the label-invariant candidate constraint space, using the
    # analytic quadrilateral and star-difference incidence ranks in the proof.
    predicted=76+14*2+5*(len(D)-len(V))+(10*(len(V)-2) if p==2 else 0)
    assert len(ns)==predicted
    print('PASS p=%d rank=%d kernel=%d D=%d E=%d'%(p,len(R.B),len(ns),len(D),len(V)),flush=True)
    return A,H,D,V

if __name__=='__main__':
    for p in ([int(sys.argv[1])] if len(sys.argv)>1 else [2,3,5]):cert(p)
