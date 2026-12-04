import searchcuts as S
from searchcuts import *
from fractions import Fraction
L.support2.argtypes=[ctypes.c_int]*4+[ptr]*8;L.support2.restype=ctypes.c_double

def data(i,c,j,k):
 p=N-c*int(r[i]);q=N-k*int(r[j]);ap=np.array([t for t in range(i) if t!=j],dtype=np.int32);an=np.arange(j,dtype=np.int32)
 rem=[-c*raw[i][t]+k*raw[j][t] for t in range(8)]
 dc=206-c*int(r[i])*int(de[i])-k*int(r[j])*int(de[j]);ac=301-c*int(r[i])*int(ae[i])-k*int(r[j])*int(ae[j]);ds=7-int(de[i])-int(de[j]);ah=1-int(ahi[i])-int(ahi[j]);return p,q,ap,an,rem,[dc,ac,ds,ah]

def check(i,c,j,k,f,weights):
 p,q,ap,an,rem,req=data(i,c,j,k);lam,mu,nu,eta=weights
 def side(a,sign,budget):
  vals=[sign*sum(x*y for x,y in zip(f,raw[t]))+lam*int(r[t])*int(de[t])+mu*int(r[t])*int(ae[t]) for t in a]
  bons=[nu*int(de[t])+eta*int(ahi[t]) for t in a]
  return intdp(list(map(int,r[a])),vals,bons,budget)
 a=side(ap,1,p);b=side(an,-1,q);possible=[a[p-u]+b[q-u] for u in range(min(p,q)+1) if a[p-u] is not None and b[q-u] is not None]
 if not possible:return [i,c,j,k,f,weights,'empty']
 target=sum(x*y for x,y in zip(f,rem))+sum(x*y for x,y in zip(weights,req));best=max(possible)
 if target>best:return [i,c,j,k,f,weights,str(target-best)]
 return None

def cheap(i,c,j,k):
 p,q,ap,an,rem,req=data(i,c,j,k)
 # Relax rank slack and available type caps; direct exact bound on each side.
 for h in range(7,-1,-1):
  vals=[Fraction(raw[t][h],int(r[t])) for t in ap if r[t]<=p];vs=[Fraction(raw[t][h],int(r[t])) for t in an if r[t]<=q]
  mxp=max([0]+vals);mnp=min([0]+vals);mxq=max([0]+vs);mnq=min([0]+vs)
  if rem[h]>p*mxp-q*mnq:return [i,c,j,k,h,1]
  if rem[h]<p*mnp-q*mxq:return [i,c,j,k,h,-1]
 return None

def solve2(i,c,j,k,maxit=80):
 p,q,ap,an,rem,req=data(i,c,j,k);np_,nq=len(ap),len(an)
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
  if feat is None:return check(i,c,j,k,[0]*8,[0]*4),0
  cuts.append(np.r_[feat-target,1])
 for it in range(maxit):
  lp=linprog(np.r_[np.zeros(12),-1.],A_ub=np.asarray(cuts),b_ub=np.zeros(len(cuts)),bounds=[(-1,1)]*8+[(0,0)]*4+[(None,None)],method='highs')
  if not lp.success or lp.x[-1]<1e-8:return None,it+1
  w=lp.x[:12];val,feat=oracle(w);gap=w@target-val
  if gap>1e-8:
   scale=10**48;f=[round(Fraction(float(x))*scale) for x in V@w[:8]];weights=[max(0,round(Fraction(float(x))*scale/d)) for x,d in zip(w[8:],[319,319,7,1])]
   cert=check(i,c,j,k,f,weights)
   if cert:return cert,it+1
  cuts.append(np.r_[feat-target,1])
 return None,maxit

if __name__=='__main__':
 lo=int(sys.argv[1]);hi=int(sys.argv[2]);out=sys.argv[3];maxit=int(sys.argv[4]) if len(sys.argv)>4 else 80
 start=time.time();total=hits=0
 # Cheap necessary coordinate bound on negative maximum, with no second root yet.
 for i in range(len(C)-1,-1,-1):
  if not lo<=hs[i]<=hi:continue
  for c in range(1,N//r[i]+1):
   count=possible=cuts=0;skip=0;unresolved=[]
   for j in range(i):
    # all entries in the final A-binomial coordinate can be negative for small types; use positive and negative bounds.
    maxrate=max([Fraction(0)]+[Fraction(raw[t][-1],int(r[t])) for t in range(j+1)])
    minrate=min([Fraction(0)]+[Fraction(raw[t][-1],int(r[t])) for t in range(i)])
    if c*raw[i][-1]+(N-c*int(r[i]))*minrate>N*maxrate:
     skip+=N//r[j];continue
    for k in range(1,N//r[j]+1):
     possible+=1
     cert=cheap(i,c,j,k)
     if cert:cuts+=1;open(out+'.cheap.jsonl','a').write(json.dumps(cert)+'\n');continue
     cert,it=solve2(i,c,j,k,maxit);total+=1
     if cert:
      count+=1;hits+=1;open(out+'.jsonl','a').write(json.dumps(cert)+'\n')
     else:unresolved.append([j,k]);open(out+'.unresolved.jsonl','a').write(json.dumps([i,c,j,k])+'\n')
   print('ROOT',i,C[i][:3],c,'skip',skip,'cheap',cuts,'LP',count,'unresolved',len(unresolved),'examples',unresolved[:8],'elapsed',round(time.time()-start,1),flush=True)
 print('DONE',total,hits,flush=True)
