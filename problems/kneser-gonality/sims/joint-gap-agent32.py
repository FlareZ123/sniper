"""Exact joint global/local distance-distribution and ordered-gap certificates.
Generate with NumPy/SciPy; replay uses only the Python standard library.
"""
from fractions import Fraction as Q
from math import comb,isqrt,ceil,floor
from functools import lru_cache
import json,sys
from pathlib import Path

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def polys(v,a,b):
 w=[C(a,j)*C(v-a,b-j) for j in range(min(a,b)+1)];pp=[];norms=[]
 for i in range(len(w)):
  x=[Q(C(j,i)) for j in range(len(w))]
  for p,norm in zip(pp,norms):
   c=sum(wj*p1*x1 for wj,p1,x1 in zip(w,p,x))/norm
   x=[x1-c*p1 for x1,p1 in zip(x,p)]
  norm=sum(wj*x1*x1 for wj,x1 in zip(w,x));assert norm>0;pp.append(x);norms.append(norm)
 return w,pp

class LP:
 def __init__(self,bounds):self.bounds=[(Q(l),Q(u)) for l,u in bounds];self.rows=[];self.rhs=[];self.n=len(bounds)
 def add(self,r,b):
  assert len(r)==self.n;self.rows.append(tuple(map(Q,r)));self.rhs.append(Q(b))
 def eq(self,r,b):self.add(r,b);self.add([-v for v in r],-b)
 def row(self,entries):
  r=[0]*self.n
  for j,v in entries:r[j]+=v
  return r
 def upper(self,c,dual):
  v=list(map(Q,c));b=Q(0)
  for i,s in dual:
   assert 0<=i<len(self.rows);w=Q(s,10**18) if isinstance(s,int) else Q(s);assert w>=0
   b+=w*self.rhs[i];v=[x-w*y for x,y in zip(v,self.rows[i])]
  return b+sum(max(x*l,x*u) for x,(l,u) in zip(v,self.bounds))
 def numeric(self,objective=None):
  import numpy as np
  from scipy.optimize import linprog
  # Float only proposes a dual; the rational box residual verifies it.
  scale=np.array([max(abs(float(l)),abs(float(u)),1.) for l,u in self.bounds]);mat=np.array(self.rows,dtype=float)*scale
  rhs=np.array(self.rhs,dtype=float);rs=np.maximum(np.max(np.abs(mat),axis=1),1.)
  bounds=[(float(l)/s,float(u)/s) for (l,u),s in zip(self.bounds,scale)]
  if objective is None:
   res=linprog(np.r_[np.zeros(self.n),1.],A_ub=np.c_[mat/rs[:,None],-np.ones(len(rs))],b_ub=rhs/rs,bounds=bounds+[(0,None)],method='highs')
   if not res.success or res.fun<=1e-10:return None,None
   c=[0]*self.n
  else:
   c=objective;res=linprog(-np.array(c,dtype=float)*scale,A_ub=mat/rs[:,None],b_ub=rhs/rs,bounds=bounds,method='highs');assert res.success,res.message
  dual=[[i,int(round(float(-z/s)*10**18))] for i,(z,s) in enumerate(zip(res.ineqlin.marginals,rs)) if z<-1e-16]
  bound=self.upper(c,dual)
  return dual,bound

@lru_cache(None)
def sparse(n,k,L):
 w,p=polys(n,k,k);bounds=[(0,min(L,x)) for x in w];bounds[k]=(1,1);lp=LP(bounds)
 for row in p[1:]:lp.add([-x/row[-1] for x in row],0)
 lp.add([1]*(k+1),L)
 return lp,[1]+[0]*k

@lru_cache(None)
def block_rows(v,a):
 b=a-1;wa,pa=polys(v,a,a);wb,pb=polys(v,b,b);wc,pc=polys(v,a,b);wc2=[C(b,j)*C(v-b,a-j) for j in range(b+1)]
 na,nb=a+1,b+1;za=[Q(0)]*na;zb=[Q(0)]*nb
 rows=[]
 for i in range(1,b+1):
  ha=[-x/pa[i][-1] for x in pa[i]];hb=[-x/pa[i][-1] for x in pb[i]];hc=[-x/pa[i][-1] for x in pc[i]]
  s=Q(isqrt(floor(pa[i][-1]/pb[i][-1]*10**36)),10**18);assert s>0
  rows += [ha+zb+zb,za+[x*s*s for x in hb]+zb]
  for j in range(-48,49):
   if j:
    th=Q(j,12)*s;rows.append(ha+[th*th*x for x in hb]+[2*th*x for x in hc])
 rows.append([-x/pa[a][-1] for x in pa[a]]+zb+zb)
 return wa,wb,wc,wc2,rows

