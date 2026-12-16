# Exact 4-group degree-ten conditional upper envelope. Uses the same generators.
from fractions import Fraction as F
from math import factorial, comb
from pathlib import Path
import sys,runpy,heapq,numpy as np
m=runpy.run_path(str(Path(__file__).with_name('check-GroupedAdaptive105.py')),run_name='grouped_base')
D=m['D']; C=m['C']; N=m['N']; Q=m['Q'];q=m['q'];B=m['B'];a=m['a'];count=m['count'];x=m['x'];ceil=m['ceil'];lowexp=m['lowexp'];log_bounds=m['log_bounds'];tail_upper=m['tail_upper'];ff=m['ff'];idx=m['idx'];
M=400;end=280;target=F(15421,10000); cut=74;d=F(cut,Q)
# Groups in descending beta order, cut edges at 12, 6, 4 of sixteen.
cap=[];counts=[]
for j in [12,6,4]:
 p=Path(f'tail-16-9-13-20-{j}.bin');assert p.stat().st_size==8+9*count
 assert int(np.fromfile(p,dtype='<u8',count=1)[0])==count
 gg=np.fromfile(p,dtype='u1',offset=8,count=count).astype('int64');cc=np.fromfile(p,dtype='<u4',offset=8+count,count=count).astype('int64');hh=np.fromfile(p,dtype='<u4',offset=8+5*count,count=count).astype('int64');assert np.all(cc<=hh) and hh.max()<=D
 counts.append(gg);cap.append(cc)
 if j==12:hi=hh
 else:assert np.array_equal(hi,hh)
g0=counts[0];g1=counts[1]-counts[0];g2=counts[2]-counts[1];assert np.all(g1>=0) and np.all(g2>=0) and (g0+g1+g2).max()<=N
group=(g0*100+g1*10+g2).astype('int64');caps=[hi,*cap]
early={(n,s,r):ff[idx[n,s,r,cut]].astype('int64') for n,s,r in m['early']};assert all(z.max()<=D for z in early.values())

def elevate(v,n,k=10):
 # Along first axis; all coefficients can be signed. Upward integer averaging.
 v=np.asarray(v,dtype='int64')
 while n<k:
  w=np.empty((n+2,)+v.shape[1:],dtype='int64');w[0]=v[0];w[-1]=v[-1]
  for j in range(1,n+1):w[j]=((n+1-j)*v[j]+j*v[j-1]+n)//(n+1)
  v=w;n+=1
 return v

def tensor_row(base,ct):
 # Conditional maximum given all four group counts of the first nine draws.
 V=[]
 for cap0 in caps:
  r=np.full(1000,np.iinfo(np.int64).min,dtype='int64');np.maximum.at(r,group,base+ct*cap0);V.append(r)
 # Averaging the tenth draw: degree-ten simplex Bernstein coefficients.
 T=np.zeros((11,11,11),dtype='int64');bound=2**63//11
 for i in range(11):
  for j in range(11-i):
   for k in range(11-i-j):
    g=[i,j,k,10-i-j-k];z=0
    for a0,nn in enumerate(g):
     if nn==0:continue
     ix=(i-(a0==0))*100+(j-(a0==1))*10+k-(a0==2)
     v=int(V[a0][ix]);assert abs(v)<bound
     z+=nn*v
    T[i,j,k]=(z+9)//10
 # Stick-break: conditional binomial counts with remaining total after each group.
 # Degree elevate the innermost and middle axes to ten; outer already degree ten.
 R=np.empty((11,11,11),dtype='int64')
 for i in range(11):
  v=np.stack([elevate(T[i,j,:11-i-j],10-i-j) for j in range(11-i)])
  R[i]=elevate(v,10-i)
 return R

def split(v,axis):
 # de Casteljau at 1/2, outward rounding of every arithmetic average.
 a=np.moveaxis(v,axis,0);l=[a[0]];r=[a[-1]]
 while len(a)>1:
  a=(a[:-1]+a[1:]+1)//2;l.append(a[0]);r.append(a[-1])
 return np.moveaxis(np.stack(l),0,axis),np.moveaxis(np.stack(r[::-1]),0,axis)

