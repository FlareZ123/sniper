"""Exact (1,2,1,2) projective-line certificate, reusing norm determinant kernel."""
import subprocess,tempfile,pathlib
import check_diamond_norm27 as core
import numpy as np
import sys,itertools
from check_diamond_equal27 import R,x,y,z,t,arc,modrank
from sympy.polys.rings import ring
from sympy import GF
import numpy as np
p=65537
F,W,Y,Z,X,T,S=ring('w,y,z,x,T,S',GF(p),'lex');h=2*X+4*Z
r=2*(X+Z)*h-h*h-(X-Z)**2;u=X+Z+h-2*Y;vv=X+Z+h-2*W

def arc_h(k,C,U,V,t0=None):
 f=arc(x,y,z,t if t0 is None else 1,k)
 if t0 is not None and k==1:f=f.exquo((y-1)**2*(z-1)**2)
 d=max(sum(m[:3]) for m in f.monoms());e=f.degree(t);o=F.zero
 for (i,j,l,m),a in f.items():
  q=a*C**i*U**j*V**l*h**(d-i-j-l)
  if t0 is None:q*=T**m*S**(e-m)
  o+=q
 return o

def check_fibers(pat,pts):
 a,b,c,d=pat
 B=arc_h(b,Y,Z,X,1);D=arc_h(d,W,X,Z,1)
 if b==d:D=(D-B).exquo(W-Y)
 A=arc_h(a,X,Y,W);C=arc_h(c,Z,Y,W)
 if a==c:C=(A-C).exquo(X-Z)
 G=4*r*T*T-(12*r-4*u*vv)*T*S+3*(u-vv)**2*S*S
 F0,t0,w0,y0=ring('t,w,y',GF(p),'lex')
 def spec(f,x0,z0):
  return sum((c*pow(x0,l,p)*pow(z0,k,p)*t0**m*w0**j*y0**i for (j,i,k,l,m,n),c in f.items()),F0.zero)
 for x0,z0 in pts:
  b0,d0=spec(B,x0,z0),spec(D,x0,z0);a0,c0,g0=[spec(f,x0,z0) for f in [A,C,G]]
  assert b0.LM==(0,0,b0.degree(y0)) and d0.LM==(0,d0.degree(w0),0)
  b0=b0.monic();d0=d0.monic()
  arr=[g0,a0,c0];choice=None
  for i0,f in enumerate(arr):
   n=f.degree(t0)
   if n>0 and f.LM==(n,0,0):choice=i0;break
  assert choice is not None,(x0,z0)
  q=arr[choice].monic();reducers=[q,d0,b0];n=q.degree(t0)
  basis=[(k,j,i) for i in range(b0.degree(y0)) for j in range(d0.degree(w0)) for k in range(n)];ind={m:i for i,m in enumerate(basis)}
  rows=[]
  for i0,f in enumerate(arr):
   if i0==choice:continue
   g=f.div(reducers)[1]
   for k,j,i in basis:
    q0=(g*t0**k*w0**j*y0**i).div(reducers)[1];row=np.zeros(len(basis),np.int64)
    for m,c in q0.items():row[ind[m]]=int(c)%p
    rows.append(row)
  M=np.array(rows);rank=modrank(M,p)
  print('fiber',pat,x0,z0,'choice',choice,'rank',rank,'size',len(basis),flush=True)
  assert rank==len(basis)

def certify_norms(mode=None):
 # Reconfigure the shared exact norm constructor on X=1, H=2+4Z.
 X,Y,Z,W=core.X,core.Y,core.Z,core.W
 core.h=2+4*Z
 core.r=2*(X+Z)*core.h-core.h**2-(X-Z)**2
 core.u=X+Z+core.h-2*Y;core.v=X+Z+core.h-2*W
 core.L=12*core.r-4*core.u*core.v
 core.K=12*core.r*(core.u-core.v)**2
 core.qpow=[(core.F.one,core.F.zero)]
 for _ in range(4):core.qpow.append(core.mul(core.qpow[-1],(core.F.zero,core.F.one)))
 assert core.r==-1-2*Z-9*Z**2
 pat=(1,2,1,2)
 fs=core.build(pat)
 m,n=fs[0].degree(Y),fs[1].degree(W)
 da,dc=[max(map(sum,g.monoms())) for g in fs[2:]]
 assert (m,n,da,dc)==(12,11,24,22)
 data=[f'{m} {n} {da} {dc}']
 for g in fs:
  data.append(str(len(g)))
  data.extend(f'{j} {i} {k} {int(v)%p}' for (j,i,k),v in g.items())
 raw='\n'.join(data)+'\n'
 with tempfile.TemporaryDirectory() as td:
  exe=str(pathlib.Path(td)/'normdet')
  subprocess.run(['g++','-O3','-march=native','-std=c++17',str(pathlib.Path(__file__).with_name('diamond_normdet27.cpp')),'-o',exe],check=True)
  polys=[]
  for mode0 in ((0,1) if mode is None else (mode,)):
   result=subprocess.run([exe,'0','4096',str(mode0)],input=raw,text=True,stdout=subprocess.PIPE,check=True)
   f=core.poly(result.stdout.splitlines())
   assert len(f)-1==(3168,2904)[mode0]
   polys.append(f)
   if mode is not None:np.save(f'diamond1212_norm{mode0}.npy',f)
  if mode is None:check_gcd(polys)

def check_gcd(polys):
 assert [len(f)-1 for f in polys]==[3168,2904]
 g=core.gcd(*polys)
 assert np.array_equal(g,np.array([1],np.int64))
 print('degrees 3168,2904; gcd 1 PASS',flush=True)

def certify_fibers():
 pat=(1,2,1,2)
 for z0 in (6368,44605):
  assert (1+2*z0+9*z0*z0)%p==0
  assert (7+16*z0)%p!=0
 check_fibers(pat,[(1,6368),(1,44605),(0,1)])
 print('1212 complete projective-line certificate PASS',flush=True)
if __name__=='__main__':
 if len(sys.argv)==1 or sys.argv[1]=='norms':certify_norms()
 if len(sys.argv)>1 and sys.argv[1] in ('0','1'):certify_norms(int(sys.argv[1]))
 if len(sys.argv)>1 and sys.argv[1]=='gcd':check_gcd([np.load(f'diamond1212_norm{i}.npy',allow_pickle=False) for i in (0,1)])
 if len(sys.argv)==1 or sys.argv[1]=='fibers':certify_fibers()