def joint(n,k,L,lo,hi,amax,emax):
 a=k;b=k-1;na=a+1;nb=b+1;sz=na+2*nb;alpha=C(n-1,k-1);N=C(n,k);M=N-alpha;d=C(n-k,k)
 zlo=Q(alpha+1,hi)-1;zhi=Q(alpha+1,lo)-1;qlo=1-Q(1,lo);qhi=1-Q(1,hi)
 assert 1<=lo<=hi<=alpha+1
 wa,wb,wc,wc2,rows=block_rows(n-1,k)
 bounds=[(0,min(hi,w)) for w in wa]+[(0,min(qhi*w,qhi*(hi-1))) for w in wb]+[(0,min(w,qhi*w2,hi-1)) for w,w2 in zip(wc,wc2)]
 bounds += [(0,min(L,w)) for w in wa]+[(0,zhi*min(L,w)) for w in wb]+[(0,min(w,zhi*w2,L,zhi*L)) for w,w2 in zip(wc,wc2)]
 bounds[a]=(1,1);bounds[na+b]=(qlo,qhi);bounds[sz+a]=(1,1);bounds[sz+na+b]=(zlo,zhi)
 bounds[0]=(0,min(bounds[0][1],amax));bounds[sz]=(0,min(bounds[sz][1],amax))
 lp=LP(bounds);zz=[0]*sz
 for r in rows:lp.add(r+zz,0)
 for r in rows:lp.add(zz+r,0)
 A=[1]*na+[0]*(2*nb);B=[0]*na+[1]*nb+[0]*nb;CC=[0]*(na+nb)+[1]*nb
 lp.add(A+zz,hi);lp.add([-v for v in A]+zz,-lo)
 # B sum is t-2+1/t. Use difference from A, not independent large intervals.
 lp.add([x-y for x,y in zip(A,B)]+zz,2-Q(1,hi));lp.add([y-x for x,y in zip(A,B)]+zz,-2+Q(1,lo))
 lp.eq([y-x for x,y in zip(A,CC)]+zz,-1)
 for j in range(na):
  r=lp.row([(sz+j,1),(j,-1)])
  if j==0:lp.eq(r,0)
  else:lp.add(r,0)
 for j in range(nb):lp.add(lp.row([(sz+na+j,1),(na+j,-1)]),(Q(alpha+2,lo)-2)*wb[j])
 for j in range(nb):
  r=lp.row([(sz+na+nb+j,1),(na+nb+j,1)])
  if j==0:lp.eq(r,wc[j])
  else:lp.add(r,wc[j])
 lp.add(zz+[x+y for x,y in zip(A,CC)],L)
 # Use local diagonal for exact varying z, not zhi; B'_b=z.
 lp.add(lp.row([(sz+na+j,1) for j in range(nb)]+[(sz+na+nb+j,1) for j in range(nb)]+[(sz+na+b,-L)]),0)
 lp.add(lp.row([(sz,1),(sz+na+nb,2),(sz+na+b,-emax)]),emax)
 return lp

def gap(n,k,L,A,B,emax):
 N=C(n,k);alpha=C(n-1,k-1);p=Q(alpha+1,N);q=Q(k*(n-k),n*(n-1));d=C(n-k,k);r=Q(k,n-k);h=[Q(C(n-k-i,k-i),d) for i in range(k+1)]
 U=[]
 for m in range(1,n):
  rem=alpha+1;total=0
  for j in range(min(m,k),-1,-1):
   take=min(rem,C(m,j)*C(n-m,k-j));total+=j*take;rem-=take
  assert rem==0
  U.append(min((Q(total,N)-p*Q(m*k,n))/q,m*B,(n-m)*A))
 T=[[Q(min(l,m))-Q(l*m,n) for m in range(1,n)] for l in range(1,n)]
 P=[m*(n-m) for m in range(1,n)];v=p*(1-p)
 lp=LP([(0,A+B)]*(n-1)+[(0,n*v/q)]+[(0,v)]*(k-1));z=[0]*k
 for row,u in zip(T,U):lp.add(row+z,u)
 lp.add([-n*u for u in U]+[1]+[0]*(k-1),0)
 lp.add(P+[-1]+[-Q(i*(n-i+1),1)/q for i in range(2,k+1)],0)
 lp.add([0]*n+[r+(-1)**i*h[i] for i in range(2,k+1)],p*emax/d-(p*p-r*v))
 lp.eq([0]*(n-1)+[q/n]+[1]*(k-1),v)
 return lp

PAIRS=[(15,6,45,Q('.516'),Q('.9')),(18,7,65,Q('.299'),Q('.6')),(20,8,172,Q('.309'),Q('.8')),(22,9,472,Q('.329'),Q('.97')),(27,11,1911,Q('.208'),Q('.4'))]

def tmax(n,k,B):
 N=C(n,k);p=Q(C(n-1,k-1)+1,N);q=Q(k*(n-k),n*(n-1));return floor(N*(p*(1-Q(k,n))-q*B))

