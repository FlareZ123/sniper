import searchcuts as S
from searchcuts import *
from fractions import Fraction
L.support2.argtypes=[ctypes.c_int]*4+[ptr]*8;L.support2.restype=ctypes.c_double

def data(fixp,fixq,cap_p,cap_q):
 p=N-sum(c*int(r[i]) for i,c in fixp);q=N-sum(c*int(r[i]) for i,c in fixq)
 used={i for i,c in fixp+fixq}
 ap=np.array([i for i in range(cap_p) if i not in used and r[i]<=p],dtype=np.int32)
 an=np.array([i for i in range(cap_q) if i not in used and r[i]<=q],dtype=np.int32)
 rem=[sum(c*raw[i][t] for i,c in fixq)-sum(c*raw[i][t] for i,c in fixp) for t in range(8)]
 dc=206-sum(c*int(r[i])*int(de[i]) for i,c in fixp+fixq);ac=301-sum(c*int(r[i])*int(ae[i]) for i,c in fixp+fixq);ds=7-sum(int(de[i]) for i,c in fixp+fixq);ah=1-sum(int(ahi[i]) for i,c in fixp+fixq)
 return p,q,ap,an,rem,[dc,ac,ds,ah]

def check(D,f,weights):
 p,q,ap,an,rem,req=D;lam,mu,nu,eta=weights
 assert min(weights)>=0
 def side(a,sign,budget):
  vals=[sign*sum(x*y for x,y in zip(f,raw[t]))+lam*int(r[t])*int(de[t])+mu*int(r[t])*int(ae[t]) for t in a]
  bons=[nu*int(de[t])+eta*int(ahi[t]) for t in a]
  return intdp(list(map(int,r[a])),vals,bons,budget)
 a=side(ap,1,p);b=side(an,-1,q);possible=[a[p-u]+b[q-u] for u in range(min(p,q)+1) if a[p-u] is not None and b[q-u] is not None]
 if not possible:return [f,weights,'empty']
 target=sum(x*y for x,y in zip(f,rem))+sum(x*y for x,y in zip(weights,req));best=max(possible)
 if target>best:return [f,weights,str(target-best)]
 return None

def cheap(D):
 p,q,ap,an,rem,req=D
 for h in range(7,-1,-1):
  vals=[Fraction(raw[t][h],int(r[t])) for t in ap];vs=[Fraction(raw[t][h],int(r[t])) for t in an]
  mxp=max([0]+vals);mnp=min([0]+vals);mxq=max([0]+vs);mnq=min([0]+vs)
  if rem[h]>p*mxp-q*mnq:return [h,1]
  if rem[h]<p*mnp-q*mxq:return [h,-1]
 return None

def solve(D,i,maxit=80,cond=True):
 p,q,ap,an,rem,req=D;np_,nq=len(ap),len(an)
 X=M[:i+1]/r[:i+1,None];s=np.maximum(1,np.max(np.abs(X),axis=0));Y=X/s
 _,sv,vt=np.linalg.svd(Y,full_matrices=False)
 if len(sv)<8 or sv[-1]<1e-14:return None,0
 V=(vt.T/sv)/s[:,None]/319;Z=M[:i+1]@V
 target=np.r_[np.array(rem,dtype=float)@V, np.array(req)/[319,319,7,1]]
 rp=np.ascontiguousarray(r[ap]);rq=np.ascontiguousarray(r[an]);cp=np.zeros(np_,dtype=np.int32);cq=np.zeros(nq,dtype=np.int32)
 apfeat=np.stack([r[ap]*de[ap]/319,r[ap]*ae[ap]/319],axis=1);anfeat=np.stack([r[an]*de[an]/319,r[an]*ae[an]/319],axis=1)
 bpfeat=np.stack([de[ap]/7,ahi[ap]],axis=1);bnfeat=np.stack([de[an]/7,ahi[an]],axis=1)
 zp=np.ascontiguousarray(Z[ap]);zn=np.ascontiguousarray(Z[an]);
 def oracle(w):
  val=L.support2(np_,nq,p,q,rp,rq,np.ascontiguousarray(zp@w[:8]+apfeat@w[8:10]),np.ascontiguousarray(-zn@w[:8]+anfeat@w[8:10]),np.ascontiguousarray(bpfeat@w[10:]),np.ascontiguousarray(bnfeat@w[10:]),cp,cq)
  if val < -1e299:return val,None
  feat=np.r_[cp@zp-cq@zn,cp@apfeat+cq@anfeat,(cp>0)@bpfeat+(cq>0)@bnfeat]
  assert abs(val-w@feat)<1e-6*(1+abs(val)), (val,w@feat)
  return val,feat
 cuts=[]
 for w in [np.zeros(12),np.r_[np.zeros(8),np.ones(4)],np.r_[np.ones(8),np.ones(4)],np.r_[-np.ones(8),np.ones(4)]]:
  val,feat=oracle(w)
  if feat is None:return check(D,[0]*8,[0]*4),0
  cuts.append(np.r_[feat-target,1])
 for it in range(maxit):
  lp=linprog(np.r_[np.zeros(12),-1.],A_ub=np.asarray(cuts),b_ub=np.zeros(len(cuts)),bounds=[(-1,1)]*8+[(0,int(cond))]*4+[(None,None)],method='highs')
  if not lp.success or lp.x[-1]<1e-8:return None,it+1
  w=lp.x[:12];val,feat=oracle(w);gap=w@target-val
  if gap>1e-8:
   scale=10**48;f=[round(Fraction(float(x))*scale) for x in V@w[:8]];weights=[max(0,round(Fraction(float(x))*scale/d)) for x,d in zip(w[8:],[319,319,7,1])]
   cert=check(D,f,weights)
   if cert:return cert,it+1
  cuts.append(np.r_[feat-target,1])
 return None,maxit

