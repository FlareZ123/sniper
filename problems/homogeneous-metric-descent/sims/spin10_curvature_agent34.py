"""Exact modular rank certificate for the Spin(10) local-isometry obstruction.
Run: OPENBLAS_NUM_THREADS=1 python spin10_curvature_agent34.py 1009
Or repeat with 101. Optional second argument writes intermediate arrays to NPZ.
No floating-point calculations enter the proof. NumPy signed int64 products
have magnitude below 2^63 (largest dense dot has <= 2025 terms, residues < 1009).
"""
import numpy as np
import itertools as it
import sys
P=int(sys.argv[1]) if len(sys.argv)>1 else 1009
assert P in (101,1009)

def skew(n,i,j):
    a=np.zeros((n,n),dtype=np.int64);a[i,j]=1;a[j,i]=-1;return a

def realify(x,y):
    return np.block([[x,-y],[y,x]])

def su(n):
    out=[]
    for i,j in it.combinations(range(n),2):
        x=skew(n,i,j);y=np.zeros_like(x);out.append(realify(x,y))
        y=np.zeros_like(x);y[i,j]=y[j,i]=1;out.append(realify(np.zeros_like(x),y))
    for i in range(n-1):
        y=np.zeros((n,n),dtype=np.int64);y[i,i]=1;y[-1,-1]=-1;out.append(realify(np.zeros_like(y),y))
    return out

def embed4(s,n):
    ix=list(range(4))+list(range(n,n+4));t=np.zeros((2*n,2*n),dtype=np.int64);t[np.ix_(ix,ix)]=s;return t

def extend9(s):
    t=np.zeros((9,9),dtype=np.int64);t[:8,:8]=s;return t

zero9=np.zeros((9,9),dtype=np.int64);zero10=np.zeros((10,10),dtype=np.int64)
h4=su(4);h=[(extend9(s),embed4(s,5)) for s in h4]
m=[]
m += [(extend9(s),zero10) for s in h4]
m.append((extend9(realify(np.zeros((4,4),dtype=np.int64),np.eye(4,dtype=np.int64))),zero10))
def pq(i,j):
    a=skew(4,i,j);z=np.zeros_like(a);return np.block([[a,z],[z,-a]]),np.block([[z,a],[a,z]])
plus=[];minus=[]
for i,j,k,l,e in [(0,1,2,3,1),(0,2,1,3,-1),(0,3,1,2,1)]:
    a,b=pq(i,j);c,d=pq(k,l)
    plus.extend([a+e*c,b-e*d]);minus.extend([a-e*c,b+e*d])
m += [(extend9(s),zero10) for s in plus+minus]
m += [(skew(9,i,8),zero10) for i in range(8)]
for imaginary in [False,True]:
    for i in range(4):
        x=np.zeros((5,5),dtype=np.int64);y=np.zeros_like(x)
        if imaginary:y[i,4]=y[4,i]=1
        else:x=skew(5,i,4)
        m.append((zero9,realify(x,y)))
m.append((zero9,realify(np.zeros((5,5),dtype=np.int64),np.diag([1,1,1,1,-4]))))
assert len(h)==15 and len(m)==45
# m: adjoint 0:15; trivial 15; real sixes 16:22 and 22:28;
# standards 28:36 and 36:44; trivial 44.
G=np.zeros((45,45),dtype=np.int64)
for i,j in it.product(range(15),repeat=2):G[i,j]=-np.trace(h4[i]@h4[j])//2
G[:15,:15]*=2
G[15,15]=11;G[44,44]=13;G[15,44]=G[44,15]=2
G[16:22,16:22]=2*np.eye(6,dtype=np.int64)
G[22:28,22:28]=3*np.eye(6,dtype=np.int64)
G[28:36,28:36]=5*np.eye(8,dtype=np.int64)
G[36:44,36:44]=7*np.eye(8,dtype=np.int64)
G[28:36,36:44]=G[36:44,28:36]=np.eye(8,dtype=np.int64)

def coords(a,b):
    return np.array([a[i,j] for i,j in it.combinations(range(9),2)]+[b[i,j] if not imag else b[5+i,j] for i,j in it.combinations(range(5),2) for imag in [False,True]]+[b[5+i,i] for i in range(4)],dtype=np.int64)

def rref(a,p=P):
    a=a.copy()%p;piv=[];row=0
    for col in range(a.shape[1]):
        cand=np.flatnonzero(a[row:,col])
        if not len(cand):continue
        k=row+cand[0];a[[row,k]]=a[[k,row]]
        a[row]=(a[row]*pow(int(a[row,col]),-1,p))%p
        c=a[:,col].copy();c[row]=0
        a=(a-c[:,None]*a[row,None,:])%p
        piv.append(col);row+=1
        if row==a.shape[0]:break
    return a,piv