def generate(n,k,L,A,B):
 N=C(n,k);alpha=C(n-1,k-1);M=N-alpha;d=C(n-k,k);lam2=Q(C(n-k-2,k-2),d);cut=ceil(Q(M,d)/(1-lam2)/Q(k,n));cuts=[]
 while cut-1>L:
  lp,c=sparse(n,k,cut-1);dual,upper=lp.numeric(c);ub=Q(ceil(upper*10**7),10**7);new=ceil(Q(M,1)/(d-ub));assert new<cut;cuts.append([cut-1,str(ub),dual]);cut=new
 assert cut-1<=L
 a_lp,a_c=sparse(n-1,k,L);e_lp,e_c=sparse(n,k,L)
 ad,aa=a_lp.numeric(a_c);ed,ee=e_lp.numeric(e_c)
 # outward round to compact fixed rational bounds
 am=Q(ceil(aa*10**7),10**7);em=Q(ceil(ee*10**7),10**7)
 print('sparse',n,k,am,em,flush=True)
 # exact cap on negative affine coefficients via restricted Hoffman
 r=Q(k,n-k-1);p=Q(C(n-1,k-1)+1,C(n,k));dd=C(n-1-k,k)
 neg=((r+am/dd)/(1+r)-p)*Q(n-1,k);print('negative cap',float(neg),float(A),flush=True);assert neg<=A
 cap=tmax(n,k,B);b=C(n-k-1,k-1);start=max(1,b-L+2)
 print('cap',n,k,'t',start,cap,flush=True)
 certs=[];stack=[(start,cap)] if start<=cap else [];failed=[]
 while stack:
  lo,hi=stack.pop();lp=joint(n,k,L,lo,hi,am,em);dual,bound=lp.numeric()
  if dual is not None and bound<0:
   certs.append([lo,hi,dual]);print('PASS',lo,hi,'margin',float(-bound),flush=True)
  elif lo==hi:
   print('FAIL',lo,flush=True);failed.append(lo);break
  else:
   mid=(lo+hi)//2;stack.extend([(mid+1,hi),(lo,mid)])
 if failed:return None
 gd,gb=gap(n,k,L,A,B,em).numeric();print('gap',None if gb is None else float(gb),flush=True)
 if gb is None or gb>=0:gd=None
 return {'n':n,'k':k,'L':L,'A':str(A),'B':str(B),'amax':str(am),'emax':str(em),'ad':ad,'ed':ed,'cuts':cuts,'intervals':certs,'gap':gd}

def replay(rec):
 n,k,L=[rec[x] for x in ('n','k','L')];A,B,am,em=[Q(rec[x]) for x in ('A','B','amax','emax')]
 N=C(n,k);alpha=C(n-1,k-1);M=N-alpha;d=C(n-k,k);lam2=Q(C(n-k-2,k-2),d);cut=ceil(Q(M,d)/(1-lam2)/Q(k,n))
 for old,ub,dual in rec['cuts']:
  assert old==cut-1;lp,c=sparse(n,k,old);ub=Q(ub);assert lp.upper(c,dual)<=ub<d;cut=ceil(Q(M,1)/(d-ub))
 assert cut-1<=L
 a_lp,a_c=sparse(n-1,k,L);e_lp,e_c=sparse(n,k,L)
 assert a_lp.upper(a_c,rec['ad'])<=am;assert e_lp.upper(e_c,rec['ed'])<=em
 r=Q(k,n-k-1);p=Q(C(n-1,k-1)+1,C(n,k));dd=C(n-1-k,k)
 assert ((r+am/dd)/(1+r)-p)*Q(n-1,k)<=A
 cap=tmax(n,k,B);b=C(n-k-1,k-1);start=max(1,b-L+2)
 minmargin=None
 for lo,hi,dual in sorted(rec['intervals']):
  assert lo==start and hi>=lo;lp=joint(n,k,L,lo,hi,am,em);margin=-lp.upper([0]*lp.n,dual);assert margin>0
  minmargin=margin if minmargin is None else min(minmargin,margin);start=hi+1
 assert start>=cap+1
 print('PASS joint',n,k,'intervals',len(rec['intervals']),'B',B,'minimum margin',float(minmargin) if minmargin else None,flush=True)
 if rec['gap'] is not None:
  lp=gap(n,k,L,A,B,em);margin=-lp.upper([0]*lp.n,rec['gap']);assert margin>0;print('PASS gap',n,k,'margin',float(margin),flush=True)

if __name__=='__main__':
 if sys.argv[1]=='generate':
  n,k,L,A,B=next(x for x in PAIRS if x[0]==int(sys.argv[2]));B=Q(sys.argv[3]) if len(sys.argv)>3 else B
  rec=generate(n,k,L,A,B)
  if rec:
   Path('cert-'+str(n)+'.json').write_text(json.dumps(rec,separators=(',',':'))+'\n');replay(rec)
 else:
  for path in sys.argv[2:]:replay(json.loads(Path(path).read_text()))
