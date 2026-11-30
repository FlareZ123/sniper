#!/usr/bin/env python3
"""Exact local orbit rounding and componentwise PSD retention. --generate proposes rational certificates with SciPy."""
from fractions import Fraction as Q
from itertools import combinations,product
from math import comb,lcm
from collections import defaultdict,Counter
from functools import lru_cache
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
import json,sys
HERE=Path(__file__).resolve().parent
spec=spec_from_file_location('psd',HERE/'psd-kneser-agent17.py');psd=module_from_spec(spec);spec.loader.exec_module(psd);j=psd.j
DATA=HERE/'local-retention-kneser-agent17.json'

@lru_cache(None)
def pts(l):
 m=5;X=list(combinations(range(m),l));t=len(X);q=Q(l*(m-l),m*(m-1));out=set()
 for f in product([0,1],repeat=t):
  e=sum(f);a=tuple((Q(sum(v for v,x in zip(f,X) if j in x),t)-Q(e*l,t*m))/q for j in range(m));v=Q(e*(t-e),t*t)/q
  out.add((a,v))
 return list(out)

@lru_cache(None)
def orbit_points(k,n):
 q=Q(k*(n-k),n*(n-1));m=5
 w1=sum(Q(comb(m,l)*comb(n-m,k-l),comb(n,k))*Q(l*(m-l),m*(m-1))/q for l in [1,4]);w2=1-w1
 out={}
 for a,u in pts(1):
  for b,v in pts(2):
   x=tuple(w1*s+w2*t for s,t in zip(a,b));x=x[:2]+tuple(sorted(x[2:]));y=w1*u+w2*v
   out[x]=min(y,out.get(x,y))
 den=lcm(*(x.denominator for a,v in out.items() for x in (*a,v)))
 groups=defaultdict(list)
 for a,v in out.items():
  x=tuple(int(u*den) for u in a);y=int(v*den);groups[x[1]-x[0]].append((x,y,sum(z*z for z in x)))
 return den,groups

def orbit_gap(k,n,e,beta):
 den,groups=orbit_points(k,n);ds=sorted(groups);limit=beta.numerator*den*den//beta.denominator
 for d in ds:
  if e*den<=d<=(1-e)*den:
   for a,v,aa in groups[d]:
    if v*den-aa<=limit:return False
 for bnd in [e,1-e]:
  for d in ds:
   if d>=bnd*den:break
   for dd in ds:
    if dd<=bnd*den:continue
    t=(bnd*den-d)/(dd-d);s=t.numerator;r=t.denominator-s;D=r+s
    limit=beta.numerator*den*den*D*D//beta.denominator
    aa=[(a,v*den*D*r-r*r*sq) for a,v,sq in groups[d]]
    bb=[(b,v*den*D*s-s*s*sq) for b,v,sq in groups[dd]]
    cross=2*r*s
    for a,u in aa:
     a0,a1,a2,a3,a4=a
     for b,v in bb:
      if u+v-cross*(a0*b[0]+a1*b[1]+a2*b[2]+a3*b[3]+a4*b[4])<=limit:return False
 return True

class KDeep(psd.KPSD):
 def target(self):
  u=j.ceilq(Q(self.M,self.d)/(self.g0*self.p0));x=u
  for _ in range(2):
   e=self.sparse(x-1)
   if e>=1:break
   z=j.ceilq(Q(self.M,self.d)/(1-e))
   if z>=x:break
   x=z
  return x