# Branch on highest remaining positive type, including empty. Fixed roots excluded both sides.
def branches(fixp,fixq,cap_p,cap_q,side):
 p,q,ap,an,rem,req=data(fixp,fixq,cap_p,cap_q)
 if side==1:
  if sum(c*int(r[i]) for i,c in fixp)>=sum(c*int(r[i]) for i,c in fixq):yield fixp,fixq,0,cap_q,[-1,0]
  for t in ap:
   t=int(t)
   for h in range(1,p//int(r[t])+1):
    if N-(sum(c*int(r[i]) for i,c in fixp)+h*int(r[t]))<0:continue
    yield fixp+[(t,h)],fixq,t,cap_q,[t,h]
 else:
  if sum(c*int(r[i]) for i,c in fixq)>=sum(c*int(r[i]) for i,c in fixp):yield fixp,fixq,cap_p,0,[-1,0]
  for t in an:
   t=int(t)
   for h in range(1,q//int(r[t])+1):yield fixp,fixq+[(t,h)],cap_p,t,[t,h]

def run_job(i,c,j,k,cond=True,maxit=80):
 fp=[(i,c)];fq=[(j,k)];D=data(fp,fq,i,j)
 # Choose larger signed residual budget. If positive has much more residual rank, it is the next strong branch.
 side=1 if D[0]>=D[1] else -1
 cs=[];un=[];simple=0;lp=0
 # Cheap necessary coordinate rate for a ceiling on the chosen next root, *before* fixing multiplicity.
 for fpp,fqq,cap_p,cap_q,key in branches(fp,fq,i,j,side):
  E=data(fpp,fqq,cap_p,cap_q);cert=cheap(E)
  if cert:cs.append([key,'cheap',cert]);simple+=1;continue
  cert,it=solve(E,i,maxit,cond)
  if cert:cs.append([key,'lp',cert]);lp+=1
  else:un.append(key)
 return [i,c,j,k,side,cs,un],simple,lp

if __name__=='__main__':
 inp,out,cond=sys.argv[1:4];cond=bool(int(cond));lo=int(sys.argv[4]) if len(sys.argv)>4 else 0;hi=int(sys.argv[5]) if len(sys.argv)>5 else 1000
 start=time.time()
 for i,c,j,k in map(json.loads,open(inp)):
  if not lo<=hs[i]<=hi:continue
  cert,s,l=run_job(i,c,j,k,cond,60)
  open(out+'.jsonl','a').write(json.dumps(cert)+'\n')
  print('PAIR',i,C[i][:3],c,j,C[j][:3],k,'cheap',s,'LP',l,'unresolved',len(cert[-1]),cert[-1][:8],'elapsed',round(time.time()-start,1),flush=True)
