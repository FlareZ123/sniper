"""Discover A70 joint-CDF certificate, then independently check every interval.
Discovery requires numpy/scipy; validity replay is check_joint_cdf70.py (stdlib).
Run with OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 discover_joint_cdf70.py
"""
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog
from fractions import Fraction as F
from concurrent.futures import ProcessPoolExecutor
import json,sys,os,math
from check_joint_cdf70 import ROWS, check, base_lower, validate, verify_cover
S=10**7

def run(N,a,b,d,mode=3,maxiter=20):
 J=N//2; k=np.arange(1,J+1);lo=a*(k-1)/N;hi=b*k/N;z=np.minimum(np.maximum(1.,lo),hi);A=1/z**2
 s=math.floor((a/math.sqrt(d)*(1-a+a**3/d))*S)/S
 l=(k-1)/N;u=k/N;h=np.minimum(np.maximum(1/b,l),u)
 ch=np.minimum(np.sqrt(np.maximum(0,1-2*l)),np.sqrt(np.maximum(0,1-h-1/(b*b*np.maximum(h,1e-12)))))
 ch=np.ceil(ch*S)/S
 capcost=np.maximum(0,s-ch)**2 if mode&2 else np.zeros(J)
 allowed=(b*b*(k/N)*(1-k/N)>=1-1e-12)
 rows=[];keys=set();glob=[];gkeys=set()
 def gc(desc,co,rhs):
  key=str(desc)
  if key in gkeys:return False
  gkeys.add(key);glob.append((desc,co,rhs));return True
 def coverage(row,qs,activated):
  ts,ws,rhs=ROWS[row];ks=[t*N//192 for t in ts];w=np.array(ws)/192;rhs=rhs/1536;L=2*rhs-1
  coef=w.copy(); rhs0=2*rhs-2
  qq=np.rint(np.array(qs)*S).astype(int);q=qq/S
  extra=np.zeros(len(q))
  if activated:coef[0]-=L;extra[0]=2*L
  cc=np.where(coef>=0,2*coef*q,coef)+extra
  rhs0+=np.sum(np.maximum(coef,0)*q*q)
  co=[(k,-2*v) for k,v in zip(ks,w)]+[(J+k,v) for k,v in zip(ks,cc)]
  return gc(('g',row,qq.tolist(),int(activated)),co,rhs0)
 def c2(k,q):
  L=min(1.,(N//k-(N%k==0))/4);q0=round(q*S);q=q0/S
  return gc(('s',k,q0),[(k,-2),(J+k,2*L+2*(1-L)*q)],-(1-L)+(1-L)*q*q)
 def add(j,r):
  r0=int(round(np.clip(r,0,1)*S));key=(j,r0)
  if key in keys:return False
  keys.add(key);r=r0/S;aa=A[j-1];const=max(0,1-aa)-aa*r*r;B=2*aa*r;de=aa*(1-r)**2-1
  rows.append((j,j-1,(j-1 if de>=0 else j),const,B,de,r0));return True
 for j in range(1,J+1):
  for r in np.linspace(0,1,13):add(j,r)
 for ix,(ts,ws,rhs) in enumerate(ROWS):
  coverage(ix,[0]*len(ts),False)
  if mode&1 and ix>=6:coverage(ix,[0]*len(ts),True)
 for k in range(N//4,J):c2(k,0.)
 best=None
 for it in range(maxiter):
  R=[];CC=[];VV=[];BB=[]
  def append(co,rhs):
   for k,v in co:
    if k==0 or k==J:
     if k==J:rhs-=v
    elif k==2*J:rhs-=v
    elif k<J:R.append(len(BB));CC.append(k-1);VV.append(v)
    else:R.append(len(BB));CC.append(k-2);VV.append(v)
   BB.append(rhs)
  for k in range(1,J-1):
   append([(k,1.),(k+1,-1.)],0.);append([(J+k,1.),(J+k+1,-1.)],0.)
  ng0=len(BB)
  for k in range(1,J):append([(J+k,1),(k,-1)],0)
  nc0=len(BB)
  for _,co,rhs in glob:append(co,rhs)
  nt0=len(BB)
  for j,k,h,c,B,de,r0 in rows:
   idx=len(BB);co=[(k,B)]
   if h:co.append((J+h,de))
   append(co,-c);R.append(idx);CC.append(2*(J-1)+j-1);VV.append(-1.)
  Am=sp.coo_matrix((VV,(R,CC)),shape=(len(BB),3*J-2)).tocsc()
  obj=np.r_[np.zeros(J-1),capcost[:-1]-capcost[1:],np.ones(J)/N]
  bounds=[(0,1)]*(J-1)+[(0,1) if allowed[j-1] else (0,0) for j in range(1,J)]+[(0,None)]*J
  rr=linprog(obj,A_ub=Am,b_ub=BB,bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
  if not rr.success:return None
  PP=np.r_[0,rr.x[:J-1],1];QQ=np.r_[0,rr.x[J-1:2*(J-1)],1];ee=rr.x[2*(J-1):]
  val=rr.fun+capcost[-1];gap=s*s+2/b+val-1;new=0
  for j in range(1,J+1):
   for q in [QQ[j-1],QQ[j]]:
    p=PP[j-1]
    r=np.clip((p-q)/(1-q),0,1) if q<1-1e-10 else 1
    aa=A[j-1];co=max(0,1-aa)-aa*r*r;B=2*aa*r;de=aa*(1-r)**2-1
    v=co+B*p+de*(QQ[j-1] if de>=0 else QQ[j])-ee[j-1]
    if v>1e-9:new+=add(j,r)
  for ix,(ts,ws,rhs) in enumerate(ROWS):
   ks=[t*N//192 for t in ts];q=QQ[ks];p=PP[ks];w=np.array(ws)/192
   v=2*np.dot(w,1-p)+np.dot(w,q*q)
   if v>2*rhs/1536+1e-8:new+=coverage(ix,q,False)
   if mode&1 and ix>=6 and v>1+(2*rhs/1536-1)*(1-q[0])**2+1e-8:new+=coverage(ix,q,True)
  for k in range(N//4,J):
   L=min(1.,(N//k-(N%k==0))/4);q=QQ[k];p=PP[k]
   if 2*p<(1-L)+2*L*q+(1-L)*q*q-1e-8:new+=c2(k,q)
  # Convert dual multipliers to integer weights at scale S*N; per-bin sum<=S.
  weights=np.maximum(-rr.ineqlin.marginals,0)
  gl=[];tt=[[] for _ in range(J)]
  for k,w in enumerate(weights[ng0:nc0],1):
   w=int(round(w*S*N))
   if w>0:gl.append([['q',k],w])
  for (desc,co,rhs),w in zip(glob,weights[nc0:nt0]):
   w=int(round(w*S*N))
   if w>0:gl.append([desc,w])
  for (j,k,h,c,B,de,r0),w in zip(rows,weights[nt0:]):
   w=int(np.floor(w*S*N+1e-7))
   if w>0:
    w=min(w,S-sum(x[-1] for x in tt[j-1]))
    if w>0:tt[j-1].append([r0,w])
  best={'N':N,'S':S,'s':round(s*S),'mode':mode,'global':gl,'tangents':tt}
  if new==0 or gap>1e-6:break
 return best

def work(k,kk,N,d,depth=0):
 a,b=F(k,10000),F(kk,10000)
 if base_lower(a,b,d)>0:return [[k,kk,None]]
 data=run(N,float(a),float(b),float(d))
 if data is not None and check(data,a,b,d)>0:return [[k,kk,data]]
 if depth>=3 or kk-k<=1:raise RuntimeError(('no checked certificate',a,b,d))
 m=(k+kk)//2
 return work(k,m,N,d,depth+1)+work(m,kk,N,d,depth+1)

def wrap(args):return work(*args)

def main():
 d=F(sys.argv[1]) if len(sys.argv)>1 else F(349,50)
 N=int(sys.argv[2]) if len(sys.argv)>2 else 1536
 step=int(sys.argv[3]) if len(sys.argv)>3 else 20
 workers=int(os.environ.get('WORKERS','4'))
 print('validated',validate(),'scalar profiles',flush=True)
 cert={'d':str(d),'intervals':[]}
 args=[(k,min(k+step,23000),N,d) for k in range(20000,23000,step)]
 with ProcessPoolExecutor(max_workers=workers) as e:
  for rows in e.map(wrap,args):
   cert['intervals']+=rows
   for k,kk,data in rows:
    a,b=F(k,10000),F(kk,10000)
    print('PASS',a,b,base_lower(a,b,d) if data is None else check(data,a,b,d),flush=True)
 print('PASS cover',verify_cover(cert),flush=True)
 out=f'joint-cdf70-{d.numerator}-{d.denominator}-N{N}.json'
 with open(out,'w') as f:json.dump(cert,f,separators=(',',':'))
 print('Exact replay:',out,flush=True)
if __name__=='__main__':main()