def inv(a,p=P):
    n=len(a);r,piv=rref(np.concatenate([a,np.eye(n,dtype=np.int64)],axis=1),p)
    assert piv==list(range(n));return r[:,n:]

def null(a,p=P):
    r,piv=rref(a,p);free=[i for i in range(a.shape[1]) if i not in piv];out=np.zeros((len(free),a.shape[1]),dtype=np.int64)
    out[:,free]=np.eye(len(free),dtype=np.int64);out[:,piv]=-r[:len(piv),free].T%p
    assert not np.any(a@out.T%p)
    return out

basis=h+m
C=np.stack([coords(a,b) for a,b in basis],axis=1)
Ci=inv(C)
# Check characteristic-zero inverse and invariance exactly.
D=(4*Ci+P//2)%P-P//2
assert np.array_equal(D@C,4*np.eye(60,dtype=np.int64))
assert np.array_equal(C@D,4*np.eye(60,dtype=np.int64))
br4=np.zeros((60,60,60),dtype=np.int64)
for i,j in it.combinations(range(60),2):
    a,b=basis[i];c,d=basis[j];r=D@coords(a@c-c@a,b@d-d@b);br4[i,j]=r;br4[j,i]=-r
assert not np.any(br4[:15,:15,15:])
assert not np.any(br4[:15,15:,:15])
for i in range(15):
    E=br4[i,15:,15:].T
    assert not np.any(E.T@G+G@E),i
br=br4*pow(4,-1,P)%P
print('metric invariance, basis and brackets PASS',flush=True)

c=br[15:,15:,15:];B=c@G%P
low=(B-B.transpose(2,0,1)+B.transpose(1,2,0))*pow(2,-1,P)%P
Gi=inv(G)
L=np.einsum('kl,ijl->ikj',Gi,low)%P
assert not np.any((L.transpose(0,2,1)@G+G@L)%P)
assert not np.any((L-L.transpose(2,1,0)-c.transpose(0,2,1))%P)
R=np.zeros((45,45,45,45),dtype=np.int64)
for i,j in it.combinations(range(45),2):
    r=(L[i]@L[j]-L[j]@L[i]-np.einsum('k,kab->ab',c[i,j],L)-np.einsum('h,hba->ab',br[15+i,15+j,:15],br[:15,15:,15:]))%P
    R[i,j]=r;R[j,i]=-r%P
assert not np.any((R.transpose(0,1,3,2)@G+G@R)%P)
assert not np.any((R+R.transpose(3,0,2,1)+R.transpose(1,3,2,0))%P)
Ric=np.einsum('ijik->jk',R)%P
assert np.array_equal(Ric,Ric.T)
print('connection, curvature, Bianchi, Ricci PASS',flush=True)
S=np.stack([skew(45,i,j) for i,j in it.combinations(range(45),2)])
A=Gi@S%P
idx=np.triu_indices(45)
Q=(A.transpose(0,2,1)@Ric+Ric@A)%P
M=Q[:,idx[0],idx[1]].T.copy()
ker=null(M)
print('Ricci constraint rank',990-len(ker),'nullity',len(ker),flush=True)
AA=(ker@A.reshape(990,-1)%P).reshape(-1,45,45)
C4=(R.transpose(0,1,3,2)@G)%P
# Fixed seed selects a subset of valid curvature equations. No probabilistic
# inference: the rank is an exact lower bound from just those equations.
rng=np.random.default_rng(20261209)
T=[];rows=[];old=-1
for batch in range(40):
    I=rng.integers(0,45,size=(500,4));i,j,k,l=I.T
    vals=(np.einsum('dxn,xn->nd',AA[:,:,i],C4[:,j,k,l])+
          np.einsum('dxn,nx->nd',AA[:,:,j],C4[i,:,k,l])+
          np.einsum('dxn,nx->nd',AA[:,:,k],C4[i,j,:,l])+
          np.einsum('dxn,nx->nd',AA[:,:,l],C4[i,j,k,:]))%P
    T.extend(vals);rows.extend(I.tolist())
    N,piv=rref(np.array(T))
    rank=len(piv)
    if rank!=old:print('curvature rank',rank,'total isotropy dimension <=',len(ker)-rank,'rows',len(rows),flush=True);old=rank
    if rank==len(ker)-15:break
assert rank==len(ker)-15 and len(ker)==191
if len(sys.argv)>2:
    np.savez(sys.argv[2],G=G,C=C,Ric=Ric,ker=ker,AA=AA,rows=rows,T=T,M=M,rank=rank)
print('final rank',990-len(ker)+rank, 'dimension bound',len(ker)-rank)
