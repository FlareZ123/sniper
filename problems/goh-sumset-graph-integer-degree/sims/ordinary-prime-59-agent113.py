#!/usr/bin/env python3
"""Exact certificate and replay for M(C59)=108/41 (Agent113).
python ordinary-prime-59-agent113.py --generate certs.json --jobs 4
python ordinary-prime-59-agent113.py --verify certs.json --jobs 4
The second command requires only numpy, Python and g++; the first uses SciPy
HiGHS solely to discover multipliers, which are always checked in integers.
"""
import argparse, json, subprocess, tempfile
from pathlib import Path
from multiprocessing import Pool
from functools import lru_cache
import numpy as np
P=59; NUM=108; DEN=41

@lru_cache(None)
def mass_bound(a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(P,a+b-k)-u) for k in range(min(a,b)+1)))
def simple_rows():
 for b in range(1,P):
  for c in range(2,P-b+1):
   for s in range(2*b+c-1,P):
    d=(NUM*s+DEN*b-1)//(DEN*b);u=P-s
    if d<1 or d>=c or d>u or c*d>mass_bound(c,c,u):continue
    if (min(P,2*c-1)-1)*max(0,2*d-u)>c*(c-1):continue
    yield b,c,s,d

def dirs(b,c,s,d,proper):
 a=b+c;u=P-s;alpha=max(0,2*d-u);g=c-d;ex=s-a-b+1
 for rb in range(b):
  for rc in [0,*range(max(1,alpha),c)]:
   if proper and rc>c-max(1,alpha):continue
   if not proper and not rc:continue
   # Bound number of C-C-C triples when ordinary overlap saturates.
   tcmax=rc-1 if rc else 0
   if rc and rc==alpha:tcmax=0
   elif rc and rc==alpha+1:tcmax=min(tcmax,rc//2)
   if max(0,2*rc-c)>tcmax:continue
   for e in range(min(b-rb,c-rc)+1):
    for f in range(e,min(b-rb,c-rc)+1):
     ra=rb+rc+e+f
     if ra<max(0,2*a-P) or ra>=a:continue
     if rb and ra<2*a-s:continue
     if e+f and ra>a-d:continue
     if (e and rc+f>g) or (f and rc+e>g):continue
     if rc and f>g:continue
     # tight terminal Y cannot contain its own vertex (no self-loop)
     if e and rc+f==g and e>rc+f:continue
     if f and rc+e==g and f>rc+e:continue
     for ru in range(u):
      if rb and ru<2*u+a-P:continue
      if ra and ru<2*u+b-P:continue
      if ru and (ra<2*a+b-P or rb<2*b+a-P):continue
      if rc and ru<2*d-c:continue
      if e+f and ru>u-d:continue
      ds=(a-ra,b-rb,u-ru)
      if any(r0 and d1>d0+ex for r0,d0 in zip((ra,rb,ru),ds) for d1 in ds):continue
      z=u-ru
      if any(m and any(k*min(P,y+m-k)>k*z+m*(y-d) for k in range(1,min(y,m)+1)) for m,y in ((e,c-rc-f),(f,c-rc-e))):continue
      # triple transition E-E count must be nonnegative (also overlap A).
      if P-2*a+ra<0:continue
      yield rb,rc,e,f,ra,ru

def model(row,proper,extra=True):
 b,c,s,d=row;a=b+c;u=P-s;g=c-d;alpha=max(1,2*d-u)
 D=np.array(list(dirs(*row,proper)),dtype=np.int64).reshape(-1,6)
 L=np.array([(x,y,z,int(x+y>0)) for x in range(b+1) for y in range(min(b-x,c)+1) for z in range(c-y+1) if not(x%2 and z%2)],dtype=np.int64)
 Q=np.array([(0,0,0,0)]+[(0,q,1,h) for h in range(2) for q in range(d+h,min(c,u)+1)]+[(r,q,2,h) for h in range(2) for r in range(min(b,u)+1) for q in range(min(c,u-r)+1)],dtype=np.int64)
 rb,rc,e,f,ra,ru=D.T;X,Y,Z,F=L.T;r,q,cat,h=Q.T
 lengths=[len(D),len(L),len(Q)];n=sum(lengths);off=np.cumsum([0]+lengths)
 eq=[];ge=[];B=[];K=[];names=[];enames=[]
 def add(target,rhs,name,dv=0,lv=0,qv=0):
  line=np.empty(n,dtype=np.int32)
  for j,v in enumerate((dv,lv,qv)):line[off[j]:off[j+1]]=v
  if target=='e':eq.append(line);B.append(rhs);enames.append(name)
  else:ge.append(line);K.append(rhs);names.append(name)
 def E(rhs,name,dv=0,lv=0,qv=0):add('e',rhs,name,dv,lv,qv)
 def G(rhs,name,dv=0,lv=0,qv=0):add('g',rhs,name,dv,lv,qv)
 E((P-1)//2,'D_count',1);E(b*(b-1)//2,'rb',rb);E(c*(c-1)//2,'rc',rc);E(b*c,'mix',e+f);E(u*(u-1)//2,'ru',ru)
 E(-b*c,'cross_E',2*rb*rc-e*e-f*f)
 E(P,'L_count',lv=1);E(s,'F',lv=F);E(b*b,'X',lv=X);E(b*c,'Y',lv=Y);E(c*c,'Z',lv=Z);E(b,'Xodd',lv=X%2);E(c,'Zodd',lv=Z%2)
 G(c*d,'ordinary_degree_mass',lv=(1-F)*(Z-Z%2))
 if proper:G(-1,'reflection_max',lv=-(2*Z>2*c-alpha).astype(int))
 E(-b*b,'BBenergy',2*rb*rb,-X*X);E(-c*c,'CCenergy',2*rc*rc,-Z*Z);E(-b*c,'BCenergy',2*rb*rc,-Y*Y)
 E(0,'BB_BC',rb*(e+f),-X*Y);E(0,'CC_BC',rc*(e+f),-Z*Y);E(0,'BB_CC',2*e*f,-X*Z)
 for i,k in enumerate((b,c,P-a)):E(k,'point_cat'+str(i),qv=cat==i)
 E(u*b,'U-B_mass',qv=r);E(u*c,'U-C_mass',qv=q)
 E(0,'C_good_diagonals',lv=(1-F)*(Z%2),qv=-h*(cat==1));E(0,'E_good_diagonals',lv=(1-F)*(1-X%2-Z%2),qv=-h*(cat==2))
 E(-u*b,'UBenergy',2*ru*rb,qv=-r*r);E(-u*c,'UCenergy',2*ru*rc,qv=-q*q);E(0,'UB_UC',ru*(e+f),qv=-r*q)
 for i,(R,T,x,y,z) in enumerate([(rb,rb,b,b,b),(rc,rc,c,c,c),(e,f,b,c,0),(ra,ra,a,a,a),(rb+e,rb+f,a,b,b),(rc+e,rc+f,a,c,c),(ru,ru,u,u,u)]):
  for k in range(1,min(x,y)+1):G(k*min(P,x+y-k)-min(z,k),f'pollard_D{i}:{k}',np.minimum(R,k)+np.minimum(T,k))
 for i,(R,x,y) in enumerate([(X,b,b),(Y,b,c),(Z,c,c),(X+Y,a,b),(Y+Z,a,c),(X+2*Y+Z,a,a)]):
  for k in range(1,min(x,y)+1):G(k*min(P,x+y-k),f'pollard_L{i}:{k}',lv=np.minimum(R,k))
 for i,(R,x,y) in enumerate([(r,u,b),(q,u,c),(r+q,u,a)]):
  for k in range(1,min(x,y)+1):G(k*min(P,x+y-k),f'pollard_Q{i}:{k}',qv=np.minimum(R,k))
 # A97 near period growth and superlevel expansion.
 for ii,(R,nx,pr) in enumerate([(rc,c,proper),(ra,a,False),(rb,b,False),(ru,u,False)]):
  for k in range(1,nx):
   for l in range(k,nx-k):
    if pr or (P-1)*(nx-k-l)>nx*(nx-1):G(0,f'period{ii}:{k}:{l}',2*((R>=nx-k-l).astype(int)-(R>=nx-k)-(R>=nx-l)))
 data=[(0,(e,f),b*c,P-1,[(rb,b),(rc,c)]),(1,(X,),b*b,s,[(rb,b)]),(1,(Y,),b*c,s,[(rb,b),(rc,c)]),(1,(Z,),c*c,P,[(rc,c)]),(1,(X+Y,),a*b,s,[(ra,a),(rb,b)]),(1,(Y+Z,),a*c,P,[(ra,a),(rc,c)]),(1,(X+2*Y+Z,),a*a,P,[(ra,a)]),(2,(r,),u*b,P-a,[(ru,u),(rb,b)]),(2,(q,),u*c,P-b,[(ru,u),(rc,c)]),(2,(r+q,),u*a,P-b,[(ru,u),(ra,a)])]
 for ii,(block,values,mass,supp,sets) in enumerate(data):
  for k in range(2,(mass+supp-1)//supp+1):
   for l in range(1,k):
    if supp==P and P*(k-l)<=mass:continue
    for jj,(R0,nx) in enumerate(sets):
     v=[-2*(R0>=nx-l).astype(int),0,0];v[block]=v[block]+sum((val>=k-l).astype(int)-(val>=k) for val in values);G(0,f'level{ii}:{k}:{l}:{jj}',*v)
 if extra:
  # New reflection-level inequalities. Difference of two reflection labels is near period.
  for ii,(R,nx,V,guaranteed) in enumerate([(rb,b,X,(b*b+s-1)//s),(rc,c,Z,(c*c+P-1)//P),(rc,c,Z*(1-F),(c*d+u-1)//u)]):
   for k in range(1,nx+1):
    for j in range(k,nx+1):
     rad=2*nx-k-j
     if rad>=nx or not ((ii in (1,2) and proper) or (P-1)*(nx-rad)>nx*(nx-1)):continue
     if k==j:
      # Empty set case still valid; CD for nonempty.
      G(0,f'refl{ii}:{k}:{j}',2*(R>=nx-rad).astype(int),-2*(V>=k).astype(int)+0) # +1 constant? see equation: |P|=1+2D >=2E-1 -> 2D-2E>=-2
      K[-1]=-2
     elif k<=guaranteed and j<=guaranteed:
      G(-2,f'refl{ii}:{k}:{j}',2*(R>=nx-rad).astype(int),-(V>=k).astype(int)-(V>=j).astype(int))
     elif k<=guaranteed:
      # if E_j empty, |E_k| can exceed |P_rad|, so omit.
      pass
  # New triple coupling. Direction transition matrix, categories B,C,O.
  size=[b,c,P-a]
  T=[[rb,e,b-rb-e],[f,rc,c-f-rc],[b-rb-f,c-e-rc,P-2*a+ra]]
  rep=[[X,Y,b-X-Y],[Y,Z,c-Y-Z],[b-X-Y,c-Y-Z,P-2*a+X+2*Y+Z]]
  center=[X%2,Z%2,1-X%2-Z%2]
  for k,nk in enumerate(size):
   inbound=[T[i][k] for i in range(3)];outbound=T[k]
   lo=[[np.maximum(0,inbound[i]+outbound[j]-nk) for j in range(3)] for i in range(3)]
   hi=[[np.minimum(inbound[i],outbound[j]) for j in range(3)] for i in range(3)]
   if k==1:
    hi[0][2]=np.where((e>0)&(rc+f==g),0,hi[0][2]);hi[2][0]=np.where((f>0)&(rc+e==g),0,hi[2][0]);
    cap=np.maximum(0,rc-1);cap=np.where((rc>0)&(rc==max(0,2*d-u)),0,cap);cap=np.where((rc>0)&(rc==max(0,2*d-u)+1),np.minimum(cap,rc//2),cap);hi[1][1]=np.minimum(hi[1][1],cap)
    # Iterated row/column margin consistency for the entry capacities.
    for _ in range(3):
     for i in range(3):
      for j in range(3):
       lo[i][j]=np.maximum(lo[i][j],np.maximum(inbound[i]-sum(hi[i][l] for l in range(3) if l!=j),outbound[j]-sum(hi[l][j] for l in range(3) if l!=i)))
       hi[i][j]=np.minimum(hi[i][j],np.minimum(inbound[i]-sum(lo[i][l] for l in range(3) if l!=j),outbound[j]-sum(lo[l][j] for l in range(3) if l!=i)))
    bad=np.zeros(len(D),dtype=bool)
    for i in range(3):
     for j in range(3):bad|=lo[i][j]>hi[i][j]
    G(0,'triple_local_feasible',-bad.astype(int))
   for i in range(3):
    for j in range(i,3):
     if i==j:
      val=center[k]*(rep[i][i]-(k==i));low=lo[i][i];high=hi[i][i]
     else:
      val=2*center[k]*rep[i][j];low=lo[i][j]+lo[j][i];high=hi[i][j]+hi[j][i]
     G(0,f'triple_lo:{k}:{i}:{j}',-2*low,lv=val);G(0,f'triple_hi:{k}:{i}:{j}',2*high,lv=-val)
 return np.array(eq),np.array(ge),np.array(B),np.array(K),enames+names,(D,L,Q)

def certify(M,N,b,k,names,profiles):
 from scipy.optimize import linprog
 from scipy.sparse import csr_matrix
 A=np.vstack([M,N]);rhs=np.r_[b,k];me=len(b)
 mat=np.vstack([M,-M,N]);rh=np.r_[b,-b,k]
 sol=linprog(np.ones(len(rh)),A_ub=csr_matrix(mat.T),b_ub=np.zeros(A.shape[1]),A_eq=rh.reshape(1,-1),b_eq=[1],bounds=(0,None),method='highs',options={'time_limit':30})
 if sol.status!=0:return None
 weights=np.r_[sol.x[:me]-sol.x[me:2*me],sol.x[2*me:]]
 offsets=np.cumsum([0]+[len(x) for x in profiles]);count_rows=[names.index('D_count'),names.index('L_count')]+[names.index('point_cat'+str(i)) for i in range(3)]
 for scale in [10**5,10**7,10**9,10**11]:
  coeff=np.rint(weights*scale).astype(np.int64);coeff[me:]=np.maximum(0,coeff[me:]);nz=np.flatnonzero(coeff)
  if sum(abs(int(coeff[i]))*int(np.max(abs(A[i]))) for i in nz)>=2**62:continue
  val=coeff[nz]@A[nz].astype(np.int64)
  for j,idx in enumerate(count_rows[:2]):
   if offsets[j]==offsets[j+1]:continue
   delta=max(0,int(np.max(val[offsets[j]:offsets[j+1]])));coeff[idx]-=delta;val[offsets[j]:offsets[j+1]]-=delta
  for j,idx in enumerate(count_rows[2:]):
   mask=profiles[2][:,2]==j
   if not np.any(mask):continue
   delta=max(0,int(np.max(val[offsets[2]:][mask])));coeff[idx]-=delta;val[offsets[2]:][mask]-=delta
  if np.max(val)<=0 and sum(int(x)*int(v) for x,v in zip(rhs,coeff))>0:
   return {str(i):int(coeff[i]) for i in np.flatnonzero(coeff)}
 return None

# (b,c,s,d) -> (# nonzero unordered support directions upper bound, max r_C lower bound).
RESIDUAL = {
 (8,12,33,11):(12,9), (9,11,33,10):(13,8), (9,11,34,10):(13,7),
 (9,12,34,10):(14,9), (9,13,36,11):(12,12), (9,13,37,11):(12,11),
 (9,14,37,11):(15,11), (10,10,34,9):(13,7), (10,11,35,10):(11,9),
 (10,11,36,10):(11,8), (10,11,37,10):(11,7), (10,12,37,10):(13,9),
 (10,13,37,10):(13,11), (11,10,36,9):(11,7), (11,10,37,9):(12,6),
 (11,11,37,9):(13,8), (12,9,36,8):(11,6), (12,10,40,9):(9,5),
 (12,10,41,9):(10,5), (12,11,41,9):(12,7), (12,12,41,9):(13,8),
 (13,9,39,8):(8,5), (14,9,41,8):(8,5), (14,9,42,8):(8,5),
}

def key(row,proper):return ','.join(map(str,row))+':'+str(int(proper))

def exact_check(M,N,b,k,cert):
 A=np.vstack([M,N]);rhs=np.r_[b,k];me=len(b)
 ii=[];vv=[]
 for i,v in cert.items():
  j=int(i);assert str(j)==i and type(v)==int and 0<=j<len(rhs)
  assert j<me or v>=0
  ii.append(j);vv.append(v)
 assert len(ii)==len(set(ii)) and ii
 assert sum(int(rhs[i])*v for i,v in zip(ii,vv))>0
 # Absolute-value bound ensures every product and partial sum fits int64.
 assert sum(abs(v)*int(np.max(abs(A[i]))) for i,v in zip(ii,vv))<2**62
 assert int(np.max(np.array(vv,dtype=np.int64)@A[ii].astype(np.int64)))<=0

def one(args):
 row,proper,old=args;M,N,b,k,names,prof=model(row,proper,True);D,L,Q=prof
 if proper and row in RESIDUAL:
  supp,mr=RESIDUAL[row];nd=len(D);n=M.shape[1]
  support=np.r_[(D[:,1]>0).astype(np.int32),np.zeros(n-nd,dtype=np.int32)]
  NN=np.vstack([N,support]);kk=np.r_[k,supp+1]
  cc=old['support'] if old is not None else certify(M,NN,b,kk,names+['support_at_least'],prof)
  assert cc is not None,(row,'support');exact_check(M,NN,b,kk,cc)
  mask=np.r_[D[:,1]<mr,np.ones(n-nd,dtype=bool)];rp=(D[D[:,1]<mr],L,Q)
  mc=old['correlation'] if old is not None else certify(M[:,mask],N[:,mask],b,k,names,rp)
  assert mc is not None,(row,'correlation');exact_check(M[:,mask],N[:,mask],b,k,mc)
  return key(row,proper),{'support':cc,'correlation':mc}
 if not len(D):
  assert old is None or old=='empty';return key(row,proper),'empty'
 cc=old if old is not None else certify(M,N,b,k,names,prof)
 assert isinstance(cc,dict),(row,proper,'uncertified')
 exact_check(M,N,b,k,cc);return key(row,proper),cc

def run_search():
 here=Path(__file__).resolve().parent
 R=sorted(RESIDUAL)
 inp=''.join(' '.join(map(str,[i,*row,2*RESIDUAL[row][0]+1,RESIDUAL[row][1]]))+'\n' for i,row in enumerate(R))
 with tempfile.TemporaryDirectory() as td:
  binary=Path(td)/'search';subprocess.run(['g++','-std=c++17','-O3',str(here/'ordinary-prime-59-agent113.cpp'),'-o',str(binary)],check=True)
  out=subprocess.run([str(binary)],input=inp,text=True,capture_output=True,check=True).stdout
 print(out,end='');done=[x for x in out.splitlines() if x.startswith('DONE ')];w=[x for x in out.splitlines() if x.startswith('WITNESS ')]
 assert len(done)==24 and len(w)==2
 assert sum(int(x.split('solutions=')[1].split()[0]) for x in done)==2
 i=R.index((12,10,41,9));assert all(x.startswith(f'WITNESS {i} ') for x in w)
 want={tuple(range(18,30)),tuple(range(39,51))};got=set()
 for x in w:
  B=tuple(map(int,x.split(' B={')[1].split('}')[0].split(',')));C=tuple(map(int,x.split(' C={')[1].split('}')[0].split(',')));S=set(map(int,x.split(' S={')[1].split('}')[0].split(',')))
  assert C==tuple(range(10));assert len(B)==12 and not set(B)&set(C)
  actual={(a+b)%59 for a in B+C for b in B};assert actual==S and len(S)==41
  assert min(sum((x+y)%59 not in S for y in C if y!=x) for x in C)==9
  got.add(B)
 assert got==want
 return done,w

def main():
 ap=argparse.ArgumentParser();g=ap.add_mutually_exclusive_group(required=True);g.add_argument('--generate',type=Path);g.add_argument('--verify',type=Path);ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args()
 rr=list(simple_rows());assert len(rr)==1084 and set(RESIDUAL)<=set(rr)
 old=json.loads(args.verify.read_text()) if args.verify else None
 keys={key(r,p) for r in rr for p in (True,False)}
 if old is not None:assert set(old)==keys
 jobs=[(r,p,None if old is None else old[key(r,p)]) for r in rr for p in (True,False)]
 result={}
 with Pool(args.jobs) as pool:
  for i,(k,v) in enumerate(pool.imap_unordered(one,jobs,chunksize=1)):
   assert k not in result;result[k]=v
   if (i+1)%200==0:print('checked',i+1,flush=True)
 assert set(result)==keys
 num_empty=sum(v=='empty' for v in result.values());num_bound=sum(isinstance(v,dict) and 'support' in v for v in result.values())
 assert num_empty==42 and num_bound==24
 print('PASS 1084 rows, 2168 branches, 42 empty, 2102 integer exclusions, 24 residuals, 48 integer bounds',flush=True)
 if args.generate:args.generate.write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
 run_search()
 print('PASS M(C59)=108/41; one simultaneous affine equality orbit')
if __name__=='__main__':main()