def rounded(g,delta,eps):
 k,n=g.k,g.n;p=g.p;p0=g.p0;q=Q(k*(n-k),n*(n-1));q2=Q(k*(k-1)*(n-k)*(n-k-1),n*(n-1)*(n-2)*(n-3))
 if eps is None:return j.rounding(g,delta)[0]
 assert 0<eps<Q(1,2)
 if 3*delta/(2*q)>eps*(1-eps):assert orbit_gap(k,n,eps,delta/q)
 if eps>=Q(1,3):assert 4*eps-6*eps*eps>3*delta/q
 if (1-2*eps)**2<=2*delta/q2 and any(j.contrast(g,m)>=1-eps for m in range(2,n-1)):return None
 gamma1=Q(n,k*(n-k));ratio=max(Q(i*(n-i+1),k*(n-k))/(g.r+(-1)**i*Q(comb(n-k-i,k-i),g.d)) for i in range(2,k+1))
 edge=g.p*g.sparse(g.target()-1);base=g.p*p-g.r*p*(1-p)
 if p*(1-p)-delta<=q*n*eps**2/4 and (1-eps)*gamma1*(p*(1-p)-delta)<=eps*ratio*(edge-base):return None
 if p>=(1-p0)*(1-eps):
  C=p+p0*(1-eps);rp=Q(k,n-k-1)
  if C<=Q(k,n-1) or (1-p0)*(1-g.r)*(C*C-rp*C*(1-C))<=edge:return None
 D=2*p0*(1-p0)*eps+Q(1-2*p0,g.N)
 return j.refine(delta,D,q)

def local_rows(g,L,rec):
 theta=Q(*rec[0]);assert theta>0
 n,k=g.n,g.k;PL,PR,C,yscale,counts=psd.cross_data(n,k,theta);v=psd.unpack(rec[1],4*k+1)
 u=[v[i]+v[i+k] for i in range(k)];z=[v[i]-v[i+k] for i in range(k)]
 l=[x+y for x,y in zip(u+[Q(0)],v[2*k:3*k+1])];r=[x*yscale+y for x,y in zip(u,v[3*k+1:])]
 LL=[sum(l[i]*PL[i][a] for i in range(k+1)) for a in range(k+1)];RR=[sum(r[i]*PR[i][a] for i in range(k)) for a in range(k)];CC=[Q(int(a==0))+sum(z[i]*C[i][a] for i in range(k)) for a in range(k)]
 return tuple(psd.top(w,c,L-1) for w,c in zip([LL,RR,CC],counts))

def local_bound(g,L,z,rec):
 assert type(z) is int and z>=1
 X,Y,C=local_rows(g,L,rec)
 return (X+Q(g.alpha,z)*Y+2*C)/(2*g.b)

def initial(g,plan):
 L=g.target();edge=g.p*g.sparse(L-1);base=g.p*g.p-g.r*g.p*(1-g.p);delta=(edge-base)/g.gap
 if delta<0:return L,edge,delta,0
 eps=Q(*plan['eps']) if plan['eps'] else None
 D=rounded(g,delta,eps)
 return L,edge,delta,None if D is None else (j.ceilq(D*g.N)+1)//2

def replay(k,n,plan):
 g=KDeep(k,n,plan['row']);L,edge,delta,t=initial(g,plan)
 if t==0:return True
 if t is None:return False
 for _ in range(100):
  loss=min([g.sparse(2*t)/g.r]+[psd.cross(g,t,r) for r in plan['cross']]);nxt=psd.next_t(g,L,edge,delta,t,loss)
  for z,rec in plan['local']:
   if z<=t and local_bound(g,L,z,rec)<1-loss:nxt=min(nxt,z-1)
  if nxt==0:return True
  if nxt>=t:return False
  t=nxt
 return False

# Optional numerical proposal routines; replay never imports these libraries.
def nums(xs):return [[i,max(0,round(float(x)*psd.DEN))] for i,x in enumerate(xs) if round(float(x)*psd.DEN)>0]
def propose_radial(n,k,base,u):
 import numpy as np
 from scipy.optimize import linprog
 P=psd.phis(n,k);counts=[comb(k,a)*comb(n-k,a) for a in range(k+1)]
 C=np.array([0.]*k+[1.]+[min(c,u)/u for c in counts]);A=np.zeros((k+1,2*k+2));A[:,:k]=np.array(P[1:],dtype=float).T;A[:,k]=-1;A[:,k+1:]=-np.eye(k+1)
 res=linprog(C,A_ub=A,b_ub=-np.array(base,dtype=float),bounds=(0,None),method='highs')
 return nums(res.x[:k]) if res.success else []

