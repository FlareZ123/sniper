#!/usr/bin/env python3
"""Exact bounded-quotient certificate verifier. Run with assertions enabled.
The row generator is untrusted: every membership and height bound is checked.
Usage in repo: compile ../q13_agent91/rectlll.cpp to ./rectlll, and
             gridgcd.cpp to ./gridgcd; then python verify58.py certificate24.json.
"""
import sys,os,math,json,hashlib,subprocess,gzip
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
from concurrent.futures import ProcessPoolExecutor
from sympy import integer_nthroot
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
sys.set_int_max_str_digits(0)
# Row reconstruction is separate from all mathematical checks.
try:
 sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'q13_agent91'))
 from gen13_91 import matrix,kernel,reduce_at
except ImportError:
 from gen import matrix,kernel,reduce_at
RA,A=ring('A',ZZ)
R,K,W,Z=ring('K,W,Z',ZZ)
P=A-1;S=A*P;R12=sum(A**j for j in range(12));R13=R12+A**12

def require_div(f,g):
 _,r=f.div(g);assert not r

def check_membership(hs,H):
 h,m,u,v=hs;assert min(hs)>=0 and H
 D=max(j for i,j,c in H);cs=[RA.zero for j in range(D+1)]
 for i,j,c in H:
  assert type(c)==int and i>=0 and j>=0
  cs[j]+=c*A**i
 # Independent repeated monic division by K^2-K-12.
 rem=cs[:]
 for r in range(h):
  q=[RA.zero]*max(0,len(rem)-2)
  for j in range(len(rem)-1,1,-1):
   t=rem[j];q[j-2]=t;rem[j-1]+=t;rem[j-2]+=12*t
  for t in rem[:2]:require_div(t,P**(h-r))
  rem=q
 for e in range(m):
  f=sum(((-1)**(j-e)*math.comb(j,e)*cs[j]*S**(D-j) for j in range(e,D+1)),RA.zero)
  require_div(f,R13**(m-e))
 for e in range(u):require_div(cs[e] if e<=D else RA.zero,R12**(u-e))
 for e in range(v):
  f=sum((math.comb(j,e)*cs[j]*A**(D-j) for j in range(e,D+1)),RA.zero)
  require_div(f,R12**(v-e))

@lru_cache(None)
def reconstruct(b,h,m,u,v,w,scale):
 b=F(b);w=F(w);mons,M=matrix((h,m,u,v,w),b)
 B=kernel(M,len(mons));assert B is not None
 return [[(i,j,c) for (i,j),c in zip(mons,row) if c] for row in reduce_at(B,mons,b,scale)]

def loss(h,u,v):return 2**max(h,2*u,2*v)*3**max(u,v) if h and (u or v) else 1

@lru_cache(None)
def floor_power(bits,e):
 assert e>=0
 if not e:return 1
 n=2**(bits*e.numerator);v=int(integer_nthroot(n,e.denominator)[0]);assert v**e.denominator<=n<(v+1)**e.denominator
 return v

