"""Exact rational certificate excluding 185 centers. Python 3 + C++17.
Run with five-fold-cap-review-agent44.py, five-fold-transport-dual-agent44.b64
and five-fold-transport-price-agent44.cpp next to this file. No LP solver.
"""
from pathlib import Path
import runpy,subprocess,tempfile,base64,zlib,struct,math
HERE=Path(__file__).resolve().parent
D=runpy.run_path(str(HERE/'five-fold-cap-review-agent44.py'))
B,G,mul,inv,orbits,row=(D[k] for k in ('B','G','mul','inv','orbits','row'))
O1,oi1,s1=orbits(with_anchor=True);K1=len(s1);assert K1==44
O,oi,s=orbits(with_inverse=True,with_anchor=True);K=len(s);assert K==43
O93,oi93,s93=orbits(with_inverse=True);assert len(s93)==93
T=[row(o[0],oi,K,True) for o in O93]
L=sorted(set(tuple(row(d,oi,K)) for o in O93 for d in (o[0],inv(o[0]))));assert len(L)==44
TT=[row(o[0],oi,K,True) for o in O]
assert all(T[j]==TT[oi[o[0]]] for j,o in enumerate(O93))
L1=[row(o[0],oi1,K1) for o in O1]
L43=[row(o[0],oi,K) for o in O1];LX=[L43[oi1[inv(o[0])]] for o in O1]
# Four-cycle matrix, reconstruct exact overlap counts for every difference.
Bset=set(B);Q=[[0]*K for _ in range(K)]
for d in range(1,G):
 J=Bset.intersection(mul(b,d) for b in B);i=oi[d]
 for u in J:
  for v in J:Q[oi[mul(u,inv(v))]][i]+=1
assert Q[0][1:]==TT[0][1:]
types=[i for i in range(1,K) if TT[0][i]];P=len(types);assert types==[1,15,17,19,20,21,23,29,33,34,35,37,40,41]
assert all(TT[0][i]%2==0 for i in types)
# Local incidences and shape feature indices.
sets=[[mul(b,a) for b in B] for a in B];count=[0]*G
for V in sets:
 for d in V:count[d]+=1