def propose_cross(g,u,theta,weight):
 import numpy as np
 from scipy.optimize import linprog
 n,k=g.n,g.k;PL,PR,C,yscale,counts=psd.cross_data(n,k,theta);var=4*k+1
 K=[np.zeros((k+1,var)),np.zeros((k,var)),np.zeros((k,var))];p=np.array(PL,dtype=float).T;r=np.array(PR,dtype=float).T;c=np.array(C,dtype=float).T
 K[0][:,:k]=p[:,:k];K[0][:,k:2*k]=p[:,:k];K[1][:,:k]=r*float(yscale);K[1][:,k:2*k]=r*float(yscale);K[2][:,:k]=c;K[2][:,k:2*k]=-c;K[0][:,2*k:3*k+1]=p;K[1][:,3*k+1:]=r
 dim=var+3+3*k+1;obj=np.zeros(dim);A=np.zeros((3*k+1,dim));rhs=np.zeros(3*k+1);at=0
 for block,(mat,cts,w) in enumerate(zip(K,counts,[1,float(weight),2])):
  d=len(cts);A[at:at+d,:var]=mat;A[at:at+d,var+block]=-1;A[at:at+d,var+3+at:var+3+at+d]=-np.eye(d);obj[var+block]=w;obj[var+3+at:var+3+at+d]=[w*min(v,u)/u for v in cts]
  if block==2:rhs[at]=-1
  at+=d
 res=linprog(obj,A_ub=A,b_ub=rhs,bounds=(0,None),method='highs')
 return [[theta.numerator,theta.denominator],nums(res.x[:var])] if res.success else None

def generate(k,n):
 g=j.K(k,n);u=j.ceilq(Q(g.M,g.d)/(g.g0*g.p0));x=u;row={};base=[Q(int(a==k)) for a in range(k+1)]
 for _ in range(3):
  row[str(x-1)]=propose_radial(n,k,base,x-1);g=KDeep(k,n,row);e=g.sparse(x-1)
  if e>=1:break
  z=j.ceilq(Q(g.M,g.d)/(1-e))
  if z>=x:break
  x=z
 g=KDeep(k,n,row);L=g.target();row[str(L-1)]=propose_radial(n,k,base,L-1);g=KDeep(k,n,row)
 eps={ (12,30):[1,3],(13,32):[39,100],(14,34):[42,100] }.get((k,n));plan={'row':row,'eps':eps,'cross':[],'local':[]};L,edge,delta,t=initial(g,plan)
 if t is None:return None
 if t==0:return plan
 for _ in range(50):
  loss=g.sparse(2*t)/g.r;best=None
  for th in [Q(1),Q(6,5),Q(5,6)]:
   rec=propose_cross(g,t,th,1)
   if rec is not None and psd.cross(g,t,rec)<loss:loss=psd.cross(g,t,rec);best=rec
  if best is not None:plan['cross'].append(best)
  nxt=psd.next_t(g,L,edge,delta,t,loss)
  if nxt>0:
   for fac in [Q(1,8),Q(1,4),Q(1,2),Q(3,4),Q(9,10)]:
    z=max(1,j.ceilq(t*fac));bestval=1-loss;best=None
    for th in [Q(1),Q(2),Q(3),Q(4),Q(6),Q(8),Q(12)]:
     rec=propose_cross(g,L-1,th,Q(g.alpha,z))
     if rec is not None and local_bound(g,L,z,rec)<bestval:bestval=local_bound(g,L,z,rec);best=rec
    if best is not None:plan['local'].append([z,best]);nxt=min(nxt,z-1);break
  if nxt==0:return plan
  if nxt>=t:return None
  t=nxt
 return None

def main():
 gen='--generate' in sys.argv;data={} if gen else json.loads(DATA.read_text());counts=Counter();fail=[];used=set()
 for k in range(12,15):
  n0=j.threshold(k);assert j.lower(k,n0)
  for n in range(n0,5*k):
   ok,stage=j.cert(j.K(k,n))
   if ok:counts['johnson-'+stage]+=1;continue
   key=f'{k},{n}'
   if gen:
    plan=generate(k,n)
    if plan is not None:data[key]=plan
   if key in data and replay(k,n,data[key]):counts['new']+=1;used.add(key);print('NEW PASS',k,n,flush=True)
   else:fail.append((k,n));print('FAIL',k,n,flush=True)
 if gen:DATA.write_text(json.dumps(data,separators=(',',':'),sort_keys=True)+'\n')
 print('counts',dict(counts),'fail',fail)
 assert not fail and used==set(data)
if __name__=='__main__':main()
