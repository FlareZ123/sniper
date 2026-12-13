"""Five-prime cutoff certificates. SciPy proposes; exact integers verify.
Run with Python 3, numpy, scipy; no floating-point bound is accepted.
"""
import itertools as it
from collections import Counter
from functools import lru_cache
import numpy as np
import sys,time
N=2310;M=1155;P=(3,5,7,11);S=100

def caps(j,k,C,u0,u1):
 s=S*(M+2*j+N*k);return max(min(s+u-C,2*S*N-s-u-C) for u in (u0,u1,min(u1,max(u0,S*N-s))))

def modoptions(i,ks,cap):
 return [M*S*v for v in range(-cap//(S*M),cap//(S*M)+1) if abs(M*S*v)<=cap and (v-((i%2)*2-1)+2*ks)%4==0]

@lru_cache(None)
def blockdata(a):
 J=list(range(a,M,77));assert len(J)==15
 rs=sorted({j%(M//3) for j in J});cs=sorted({j%(M//5) for j in J});r=[rs.index(j%(M//3)) for j in J];c=[cs.index(j%(M//5)) for j in J]
 R=[[k for k in range(15) if r[k]==i] for i in range(5)];T=[[k for k in range(15) if c[k]==i] for i in range(3)]
 cuts=[]
 for rb in range(32):
  I=[i for i in range(5) if rb>>i&1]
  for cb in range(8):
   H=[i for i in range(3) if cb>>i&1]
   plus=[k for k in range(15) if r[k] in I and c[k] not in H];minus=[k for k in range(15) if r[k] not in I and c[k] in H]
   cuts.append((I,H,plus,minus))
 return J,rs,cs,R,T,cuts

def block(a,C,u0,u1):
 J,rs,cs,R,T,cuts=blockdata(a)
 K=[[(k,caps(j,k,C,u0,u1)) for k in (-1,0,1) if caps(j,k,C,u0,u1)>=0] for j in J]
 ret=[]
 for z in it.product(*K):
  ks,cp=zip(*z)
  r_opts=[modoptions(i,sum(ks[k] for k in b),sum(cp[k] for k in b)) for i,b in zip(rs,R)]
  c_opts=[modoptions(i,sum(ks[k] for k in b),sum(cp[k] for k in b)) for i,b in zip(cs,T)]
  if any(not opt for opt in r_opts+c_opts):continue
  E=[sum(cp[k] for k in pl+mi) for I,H,pl,mi in cuts]
  for rv in it.product(*r_opts):
   for cv in it.product(*c_opts):
    if sum(rv)!=sum(cv):continue
    D=[sum(rv[i] for i in I)-sum(cv[i] for i in H) for I,H,pl,mi in cuts]
    if any(abs(d)>e for d,e in zip(D,E)):continue
    lo=[-x for x in cp];hi=list(cp)
    for (I,H,pl,mi),d,e in zip(cuts,D,E):
     for k in pl:lo[k]=max(lo[k],d-e+cp[k]);hi[k]=min(hi[k],d+e-cp[k])
     for k in mi:lo[k]=max(lo[k],-d-e+cp[k]);hi[k]=min(hi[k],-d+e-cp[k])
    if any(l>h for l,h in zip(lo,hi)):continue
    ret.append((ks,cp,lo,hi,rv,cv))
 return ret

def sliceconfig(a,C,u0,u1):
 blocks=[block(a+11*b,C,u0,u1) for b in range(7)]
 if any(not v for v in blocks):return []
 out=[];J=list(range(a,M,11));idx={j:l for l,j in enumerate(J)}
 rs=[list(range(i,M,M//p)) for p in (3,5,7) for i in range(a,M//p,11)]
 assert len(rs)==71
 blidx=[[idx[j] for j in blockdata(a+11*b)[0]] for b in range(7)]
 # combine local blocks
 for bg in it.product(*blocks):
  ks=[0]*105;cp=[0]*105;lo=[0]*105;hi=[0]*105;R={};T={}
  for b,(k,c,l,h,r,t) in enumerate(bg):
   for k0,j0 in enumerate(blidx[b]):ks[j0]=k[k0];cp[j0]=c[k0];lo[j0]=l[k0];hi[j0]=h[k0]
   R.update(zip(blockdata(a+11*b)[1],r));T.update(zip(blockdata(a+11*b)[2],t))
  i7=list(range(a,M//7,11)); opts=[]
  for i in i7:
   L=[idx[j] for j in range(i,M,M//7)]
   opt=modoptions(i,sum(ks[j] for j in L),sum(cp[j] for j in L))
   opts.append([v for v in opt if sum(lo[j] for j in L)<=v<=sum(hi[j] for j in L)])
  for vv in it.product(*opts):
   # aggregate mod 55 (3 and 7), mod 33 (5 and 7)
   if any(sum(v for j,v in R.items() if j%55==i)!=sum(v for j,v in zip(i7,vv) if j%55==i) for i in range(a,55,11)):continue
   if any(sum(v for j,v in T.items() if j%33==i)!=sum(v for j,v in zip(i7,vv) if j%33==i) for i in range(a,33,11)):continue
   rhs=list(R[i] for i in range(a,M//3,11))+list(T[i] for i in range(a,M//5,11))+list(vv)
   l=lo.copy();h=hi.copy();LS=[[idx[j] for j in row] for row in rs]
   bad=False
   for rep in range(100):
    change=False
    for L,t in zip(LS,rhs):
     sl=sum(l[j] for j in L);sh=sum(h[j] for j in L)
     if not sl<=t<=sh:bad=True;break
     for j in L:
      a1=max(l[j],t-sh+h[j]);b1=min(h[j],t-sl+l[j]);change|=a1!=l[j] or b1!=h[j];l[j]=a1;h[j]=b1
    if bad or not change:break
   if bad:continue
   # table in 11-line order (j%105)
   js=[idx[next(j for j in range(i,M,105) if j%11==a)] for i in range(105)]
   agg=[[sum(v for i,v in zip(range(a,M//p,11),rhs[o:o+105//p]) if i%(105//p)==i0) for i0 in range(105//p)] for p,o in [(3,0),(5,35),(7,56)]]
   out.append((ks,rhs,[l[j] for j in js],[h[j] for j in js],[ks[j] for j in js],agg))
 return out


import math,os,pickle
from scipy.optimize import linprog
from scipy.sparse import lil_matrix,csr_matrix
from concurrent.futures import ProcessPoolExecutor
PS=(3,5,7,11)
ROWS=[(q,i) for q in PS for i in range(M//q)]
Aeq=lil_matrix((len(ROWS),M+2),dtype=np.int64)
for i,(q,j) in enumerate(ROWS):
 for l in range(j,M,M//q):Aeq[i,l]=1
Aeq=Aeq.tocsr()
Aub=lil_matrix((4*M,M+2),dtype=np.int64)
for j in range(M):
 for k in range(4):Aub[4*j+k,j]=1 if k%2==0 else -1;Aub[4*j+k,M]=-1 if k<2 else 1;Aub[4*j+k,M+1]=1
Aub=Aub.tocsr();obj=np.r_[np.zeros(M+1),-1.]

def exact_opts(T,b,l,h):
 # General recursion with target cardinality constraints
 opts=[list(range(a,c+1,4)) for a,c in zip(l,h)]
 sets=[];rhs=[];MS=M*S
 for pi,q in enumerate((3,5,7)):
  d=105//q;tt=sum(np.array(T[a][b[a]][5][pi]) for a in range(11));assert np.all(tt%MS==0)
  for i,t in enumerate(tt//MS):sets.append(list(range(i,105,d)));rhs.append(int(t))
 def rec(opts):
  while True:
   changed=False
   for row,t in zip(sets,rhs):
    lo=sum(opts[i][0] for i in row);hi=sum(opts[i][-1] for i in row)
    if not lo<=t<=hi or (t-lo)%4:return
    for i in row:
     v=[x for x in opts[i] if lo-opts[i][0]+x<=t<=hi-opts[i][-1]+x]
     if not v:return
     if v!=opts[i]:opts[i]=v;changed=True
   if not changed:break
  ids=[i for i in range(105) if len(opts[i])>1]
  if not ids:yield tuple(v[0] for v in opts);return
  j=min(ids,key=lambda i:len(opts[i]))
  for t in opts[j]:
   new=opts.copy();new[j]=[t];yield from rec(new)
 yield from rec(opts)

def data(T,b,v):
 k=[None]*M;D={}
 for a,t in enumerate(b):
  ks,rhs,*_=T[a][t];k[a::11]=ks
  o=0
  for q in (3,5,7):
   for j,z in zip(range(a,M//q,11),rhs[o:o+105//q]):D[q,j]=z//S
   o+=105//q
 for j,z in enumerate(v):D[11,j]=M*z
 rhs=[D[q,j] for q,j in ROWS];ss=[M+2*j+N*k[j] for j in range(M)];bb=[z for s in ss for z in (s,s,2*N-s,2*N-s)]
 return k,np.array(rhs,dtype=np.int64),np.array(bb,dtype=np.int64)


def run(c,u0=0,u1=S,limit=10000000):
 C=round(c*S);t0=time.time();T=[sliceconfig(a,C,u0,u1) for a in range(11)]
 lens=list(map(len,T));print('C',c,'U',u0/S,u1/S,'counts',lens,'product',math.prod(lens),flush=True)
 if not all(lens):return T,[]
 assert math.prod(lens)<=limit
 L=[np.array([v[2] for v in table],dtype=np.int64) for table in T];H=[np.array([v[3] for v in table],dtype=np.int64) for table in T];K=[np.array([v[4] for v in table],dtype=np.int64) for table in T]
 A=[[np.array([v[5][pi] for v in table],dtype=np.int64) for table in T] for pi in range(3)]
 MS=M*S;base=(np.arange(105)%2)*2-1
 cnt=0;surv=[];exact=0
 step=4096
 for start in range(0,math.prod(lens),step):
  B=np.array(np.unravel_index(np.arange(start,min(start+step,math.prod(lens))),lens)).T
  ll=sum(L[a][B[:,a]] for a in range(11));hh=sum(H[a][B[:,a]] for a in range(11));kk=sum(K[a][B[:,a]] for a in range(11));r=(base-2*kk)%4
  l=-((-ll)//MS);h=hh//MS;l+=(r-l)%4;h-=(h-r)%4
  ok=(l<=h).all(axis=1);B=B[ok];l=l[ok];h=h[ok];cnt+=len(B)
  for pi,q in enumerate((3,5,7)):
   t=sum(A[pi][a][B[:,a]] for a in range(11));d=105//q
   ok=((MS*l.reshape(-1,q,d).sum(axis=1)<=t)&(t<=MS*h.reshape(-1,q,d).sum(axis=1))).all(axis=1)
   B=B[ok];l=l[ok];h=h[ok]
  for b,a,z in zip(B,l,h):
   vs=list(exact_opts(T,b,a,z));
   if vs:surv.append((tuple(b),a.tolist(),z.tolist()));exact+=len(vs)
  if start and start%(4096*50)==0:print('step',start,'line',cnt,'surv',len(surv),'exact',exact,'sec',time.time()-t0,flush=True)
 print('line',cnt,'surv',len(surv),'exact',exact,'sec',time.time()-t0,flush=True)
 return T,surv
Q=10**7

def propose(k,rhs,bb,U=None):
 return linprog(obj,A_ub=Aub,b_ub=bb,A_eq=Aeq,b_eq=rhs,bounds=[(-N,N)]*M+([(0,1)] if U is None else [(U,U)])+[(0,N)],method='highs-ds')

def dual(bb,rhs,la,mu,D):
 assert len(la)==4*M and len(mu)==len(ROWS) and all(type(x)==int and x>=0 for x in la) and all(type(x)==int for x in mu)
 rr=[0]*(M+2);rr[-1]=D
 for j in range(M):
  a,b,c,d=la[4*j:4*j+4];rr[j]-=a-b+c-d;rr[M]-=-a-b+c+d;rr[M+1]-=a+b+c+d
 for (p,i),m in zip(ROWS,mu):
  for j in range(i,M,M//p):rr[j]-=m
 B=sum(x*int(y) for x,y in zip(la,bb))+sum(x*int(y) for x,y in zip(mu,rhs))
 return rr,B

def upper(T,b,v,C0):
 k,rhs,bb=data(T,b,v);res=propose(k,rhs,bb)
 if not res.success:raise RuntimeError('No candidate '+res.message)
 la=[max(0,round(-float(x)*Q)) for x in res.ineqlin.marginals];mu=[round(-float(x)*Q) for x in res.eqlin.marginals]
 rr,B=dual(bb,rhs,la,mu,Q);B*=S
 for j in range(M):
  br=T[j%11][b[j%11]];B+=rr[j]*(br[3][j%105] if rr[j]>=0 else br[2][j%105])
 B+=max(0,rr[M]*S)+max(rr[M+1]*C0,rr[M+1]*N*S)
 assert B<Q*C0,(b,v,B,Q*C0)
 return B

TABLES=None;C0=None
def init(T,C):
 global TABLES,C0;TABLES=T;C0=C

def worker(bv):return upper(TABLES,*bv,C0)

def global_proof(c=985):
 t=time.monotonic();T,Sv=run(c);C=round(c*S)
 bv=[(tuple(map(int,b)),tuple(map(int,v))) for b,l,h in Sv for v in exact_opts(T,b,l,h)]
 print('exact discrete assignments',len(bv),flush=True)
 if C==985*S:assert len(bv)==2633
 if not bv:return
 maxB=-10**100
 with ProcessPoolExecutor(max_workers=min(5,os.cpu_count() or 1),initializer=init,initargs=(T,C)) as ex:
  for i,B in enumerate(ex.map(worker,bv,chunksize=4),1):
   maxB=max(maxB,B)
   if i%100==0:print('verified',i,'seconds',round(time.monotonic()-t,1),flush=True)
 assert maxB<Q*C
 print('EXCLUDED',C,'max scaled bound',maxB,'strict target',Q*C,'seconds',round(time.monotonic()-t,1),flush=True)

def fixed_branch():
 k=[0]*M
 for s,runs in [(1,[(3,3),(7,7),(11,65),(73,73),(76,79),(81,83),(85,87)]),(-1,[(1067,1073),(1075,1076),(1081,1081),(1085,1085),(1089,1143),(1151,1151),(1154,1154)])]:
  for a,b in runs:
   for j in range(a,b+1):k[j]=s
 special={(7,i):v for i,v in [(22,-3),(24,-3),(28,-3),(45,3),(48,-3),(49,3),(52,-3),(53,3),(55,3),(57,3),(61,3),(100,-3),(103,3),(104,-3),(107,3),(108,-3),(110,-3),(112,-3),(116,-3),(133,3),(136,-3),(137,3),(140,-3),(141,3)]}
 special.update({(11,i):v for i,v in [(2,3),(14,-3),(24,-3),(27,3),(29,3),(38,-3),(52,-5),(63,-3),(65,-3),(66,-3),(70,-3),(72,-3),(74,-3),(75,3),(80,-3)]})
 rhs=[]
 for p,i in ROWS:
  r=(2*(i%2)-1-2*sum(k[j] for j in range(i,M,M//p)))%4
  v=special.get((p,i),1 if r==1 else -1);assert v%4==r
  rhs.append(M*v)
 bb=[x for j in range(M) for x in (M+2*j+N*k[j],M+2*j+N*k[j],2*N-M-2*j-N*k[j],2*N-M-2*j-N*k[j])]
 D=16501;R=16050512;A=493
 res=propose(k,rhs,bb);assert res.success
 la=[max(0,round(-float(x)*D)) for x in res.ineqlin.marginals];mu=[round(-float(x)*D) for x in res.eqlin.marginals]
 rr,B=dual(bb,rhs,la,mu,D)
 assert rr==[0]*M+[-A,0] and B==R,(rr[-2:],B)
 for U in (0,1):
  res=propose(k,rhs,bb,U);assert res.success
  z=[round(float(t)*D) for t in res.x[:M]];C=R-A*U
  assert all(sum(z[j] for j in range(i,M,M//p))==D*t for (p,i),t in zip(ROWS,rhs))
  w=[0]*N
  for j in range(M):
   s=(M+2*j+N*k[j]+U)*D;zz=(-1)**j*z[j]
   w[j]=s+zz;w[j+M]=s-zz
  assert min(w)>=C and max(w)<=2*D*N-C
  for p in (2,3,5,7,11):
   for i in range(N//p):
    assert (sum(w[j] for j in range(i,N,N//p))-2*D*(p*i+M*(p-1))-p*D*U)%(2*D*N)==0
  print('EXACT ENDPOINT',U,'doubled cutoff numerator',C,'denominator',D,flush=True)
 print('EXACT FIXED-BRANCH OPTIMUM: (16050512-493*U)/16501')

if __name__=='__main__':
 fixed_branch()
 if len(sys.argv)<2 or sys.argv[1]!='fixed':global_proof(int(sys.argv[1]) if len(sys.argv)>1 else 985)