active=[d for d in range(1,G) if count[d]>=2];amap={d:i for i,d in enumerate(active)};assert len(active)==1400
shorbits=sorted({oi[d] for d in active});J=len(shorbits);assert shorbits==[1,15,19,20,23,29,34,40]
shi=[shorbits.index(oi[d]) for d in active];lists=[[amap[d] for d in V if d in amap] for V in sets];assert all(len(V)==49 for V in lists)
vty=sorted({oi[a] for a in B});assert vty==[15,20];vt=[vty.index(oi[a]) for a in B];reps=[vt.index(j) for j in range(2)];assert reps==[0,1]
assert len({oi1[a] for a in B})==2 and all(oi1[a]==oi1[B[reps[vt[i]]]] for i,a in enumerate(B))
ty=[[0 if a==b else types.index(oi[mul(a,inv(b))]) for b in B] for a in B]
j1=[oi1[O[j][0]] for j in shorbits];v1=[oi1[O[j][0]] for j in vty]
assert all(s1[i]==s[j] and oi1[inv(O1[i][0])]==i for i,j in zip(j1,shorbits))
assert all(s1[i]==s[j] for i,j in zip(v1,vty))
# Strict point cap weights from independent replay.
capw=D['w'];cap_scale=math.lcm(*s1);assert cap_scale==720
wint=[capw[oi1[d]]*(cap_scale//s1[oi1[d]]) for d in active]
# Integer Farkas multipliers, little-endian signed 64-bit, zlib+base64.
# First 1640 are inequality multipliers (nonpositive), next 507 equality multipliers.
raw=zlib.decompress(base64.b64decode((HERE/'five-fold-transport-dual-agent44.b64').read_text()));wdz=list(struct.unpack('<2147q',raw));wd,zd=wdz[:1640],wdz[1640:];assert max(wd)<=0
C=8;t=185;mass=400;emax=7
x=list(range(K));h=list(range(K,K+C));y=[[K+C+r*K1+j for j in range(K1)] for r in range(C)];H=[[[K+C+C*K1+jj*C*C+r*C+z for z in range(C)] for r in range(C)] for jj in range(J)]
n=K+C+C*K1+J*C*C;assert n==915
coeff=[0]*n;coef=[[0]*73 for _ in range(C+1)];rhs0=0;ei=ui=0
def add(terms,b,pro,w):
 global rhs0
 assert isinstance(b,int);rhs0+=w*b
 for i,v in terms:
  assert isinstance(v,int);coeff[i]+=w*v
 if pro is not None:
  r,j,v=pro
  for r0 in range(1,9) if r==-1 else (r,):coef[r0][j]-=w*v
def e(terms,b=0,pro=None):
 global ei
 add(terms,b,pro,zd[ei]);ei+=1
def u(terms,b=0,pro=None):
 global ui
 add(terms,b,pro,wd[ui]);ui+=1
def xx(v):return list(zip(x,v))
def neg(v):return [-a for a in v]
e(xx(s),t*t);e([(x[0],1)],t);e([(i,1) for i in h],14400);e([(i,r+1) for r,i in enumerate(h)],80*t)
for r in range(C):
 e(list(zip(y[r],s1))+[(h[r],-t)])
 e([(h[r],-1)],pro=(r+1,0,1))
 for j in range(K1):
  u([(y[r][j],1),(h[r],-1)])
  if j==0:e(list(zip(y[r],L1[j]))+[(h[r],-(r+1))])
  else:u(list(zip(y[r],neg(L1[j])))+[(h[r],1)]);u(list(zip(y[r],L1[j]))+[(h[r],-C)])
 for j,i in enumerate(v1):e([(y[r][i],-s1[i])],pro=(r+1,P+1+j,1))
for j in range(K1):
 e([(y[r][j],1) for r in range(C)],t)
 e([(y[r][j],r+1) for r in range(C)]+xx(neg(LX[j])))
for j,i in enumerate(types):e([(x[i],-TT[0][i]//2)],pro=(-1,1+j,1))
e([(h[r],r*r) for r in range(C)]+xx(neg(T[0])),-(160*t-14400))
for rr in T:
 u(xx(neg(rr)),-(160*t-14400));u(xx(rr),160*t-14400+mass*emax);u(xx([a-b for a,b in zip(rr,T[0])]),0)
for rr in L:u(xx(neg(rr)),-t);u(xx(rr),t+mass)
for j in range(K):
 if any(Q[j]):u(xx([a-2*s[j]*b for a,b in zip(Q[j],TT[j])]),-2*s[j]*(160*t-14400))
for jj,j in enumerate(j1):
 for r in range(C):
  e([(H[jj][r][z],1) for z in range(C)]+[(h[r],-1)])
  e([(H[jj][r][z],z+1) for z in range(C)]+list(zip(y[r],neg(L1[j]))))
  for z in range(r+1,C):e([(H[jj][r][z],1),(H[jj][z][r],-1)])
  for k in range(2,r+2):
   idx=P+3+jj*(C-1)+(k-2)
   u([(H[jj][r][z],-s1[j]) for z in range(k-1,C)],pro=(r+1,idx,1))
 e([(H[jj][r][z],r*z) for r in range(C) for z in range(C)]+xx(neg(TT[shorbits[jj]])),-(160*t-14400))
assert (ui,ei)==(1640,507)
upper=sum(max(0,v)*(t if i<K else 14400) for i,v in enumerate(coeff));assert rhs0==36933210265 and upper==35662681305
# Each local subset has reduced cost at least -50000. The exact branch-and-bound
# checks all sizes 1..8; no heuristic pricing.
# Total subset-frequency mass is 14400, hence remaining residual <=720000000.
allow=50000;gap=rhs0-upper-14400*allow;assert gap==550528960>0
print('dual RHS',rhs0,'base residual upper',upper,'gap after shape allowance',gap,flush=True)
lines=[]
def emit(*v):lines.append(' '.join(map(str,v)))
emit(P,J,len(active));emit(*(v for R in ty for v in R));emit(*vt);emit(*shi);emit(*wint);emit(8788310*cap_scale,10**6*cap_scale)
for V in lists:emit(len(V),*V)
emit(*reps)
for r in range(1,C+1):
 p=coef[r];w=p[1:1+P];vw=p[1+P:1+P+2];sw=[p[P+3+j*(C-1)+k] for j in range(J) for k in range(r-1)];assert min(sw,default=0)>=0
 emit(r,*w,*vw,*sw,-allow-p[0])
with tempfile.TemporaryDirectory() as td:
 exe=str(Path(td)/'transport-price');subprocess.run(['g++','-std=c++17','-O3',str(HERE/'five-fold-transport-price-agent44.cpp'),'-o',exe],check=True)
 out=subprocess.check_output([exe],input=('\n'.join(lines)+'\n').encode()).decode();print(out,end='');got=[line.split() for line in out.splitlines()]
 assert len(got)==C and all(v[0]==str(r) and v[1]=='verified' and int(v[2])>0 for r,v in enumerate(got,1))
print('PASS: no 185-center cover; T(3)>=186')