def height_bound(row,bits,lo,hi,den):
 (h,m,u,v),H=row;T=h+2*m+v;s=m+u+v
 C=F(100,99)**(h+m+v)*loss(h,u,v)
 out=[]
 for alpha,mult in [(F(lo,den),F(9,10) if lo==den//2 else F(1)),(F(hi,den),F(11,10) if hi==7*den//3 else F(1))]:
  ex=[(F(T-i)+alpha*(s-j),j,c) for i,j,c in H]
  assert min(e for e,j,c in ex)>=0
  out.append(sum(C*abs(c)*mult**(j-s)/floor_power(bits,e) for e,j,c in ex))
 return int(max(out))

def special(row,ind):
 (h,m,u,v),H=row
 f=sum(loss(h,u,v)*c*K**j for i,j,c in H if i==0)-ind*K**u
 assert f
 r=min(q[0] for q in f)
 return R.from_dict({(q[0]-r,q[1],q[2]):c for q,c in f.items()})

# An independent modular Sylvester-determinant cross-check of the exact
# resultant computed by SymPy. Not a substitute for the exact computation.
def check_det(f,g,r,ww,zz,p):
 def coeff(poly):
  d=poly.degree(K);v=[0]*(d+1)
  for (i,j,k),c in poly.items():v[d-i]=(v[d-i]+int(c)*pow(ww,j,p)*pow(zz,k,p))%p
  return v
 ff=coeff(f);gg=coeff(g);d=len(ff)-1;e=len(gg)-1
 mat=[[0]*i+ff+[0]*(e-1-i) for i in range(e)]+[[0]*i+gg+[0]*(d-1-i) for i in range(d)]
 n=d+e;det=1
 for i in range(n):
  j=next((j for j in range(i,n) if mat[j][i]),None)
  if j is None:det=0;break
  if j!=i:mat[j],mat[i]=mat[i],mat[j];det=-det
  a=mat[i][i];det=det*a%p;ainv=pow(a,-1,p)
  for j in range(i+1,n):
   b=mat[j][i]*ainv%p
   if b:
    for k in range(i+1,n):mat[j][k]=(mat[j][k]-b*mat[i][k])%p
   mat[j][i]=0
 val=sum(int(c)*pow(ww,i,p)*pow(zz,j,p) for (i,j),c in r.items())%p
 assert det%p==val

def pair_product(row1,row2,M,N,g,cut):
 f=special(row1,W);h=special(row2,Z)
 assert f.degree(K)+h.degree(K)>0
 rr=f.resultant(h);assert rr
 for w,z,p in [(0,0,1009),(M,N,65537),(-M,-N,1000003),(M,-N,1000033),(-M,N,1000037)]:
  check_det(f,h,rr,w,z,p)
 dw=max(i for i,j in rr);dz=max(j for i,j in rr)
 lines=[f'{M} {N} {dw} {dz} {cut} {g:x}']
 lines.extend(' '.join(str(rr.get((i,j),0)) for j in range(dz+1)) for i in range(dw+1))
 raw=subprocess.check_output(['./gridgcd'],input=('\n'.join(lines)+'\n').encode()).strip()
 assert raw!=b'ZERO';return int(raw,16)

ROWS=None;BITS=DEN=CUT=None
def check_interval(rec):
 lo,hi,pairs,expected=rec;g=0;count=0
 for i,j,M,N in pairs:
  assert 0<=i<len(ROWS) and 0<=j<len(ROWS) and M>=0 and N>=0
  assert height_bound(ROWS[i],BITS,lo,hi,DEN)<=M
  assert height_bound(ROWS[j],BITS,lo,hi,DEN)<=N
  g=pair_product(ROWS[i],ROWS[j],M,N,g,CUT)
  count+=(2*M+1)*(2*N+1)
 assert g==expected and 0<g<2**BITS
 return lo,hi,g,len(pairs),count

def main():
 global ROWS,BITS,DEN,CUT
 opener=gzip.open if sys.argv[1].endswith('.gz') else open
 with opener(sys.argv[1],'rt') as f:data=json.load(f)
 BITS=data['bits'];DEN=data['denominator'];CUT=data['strip_primes_le']
 assert BITS>=8 and 0<CUT<2**BITS and DEN>0 and DEN%6==0
 ROWS=[]
 for b,h,m,u,v,w,scale,ind in data['rows']:
  H=reconstruct(b,h,m,u,v,w,scale)[ind];row=([h,m,u,v],H);check_membership(*row);ROWS.append(row)
 digest=hashlib.sha256(json.dumps(ROWS,separators=(',',':')).encode()).hexdigest()
 assert digest==data['row_sha256'];print('MEMBERSHIPS',len(ROWS),'SHA256',digest,flush=True)
 prev=DEN//2
 for lo,hi,pairs,g in data['intervals']:
  assert lo==prev and lo<hi<=7*DEN//3 and pairs;prev=hi
 assert prev==7*DEN//3
 count=0;npair=0;big=0
 with ProcessPoolExecutor(max_workers=int(sys.argv[2]) if len(sys.argv)>2 else 4) as pool:
  for lo,hi,g,n,c in pool.map(check_interval,data['intervals']):
   print(lo,hi,g,n,c,flush=True);count+=c;npair+=n;big=max(big,g)
 print('VERIFIED',len(data['intervals']),'intervals',npair,'pairs',count,'grid values','max stripped gcd',big,flush=True)
if __name__=='__main__':main()
