#!/usr/bin/env python3
"""Exact certificate for the Lee--Noel limit. Python 3, numpy, sympy.
No optimization solver is needed. The numerical inverse proposal is accepted
only after a rigorous rational interval Neumann-series test.
Run from any directory; the adjacent data and balanced_cut_agent22.py are needed.
"""
import base64,gzip,hashlib,itertools as it,json,math,time
from pathlib import Path
from fractions import Fraction as Q
from functools import reduce
import numpy as np
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from balanced_cut_agent22 import capacities,red,R0,R1,main as scalar_checks

PTH=Path(__file__).resolve().parent
R,a,w=ring('a,w',QQ); b=1-a;q=a*a+(1-w)*b*b
S,u,v=ring('u,v',QQ)
AC=Q('.433767141997');WC=Q('.234482811501');HA=Q('.000040');HW=Q('.000010')
QL=Q('.4335911');QH=Q('.4335964')

def pairs(n):return list(it.combinations(range(n),2))
def mat(n,z):
 M=[[0]*n for _ in range(n)]
 for i,(j,k) in enumerate(pairs(n)):M[j][k]=M[k][j]=(z>>i)&1
 return M
def mask(M,vs):return sum(M[vs[i]][vs[j]]<<k for k,(i,j) in enumerate(pairs(len(vs))))
def orbits(n,t=0):
 lookup={};ps=[tuple(range(t))+v for v in it.permutations(range(t,n))]
 for z in range(1<<(n*(n-1)//2)):
  if z in lookup:continue
  M=mat(n,z);orb={mask(M,v) for v in ps};assert min(orb)==z and not any(k in lookup for k in orb);lookup.update((k,z) for k in orb)
 assert len(lookup)==1<<(n*(n-1)//2)
 return lookup

def poly(p):return R.from_dict({(i,j):QQ(n,d) for i,j,n,d in p})
def qr(x):return QQ(int(x.numerator),int(x.denominator)) if hasattr(x,'numerator') else QQ(int(x))
def support(M):
 for n in range(7):
  for C in it.combinations(range(6),n):
   T=[i for i in range(6) if i not in C]
   if any(not M[i][j] for i,j in it.combinations(C,2)) or any(M[i][j] for i in C for j in T):continue
   if any(not(M[i][j] or M[i][k] or M[j][k]) for i,j,k in it.combinations(T,3)):continue
   return True
 return False

def hostdata(groups):
 look={n:orbits(n) for n in range(7)};reps=sorted(set(look[6].values()));assert len(reps)==156
 Ms=[mat(6,z) for z in reps];supp=np.array([support(M) for M in Ms]);assert sum(supp)==57
 orders={n:list(it.permutations(range(6),n)) for n in range(7)}
 stats=[]
 for M in Ms:
  ds=[sum(r) for r in M];d=QQ(sum(k*(k-1) for k in ds),120);A=QQ(sum((1-M[i][j])*(1-M[i][k])*(1-M[j][k]) for i,j,k in orders[3]),120);qq=QQ(sum(ds),30);B=QQ(sum(M[i][j]*M[i][k]*M[j][k] for i,j,k in orders[3]),120);assert A+B==1-3*qq+3*d;stats.append((qq,d,A,B))
 zlist=[];X=[]
 for j in [0,2,3,4]:
  types=sorted(set(look[j].values()));ix={z:k for k,z in enumerate(types)};P=np.zeros((156,len(types)),dtype=np.int64);E=P.copy()
  for h,M in enumerate(Ms):
   for vv in orders[j+2]:
    k=ix[look[j][mask(M,vv[:j])]];P[h,k]+=1;E[h,k]+=M[vv[j]][vv[j+1]]
  for k,z in enumerate(types):zlist.append((j,z));X.append((E[:,k],P[:,k],len(orders[j+2])))
 mom=[]
 for key,flags,_ in groups:
  t,m,typ=key;assert t>=1 and m>=1 and t+2*m<=6;lu=orbits(t+m,t);actual=sorted(set(c for z,c in lu.items() if mask(mat(t+m,z),tuple(range(t)))==typ));assert actual==flags
  ix={z:i for i,z in enumerate(flags)};lu={z:ix[c] for z,c in lu.items() if c in ix};C=np.zeros((156,len(flags),len(flags)),dtype=np.int64)
  for h,M in enumerate(Ms):
   for vv in orders[t+2*m]:
    if mask(M,vv[:t])!=typ:continue
    i=lu[mask(M,vv[:t+m])];j=lu[mask(M,vv[:t]+vv[t+m:])];C[h,i,j]+=1
  assert np.all(C==C.transpose(0,2,1)) and int(C.max())<=720
  mom.append(C)
 return reps,supp,stats,zlist,X,mom

def objective(a,w,stats):
 b=1-a;q=a*a+(1-w)*b*b;fa=3*(1-q-4*a+6*a*a);e_num=(a-q)**2+2*a*b*(a-q);e_den=-fa*b*b;A0=3*a*(1-q-2*a*b);Vnum=a*(a-q)**2
 return e_den,e_num,[e_den*(D-q*q)-(-fa*b)*Vnum+e_num*(A-A0) for _,D,A,_ in stats]

def support_columns(groups,mom,X,supp):
 inds=np.where(supp)[0];cols=[]
 for E,P,n in X:cols.append([R(QQ(int(E[h]),n))-q*QQ(int(P[h]),n) for h in inds])
 for (key,flags,B0),M in zip(groups,mom):
  t,m,typ=key;d=len(B0[0]);Bs=[[poly(p) for p in row] for row in B0];den=math.perm(6,t+2*m);sparse=[[(i,row[j]) for i,row in enumerate(Bs) if row[j]] for j in range(d)]
  for i,j in it.combinations_with_replacement(range(d),2):
   col=[R.zero]*len(inds)
   for k,bk in sparse[i]:
    for l,bl in sparse[j]:
     p=bk*bl*QQ(1 if i==j else 2,den);counts=M[inds,k,l]
     for h in np.where(counts!=0)[0]:col[h]+=p*int(counts[h])
   cols.append(col)
 return cols

def deg(p):return max(map(sum,p.monoms())) if p else -1
def reduce_row(r):
 nz=[p for p in r if p];assert nz;g=nz[0].monic()
 for p in nz[1:]:
  if g.is_ground:break
  g=g.gcd(p)
 if not g.is_ground:r=[p.exquo(g) if p else R.zero for p in r]
 c=next(p.LC for p in r if p);return [p/c for p in r]

def left_null(cols,ys,piv):
 ns=len(ys);n=len(piv);assert ns==57 and n==38
 C=[]
 for j in piv:
  nz=[p for p in cols[j] if p];g=reduce(lambda x,y:x.gcd(y),nz);C.append([p.exquo(g) for p in cols[j]])
 A=[[C[j][i] for j in range(n)]+[R(int(i==j)) for j in range(ns)] for i in range(ns)];rows=list(range(ns))
 for k in range(n):
  best=None
  for j in range(k,n):
   nz=[i for i in range(k,ns) if A[i][j]]
   for i in nz:
    p=A[i][j];rn=sum(bool(A[i][l]) for l in range(k,n));key=(deg(p),len(p),(len(nz)-1)*(rn-1),len(nz),rn)
    if best is None or key<best[0]:best=(key,i,j)
  assert best is not None
  _,i,j=best;A[k],A[i]=A[i],A[k];rows[k],rows[i]=rows[i],rows[k]
  if j!=k:
   for r in A:r[k],r[j]=r[j],r[k]
  p=A[k][k]
  for i in range(k+1,ns):
   f=A[i][k]
   if not f:continue
   g=p.gcd(f);pp=p.exquo(g);ff=f.exquo(g);rr=[R.zero]*k+[pp*A[i][j]-ff*A[k][j] for j in range(k,n+ns)];assert not rr[k];A[i]=reduce_row(rr)
  print('null pivot',k,'degree',deg(p),flush=True)
 N=[r[n:] for r in A[n:]];nonp=rows[n:];assert len(N)==19
 for i,row in enumerate(N):
  assert row[nonp[i]] and all(not row[j] for j in nonp if j!=nonp[i]) and all(not x for x in A[n+i][:n]);nz=[(h,p) for h,p in enumerate(row) if p]
  for j,col in enumerate(cols):assert not sum((p*col[h] for h,p in nz if col[h]),R.zero),('null identity',i,j)
  assert not sum((p*ys[h] for h,p in nz if ys[h]),R.zero),('objective identity',i)
  print('exact null row',i,'PASS',flush=True)
 return N,nonp

def ab(p):return sum((abs(c) for c in p.values()),QQ.zero)
def const(p):return p.get((0,0),QQ.zero)
def low(p):return const(p)-(ab(p)-abs(const(p)))
def high(p):return const(p)+(ab(p)-abs(const(p)))
def sqrtup(x,scale=10**14):
 assert x>=0;n=int(x.numerator);d=int(x.denominator);j=math.isqrt(n*scale*scale//d)
 if j*j*d<n*scale*scale:j+=1
 return QQ(j,scale)
def matmul(A,B):
 assert len(A[0])==len(B);Bt=list(zip(*B));return [[sum((x*y for x,y in zip(r,c) if x and y),S.zero) for c in Bt] for r in A]
def inverse_lower(T):
 n=len(T);Z=[[QQ.zero]*n for _ in range(n)]
 for i in range(n):
  assert T[i][i]>0 and all(not T[i][j] for j in range(i+1,n));Z[i][i]=1/T[i][i]
  for j in range(i):Z[i][j]=-sum((T[i][k]*Z[k][j] for k in range(j,i)),QQ.zero)/T[i][i]
 return Z

def exact_box(data,groups,supp,stats,X,mom,N,nonp):
 _,powers,DEN,xd,Td,zd=data['box'];piv=data['pivots'];rowp=data['row_pivots'];assert len(piv)==len(rowp)==38
 a=S(qr(AC))+qr(HA)*u;w=S(qr(WC))+qr(HW)*v;b=1-a;q=a*a+(1-w)*b*b
 assert low(a)>0 and high(a)<1 and low(w)>0 and high(w)<QQ(1,2)
 ap=[a**i for i in range(81)];wp=[w**i for i in range(81)]
 def shift(p):return sum((c*ap[i]*wp[j] for (i,j),c in p.items()),S.zero)
 for i,row in enumerate(N):
  p=shift(row[nonp[i]]);assert low(p)>0 or high(p)<0,('null diagonal',i)
 print('null rank uniform PASS',flush=True)
 nx=len(X);nraw=nx+sum(len(B[0])*(len(B[0])+1)//2 for _,_,B in groups)
 assert DEN>0 and len(Td)==len(groups) and len(zd)==len(powers) and all(len(r)==nraw for r in zd) and len(xd)==nx
 Z=[sum((QQ(zd[k][j],DEN)*u**i*v**l for k,(i,l) in enumerate(powers) if zd[k][j]),S.zero) for j in range(nraw)]
 pred=[S.zero]*156;Lcols={};psdmargins=[];off=nx
 for j,(E,P,n) in enumerate(X):
  col=[S(QQ(int(e),n))-q*QQ(int(p),n) for e,p in zip(E,P)];base=S(QQ(xd[j],DEN))+Z[j]
  if j in piv:Lcols[j]=col
  for h,c in enumerate(col):
   if c:pred[h]+=c*base
 for ((key,flags,B0),counts,T0) in zip(groups,mom,Td):
  t,m,typ=key;d=len(B0[0]);f=len(B0);T=[[QQ(x,DEN) for x in row] for row in T0];assert len(T)==d and all(len(r)==d for r in T);Ti=inverse_lower(T)
  zz=[[S.zero]*d for _ in range(d)];pairs0=list(it.combinations_with_replacement(range(d),2));n=len(pairs0)
  for k,(i,j) in enumerate(pairs0):zz[i][j]=zz[j][i]=Z[off+k]
  norm=sum((sqrtup(sum((p.get(tuple(ij),QQ.zero)**2 for row in zz for p in row),QQ.zero)) for ij in powers),QQ.zero);assert norm<1
  corr=QQ.zero
  for k,(i,j) in enumerate(pairs0):
   if off+k not in piv:continue
   vi=sum((row[i]**2 for row in Ti),QQ.zero);vj=sum((row[j]**2 for row in Ti),QQ.zero);corr+=vi if i==j else 2*sqrtup(vi*vj)
  psdmargins.append((key,1-norm,corr));Mrel=[[zz[i][j]+int(i==j) for j in range(d)] for i in range(d)];M=matmul(matmul(T,Mrel),list(zip(*T)));B=[[shift(poly(p)) for p in row] for row in B0];C=matmul(matmul(B,M),list(zip(*B)));den=math.perm(6,t+2*m)
  for i in range(f):
   for j in range(i,f):
    if not C[i][j]:continue
    pp=C[i][j]*QQ(1 if i==j else 2,den)
    for h in np.where(counts[:,i,j]!=0)[0]:pred[h]+=pp*int(counts[h,i,j])
  cols=[[(i,row[j]) for i,row in enumerate(B) if row[j]] for j in range(d)]
  for k,(i,j) in enumerate(pairs0):
   if off+k not in piv:continue
   col=[S.zero]*156
   for p,bp in cols[i]:
    for s,bs in cols[j]:
     pp=bp*bs*QQ(1 if i==j else 2,den)
     for h in np.where(counts[:,p,s]!=0)[0]:col[h]+=pp*int(counts[h,p,s])
   Lcols[off+k]=col
  off+=n;print('box block',key,'norm',float(norm),flush=True)
 assert off==nraw and set(Lcols)==set(piv)
 e_den,e_num,Ys=objective(a,w,stats);assert low(e_den)>0 and low(e_num)>0;Res=[Y-e_den*p for Y,p in zip(Ys,pred)]
 rows=np.where(supp)[0][rowp];n=len(piv);P=[[Lcols[j][h] for j in piv] for h in rows]
 # This approximate inverse is just a proposal; all subsequent inequalities exact.
 Pr=np.linalg.inv(np.array([[float(const(x)) for x in row] for row in P]));den=10**12;Inv=[[QQ(int(round(x*den)),den) for x in row] for row in Pr];IP=matmul(Inv,P);err=max(sum((ab(IP[i][j]-int(i==j)) for j in range(n)),QQ.zero) for i in range(n));assert err<1
 IR=matmul(Inv,[[Res[h]] for h in rows]);delta=max(ab(row[0]) for row in IR)/(low(e_den)*(1-err));print('inverse error',float(err),'correction',float(delta),flush=True)
 for key,margin,corr in psdmargins:assert margin>corr*delta,('PSD',key)
 print('ALL PSD PASS: minimum relative margin',float(min(m-c*delta for _,m,c in psdmargins)),flush=True)
 mn=None
 for h in np.where(~supp)[0]:
  r=low(Res[h])-high(e_den)*delta*sum((ab(Lcols[j][h]) for j in piv),QQ.zero);assert r>0,('off-support',h);mn=r if mn is None else min(mn,r)
 print('ALL OFF-SUPPORT PASS: minimum normalized margin',float(mn/high(e_den)),flush=True)
 # Equality classification: exact column-span checks, by cross multiplication.
 beta=b*(1-w)
 for key,flags,B0 in groups:
  if key not in [(1,2,0),(2,1,1)]:continue
  t,m,z=key;B=[[shift(poly(p)) for p in row] for row in B0];d=len(B[0]);vec=[]
  for f0 in flags:
   M=mat(t+m,f0)
   if t==1:k=M[0][1]+M[0][2];vec.append(S(int(k==2))-(a+beta)*QQ(k,2)+a*beta)
   else:vec.append(S(M[0][2]-M[1][2]))
  ii=[next(i for i,row in enumerate(B) if row[j] and sum(map(bool,row))==1) for j in range(d)];ds=[B[i][j] for j,i in enumerate(ii)];assert all(low(p)>0 or high(p)<0 for p in ds);denprod=math.prod(ds)
  for row,y in zip(B,vec):assert sum((vec[i]*x*math.prod(ds[:j]+ds[j+1:]) for j,(i,x) in enumerate(zip(ii,row)) if x),S.zero)==y*denprod
  print('equality span PASS',key,flush=True)
 print('PARAMETRIC SHARP INEQUALITY PASS',flush=True)

def outer(data,groups,supp,stats,zlist,X,mom):
 keys=[tuple(k) for k,_,_ in groups];flags=[f for _,f,_ in groups];mom=list(mom);keys.insert(0,(1,1,0));flags.insert(0,[0,1]);M=np.zeros((156,2,2),dtype=np.int64)
 for h,z in enumerate(sorted(set(orbits(6).values()))):
  G=mat(6,z)
  for i,j,k in it.permutations(range(6),3):M[h,G[i][j],G[i][k]]+=1
 mom.insert(0,M);expected=[(Q('.43255'),Q('.43358')),(Q('.43358'),Q('.43359')),(Q('.43359'),QL),(QH,Q('.4336'))];assert len(data)==len(expected)
 for cert,(l,h) in zip(data,expected):
  assert Q(cert['lo'])==l and Q(cert['hi'])==h
  ul=capacities(l,R0)[0].h;uh=capacities(h,R0)[0].h;cl=capacities(l,R1)[1].h;ch=capacities(h,R1)[1].h;su=(uh-ul)/(h-l);sc=(ch-cl)/(h-l);bu=ul-su*l;bc=cl-sc*l;den=cert['weight_den'];vd=cert['vector_den'];assert den>0 and vd>0
  wa,wb=[Q(z,den) for z in cert['capacity_weights']];assert wa>=0 and wb>=0 and wa+wb>0
  mats={};ics=[]
  for j,z,s,k in cert['q_constraints']:
   assert s in (0,1) and k>0;ics.append((zlist.index((j,z)),s,Q(k,den)))
  for t,m,z,vec,k in cert['square_terms']:
   j=keys.index((t,m,z));d=len(flags[j]);assert k>0 and len(vec)==d;C=mats.setdefault(j,[[0]*d for _ in range(d)])
   for i in range(d):
    for p in range(d):C[i][p]+=k*vec[i]*vec[p]
  mn=None
  for idx,(qq,D,A,B) in enumerate(stats):
   qq,A,B=(Q(int(z.numerator),int(z.denominator)) for z in (qq,A,B));res=wa*(A-bu-su*qq)+wb*(B-bc-sc*qq)
   for j,s,k in ics:
    E,P,n=X[j];e,p=Q(int(E[idx]),n),Q(int(P[idx]),n);res-=k*(e-l*p if s==0 else h*p-e)
   for j,C in mats.items():
    t,m,_=keys[j];d=len(C);MM=mom[j][idx];res-=Q(sum(int(MM[i,p])*C[i][p] for i in range(d) for p in range(d)),den*vd*vd*math.perm(6,t+2*m))
   assert res>0,('outer',l,h,idx);mn=res if mn is None else min(mn,res)
  print('OUTER PASS',l,h,float(mn),flush=True)

def main():
 raw=gzip.decompress(base64.b64decode((PTH/'sharp_data.b64').read_bytes()));assert hashlib.sha256(raw).hexdigest()=='990ed1047f6bbfe133b618554d27834c21f3361cfdbb3c642c1fea5067f4712d';data=json.loads(raw);groups=[(tuple(k),f,B) for k,f,B in data['groups']]
 scalar_checks();al,ah=AC-HA,AC+HA;assert al>QH and red(ah,QL)<capacities(QL,R1)[0].l and red(al,QH)>capacities(QH,R0)[0].h;f=lambda a,q:(1-q-2*a*(1-a))/(1-a)**2;assert WC-HW<f(al,QH) and f(ah,QL)<WC+HW
 print('CENTRAL PARAMETER ENCLOSURE PASS',flush=True)
 reps,supp,stats,zlist,X,mom=hostdata(groups);outer(data['outer'],groups,supp,stats,zlist,X,mom)
 cols=support_columns(groups,mom,X,supp);assert len(cols)==1055;ys=objective(a,w,stats)[2];N,nonp=left_null(cols,[ys[i] for i in np.where(supp)[0]],data['pivots']);exact_box(data,groups,supp,stats,X,mom,N,nonp);print('COMPLETE CERTIFICATE PASS',flush=True)
if __name__=='__main__':main()
