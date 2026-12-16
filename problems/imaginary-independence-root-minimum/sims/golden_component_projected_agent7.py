"""Exact projected shortest-path certificate for component/block caps 11,12."""
import sys, subprocess, io
import numpy as np
PRIMARY={11:(-4381815,-1000000,1716199,426395),12:(-1956739,-1000000,748502,402612)}
AUX12=[(-2288526,-1115447,875570,448847),(-2424,-47493,0,20488),(166,-2453,0,1113),(-5579,-4138,2180,1778),(52,-2561,0,1176),(-1223214,-605903,466610,237383),(-417039,-222403,159010,86083),(-3684,-54113,0,21283),(-1402,-30369,0,11139),(494,-38027,0,13927),(-644202,-367879,245680,141619),(-406,-33897,0,12177)]
lib,exe,cap,N=sys.argv[1:];cap=int(cap);N=int(N)
assert 1<=N<=100 and cap in PRIMARY
A=np.loadtxt(lib,dtype=np.int64);assert A.ndim==2 and A.shape[1]==8
counts=[1,2,4,9,21,54,152,471,1638,6380,28336,141732]
for j in range(1,cap+1):
    v=A[A[:,0]==j,1:5];assert len(v)==len(np.unique(v,axis=0))==counts[j-1]
A=A[(A[:,0]>=1)&(A[:,0]<=cap)];V=A[:,1:5].copy();V[:,0]-=1;n=A[:,0];Z=V[:,[0,2,3]];c=n-V[:,1]
D=PRIMARY[cap];P=AUX12 if cap==12 else [];den=-D[1];assert den==1000000
# Bound arithmetic and check all potentials on the full library.
assert np.max(np.abs(V))<10000 and np.max(np.abs(c))<10000
for p in [D]+P:
    assert all(abs(x)<10000000 for x in p) and p[1]<0
    assert np.min(V@np.array(p)-p[1]*n)>=0
S=V@np.array(D)+den*n;best={}
for i,(z,w) in enumerate(zip(Z,S)):
    if not np.any(z):assert w>=0;continue
    assert w>0
    k=tuple(z.tolist());old=best.get(k)
    if old is None or (w,n[i])<(S[old],n[old]):best[k]=i
B=N*den-D[0];f=io.StringIO();print(len(best),B,len(P),N,file=f)
for a,b,c1,d in P:print(a,c1,d,-b,file=f)
for z,i in best.items():print(*z,int(S[i]),i,int(c[i]),file=f)
print('RUN',cap,N,'unique',len(best),'B',B,'min',min(S[S>0]),flush=True)
proc=subprocess.run([exe,'30000000000','12000000'],input=f.getvalue(),stdout=subprocess.PIPE,text=True,check=True);print(proc.stdout,flush=True)
l=proc.stdout.splitlines();assert l and l[0].startswith('EXACT '), 'resource cap or unfinished proof'
_,status,w,ops,states=l[0].split();w=int(w)
assert status in ('DISTANCE','NO_UNDER_BOUND')
if status=='NO_UNDER_BOUND':assert w==B+1 and len(l)==1;sys.exit(0)
ids=[]
for row in l[1:]:
    i,wi=map(int,row.split());assert 0<=i<len(A) and wi==S[i];ids.append(i)
z=V[ids].sum(0);nn=n[ids].sum();s=S[ids].sum()
assert np.array_equal(z[[0,2,3]],[-1,0,0]);N2=int(nn-z[1]);assert s==w==N2*den-D[0] and w<=B
print('PROJECTED PATH',N2,'residue',z.tolist(),'block order',int(nn),flush=True)
for i in ids:print(A[i].tolist(),V[i].tolist(),flush=True)
if z[1]<=0:print('WITNESS',N2,'isolates',int(-z[1]),flush=True)