def bernmax3(T,tol=10**10,maxsplit=500):
 # Every live box has a rigorous upper. Track a candidate value for pruning;
 # it need not be a lower bound since the returned ceiling includes it.
 uid=0;best=int(T[np.ix_([0,10],[0,10],[0,10])].max());h=[(-int(T.max()),uid,0,T)]
 for _ in range(maxsplit):
  if not h or -h[0][0]<=best+tol:break
  nu,_,depth,R=heapq.heappop(h)
  for v in split(R,depth%3):
   u=int(v.max());best=max(best,int(v[np.ix_([0,10],[0,10],[0,10])].max()));uid+=1
   if u>best+tol:heapq.heappush(h,(-u,uid,depth+1,v))
 return max(best+tol,-h[0][0] if h else best)

def node(c):
 pc=[ceil(C*a*(-1)**n*c**n/n) for n in range(2,N+1)];bound=sum(abs(z) for z in pc)*D*2;assert bound<2**63
 base=np.zeros(count,dtype='int64')
 for n in range(2,N,2):
  pos,neg=pc[n-2:n];H=x[n,1,0,0];L=x[n+1,0,0,0];assert pos>=-neg>=0;base+=pos*H+neg*np.maximum(H,L)
 e=lowexp(c*q/d)
 for (n,s,r),vv in early.items():
  co=ceil(-C*a*e*c**n*(c/d)**(r+s)/F(factorial(r)*factorial(s)));bound+=abs(co)*D;assert bound<2**63
  if co:base+=co*vv
 ct=ceil(C*a*(c**(N+1)/(N+1)-c**(N+2)/(N+2)));assert ct>=0 and bound+ct*D<2**63
 R=tensor_row(base,ct);assert int(np.abs(R).max())<2**63//22
 return (bernmax3(R)+C-1)//C+ceil(D*a*tail_upper(c))

def curvature(h):
 v=a
 for n in range(3,N+1,2):v+=a*(n-1)*h**(n-2)
 t=q/d
 for n,s,r in early:
  k=n+r+s;coeff=a*t**k/F(factorial(n)*n*factorial(r)*factorial(s));v+=coeff*(k*(k-1)*h**(k-2)+2*t*k*h**(k-1)+t*t*h**k)
 return v

def certify(raw):
 Llo,Lhi=log_bounds(1/q);den=1+a*(Lhi-1+q);threshold=target*den
 def value(c,z):return 1+c+a*(Llo-log_bounds(1+c)[1])-F(int(z),D)
 vals=[value(F(i,M),z) for i,z in enumerate(raw)];small=[];added=0
 def cell(l,h,vl,vh,depth=0):
  nonlocal added
  bound=min(vl,vh)-curvature(h)*(h-l)**2/8
  if bound>threshold:small.append(bound);return
  assert min(vl,vh)>threshold,(float(l),float(h),float(min(vl,vh)/den))
  assert depth<12
  c=(l+h)/2;vc=value(c,node(c));added+=1
  cell(l,c,vl,vc,depth+1);cell(c,h,vc,vh,depth+1)
 for i in range(end):cell(F(i,M),F(i+1,M),vals[i],vals[i+1])
 print('adaptive mass cells',len(small),'extra nodes',added,'small min',float(min(small)/den),flush=True)
 I=F(1,2)-(2*B-1)**2/(2*B*B);cstar=F(end,M);start=vals[-1];integ=F(0);large=[];H=5*M
 for i in range(end*5,2*H):
  u,v=F(i,H),F(i+1,H);z=v-u*u*lowexp(v)*I;assert z>=0;deriv=a*(1-lowexp(z))/u;integ+=F(ceil(10**12*deriv/H),10**12);large.append(start+u-cstar-integ)
 ratio=min(min(small),min(large),F(3))/den;print('large min',float(min(large)/den),'EXACT lower ratio >',float(ratio),'target',target,flush=True);assert ratio>target;print('EXACT PASS',target,flush=True)
if __name__=='__main__':
 raw=[]
 for i in range(end+1):
  z=node(F(i,M));raw.append(z)
  if i%20==0 or i==end:print('node',i,'upper excess',z/D,flush=True)
 np.savez('env-multinomial-400-280.npz',raw=np.array(raw,dtype='int64'));certify(raw)
