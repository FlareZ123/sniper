#!/usr/bin/env python3
"""Targeted exact branch closure with grouped dual and two-cost DP.
Reuses the frozen root/branch, SP and gap encoding definitions in residual_lrat.
Floating LP proposals are checked in integer arithmetic. No numeric UNSAT.
"""
from residual_lrat import *
from fractions import Fraction as F
from collections import defaultdict
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
D=10**18

class Relax:
 def __init__(self,ws):
  self.ws=ws;self.n=len(ws);self.sc=np.array([score(w) for w in ws],dtype=np.int64);self.rows=[];self.rhs=[];self.tags=[];self.seen=set()
 def add(self,row,b,tag=''):
  row=np.asarray(row,dtype=np.int64);b=int(b)
  assert b>=0 and np.all(row>=0),(b,tag)
  if int(row.sum())<=b:return False
  key=(row.tobytes(),b)
  if key in self.seen:return False
  self.seen.add(key);self.rows.append(row);self.rhs.append(b);self.tags.append(tag);return True
 def group(self,ids,b=1,tag='clique'):
  if len(ids)<=b:return False
  row=np.zeros(self.n,dtype=np.int64);row[list(ids)]=1;return self.add(row,b,tag)
 def solve(self):
  A=np.array(self.rows);b=np.array(self.rhs);s=np.maximum(A.max(axis=1),b);s=np.maximum(s,1)
  res=linprog(-self.sc.astype(float),A_ub=csr_matrix(A/s[:,None]),b_ub=b/s,bounds=(0,1),method='highs')
  if not res.success:raise RuntimeError(res.message)
  lam=[max(0,int(round(-v*D/u))) for v,u in zip(res.ineqlin.marginals,s)];red=[D*int(v) for v in self.sc];constant=sum(l*int(v) for l,v in zip(lam,b))
  for l,row in zip(lam,A):
   if l:
    for j,v in enumerate(row):red[j]-=l*int(v)
  U=constant+sum(max(0,z) for z in red)
  return res,U,lam,red,constant

@lru_cache(maxsize=32)
def automaton(words):
 leaves=set(words);pref={''}
 for w in words:pref.update(w[:i] for i in range(1,len(w)+1))
 idx={};nodes=[];at={}
 for w in sorted(pref,key=lambda w:(-len(w),w)):
  sig=(w in leaves,at.get(w+'a',-1),at.get(w+'b',-1))
  if sig not in idx:idx[sig]=len(nodes);nodes.append(sig)
  at[w]=idx[sig]
 root=at[''];init=frozenset({root})
 @lru_cache(None)
 def step(state,c):
  nxt={nodes[w][c] for w in state};nxt.discard(-1)
  if any(nodes[w][0] for w in nxt):nxt.add(root)
  return frozenset(w for w in nxt if nodes[w][1]>=0 or nodes[w][2]>=0)
 states=[init];idx={init:0};rows=[]
 for st in states:
  row=[]
  for g in range(11):
   dst=step(st,2)
   if dst:
    if dst not in idx:idx[dst]=len(states);states.append(dst)
    row.append((g,idx[dst]))
   st=step(st,1)
   if not st:break
  else:assert not st or not step(st,2)
  rows.append(row)
 return rows

def certify(rows,x,scale=10**8):
 a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row);p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg
 q=[10**9]*len(rows)
 for _ in range(50):
  u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**9//z) for v in u]
 v=[sum(p[g]*q[j] for g,j in row) for row in rows];y=F(min(qi*den*scale//vi for qi,vi in zip(q,v) if vi),scale)
 assert 0<y<=1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v));return y

@lru_cache(None)
def info(w):return (*typ(w),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b')))
def full_counts(base,I=15,T=9):
 pos=[info(w) for w in base if 'a' in w];D=np.zeros((I+1,T+1),dtype=np.int64);D[0,:]=1
 for i in range(1,I+1):
  for a,b,l,r in pos:
   if i>=a and b<=T:D[i,b:]+=D[i-a,:T+1-b]
  D[i,:]=np.cumsum(D[i,:])
 G=D.copy();G[:,1:]-=D[:,:-1];C=np.zeros_like(D)
 for a,b,l,r in pos:
  if a<=I and b-l-r<=T:C[a,b-l-r]+=1
  for aa,bb,ll,rr in pos:
   s=a+aa;t=b-l+bb-rr
   if s<=I and t<=T:C[s:,t:]+=D[:I+1-s,:T+1-t]
 return D,G,C

def rowcounts(base,ws,I=15,T=9):
 old=full_counts(base,I,T);allrows=[[],[],[]]
 for w in ws:
  for j,(A,B) in enumerate(zip(full_counts(base+[w],I,T),old)):
   assert np.all(A>=B);allrows[j].append(A-B)
 caps=[np.array([[math.comb(i+t,i) for t in range(T+1)] for i in range(I+1)],dtype=np.int64),np.array([[math.comb(i+t-1,i-1) if i else int(t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64),np.array([[math.comb(i+t-2,i-2) if i>=2 else int(i==1 and t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)]
 for name,A,B,cap in zip('DGC',allrows,old,caps):
  assert np.all(B<=cap);mat=np.array(A);rhs=cap-B
  for i in range(1,I+1):
   for t in range(T+1):
    row=mat[:,i,t];b=rhs[i,t];assert np.all(row<=b),(name,i,t,base,ws[np.argmax(row)]);yield row,b,(name,i,t)

@lru_cache(None)
def intparts(n,low=1):
 if n==0:return ((),)
 return tuple((g,)+tail for g in range(low,n+1) for tail in intparts(n-g,g))
@lru_cache(None)
def profiles(T):
 P=tuple(p for t in range(T+1) for p in intparts(t));return P,{p:i for i,p in enumerate(P)}
@lru_cache(None)
def wordinfo(w):
 l,g,r=gapword(w);return typ(w)[0],l,r,tuple(sorted(v for v in g if v))
@lru_cache(None)
def shifts(T,h,g):
 P,ix=profiles(T);u=[];v=[];q=h+((g,) if g else ());s=sum(q)
 for i,p in enumerate(P):
  if sum(p)+s<=T:u.append(i);v.append(ix[tuple(sorted(p+q))])
 return np.array(u,dtype=np.intp),np.array(v,dtype=np.intp)
def gaprows(base,ws,I=12,T=7):
 P,ix=profiles(T);N=len(ws);K=len(P);B=[wordinfo(w) for w in base if 'a' in w];W=[wordinfo(w) for w in ws];R=max(r for _,_,r,_ in B+W)
 D=np.zeros((N+1,I+1,R+1,K),dtype=np.int64)
 for a,l,r,h in B:
  if a<=I and sum(h)<=T:D[:,a,r,ix[h]]+=1
 for k,(a,l,r,h) in enumerate(W,1):
  if a<=I and sum(h)<=T:D[k,a,r,ix[h]]+=1
 C=np.zeros_like(D)
 for i in range(1,I+1):
  for a,l,r,h in B:
   if i<=a:continue
   for g in range(l,T-sum(h)+1):
    u,v=shifts(T,h,g);D[:,i,r,v]+=C[:,i-a,min(R,g-l),u]
  for k,(a,l,r,h) in enumerate(W,1):
   if i<=a:continue
   for g in range(l,T-sum(h)+1):
    u,v=shifts(T,h,g);D[k,i,r,v]+=C[k,i-a,min(R,g-l),u]
  C[:,i,:,:]=np.cumsum(D[:,i,:,:],axis=1)
 C=C[:,:,R,:];A=C[1:]-C[0];assert np.all(A>=0)
 for i in range(1,I+1):
  for j,p in enumerate(P):
   m=len(p);cap=0 if m>i-1 else math.factorial(i-1)//math.factorial(i-1-m)
   for n in Counter(p).values():cap//=math.factorial(n)
   rhs=cap-int(C[0,i,j]);row=A[:,i,j];assert rhs>=0 and np.all(row<=rhs),(base,i,p,rhs)
   if int(row.sum())>rhs:yield row,rhs,('gapmultiset',i,p)

def constraints(base,ws,adj,parts):
 R=Relax(ws);n=len(ws);types=list(map(typ,ws));cores=defaultdict(list);by=defaultdict(list)
 for M,grs in parts[:50]:
  for gr in grs:R.group(gr)
 for i,w in enumerate(ws):
  cores[w.strip('b')].append(i)
  if types[i][0] in (2,3):by[types[i]].append(i)
 for gr in list(cores.values())+list(by.values()):R.group(gr)
 for row,rhs,tag in rowcounts(base,ws):R.add(row,rhs,tag)
 for row,rhs,tag in gaprows(base,ws):R.add(row,rhs,tag)
 for Dct in [tuple(sorted(base+ws)),tuple(sorted(w[::-1] for w in base+ws))]:
  rows=automaton(Dct);scale=10**9
  for x in [F(2,3)]+[F(i,100) for i in range(30,93,3)]:
   y=certify(rows,x);budget=1-sum(x**a*y**b for a,b in map(typ,base));assert budget>=0
   R.add([int(scale*x**a*y**b) for a,b in types],int(scale*budget),('p',str(x),str(y)))
 fixed=Counter(map(typ,base));ts=sorted(set(types)|set(fixed));comb=math.comb
 for a,t in ts:
  for b,u in ts:
   if b<a or u<t or (a,t)==(b,u):continue
   M=(comb(b-a+u-t,b-a)+1)//2;cap=comb(b+u,b)-M*fixed[a,t]-fixed[b,u]
   R.add([M if it==(a,t) else int(it==(b,u)) for it in types],cap,'translate')
 return R

def separate(R,adj,frac,limit=60):
 n=R.n;V=[i for i in range(n) if frac[i]>1e-8];mask=sum(1<<i for i in V);old=len(R.rows)
 for mode in range(4):
  if mode==0:order=sorted(V,key=lambda v:-frac[v])
  elif mode==1:order=sorted(V,key=lambda v:-frac[v]/max(1,(~adj[v]&mask).bit_count()))
  elif mode==2:order=sorted(V,key=lambda v:-frac[v]*(adj[v]&mask).bit_count())
  else:order=sorted(V,key=lambda v:(-(adj[v]&mask).bit_count(),-frac[v]))
  for start in [-1]+order[:limit]:
   gr=[];avail=mask
   if start>=0:gr=[start];avail&=adj[start]
   for v in order:
    if (avail>>v)&1:gr.append(v);avail&=adj[v]
   if sum(frac[v] for v in gr)>1.00001:
    assert all((adj[i]>>j)&1 for i,j in itertools.combinations(gr,2));R.group(gr,tag='cut')
 return len(R.rows)-old

def combined_row(R,lam,div=10**6):
 m=[int(v)//div for v in lam];A=[0]*R.n;B=0
 for a,b,l in zip(R.rows,R.rhs,m):
  if l:
   B+=int(b)*l
   for i,z in enumerate(a):A[i]+=int(z)*l
 assert B>=0 and all(a>=0 for a in A);return A,B,m

def dp_group(old,options,T,inf):
 out=np.full(T+1,inf,dtype=np.int64)
 for value,cost in options:
  value=min(value,T);cost=min(cost,inf);z=np.empty(T+1,dtype=np.int64);z[:value+1]=old[0];z[value+1:]=old[1:T+1-value]
  np.minimum(z+cost,inf,out=z);np.minimum(out,z,out=out)
 return out

def dp_fix(groups,sc,A,B,T,fix=True):
 assert T>0 and B>=0 and all(a>=0 for a in A);assert sorted(i for g in groups for i in g)==list(range(len(sc)));assert 2*(B+1)<2**63
 inf=B+1;start=np.full(T+1,inf,dtype=np.int64);start[0]=0;opts=[[(0,0)]+sorted({(sc[i],A[i]) for i in g}) for g in groups];F=[start]
 for opt in opts:F.append(dp_group(F[-1],opt,T,inf))
 if int(F[-1][T])>B:return True,set(),set(),[],int(F[-1][T])
 if not fix:return False,set(),set(),[],int(F[-1][T])
 R=[None]*(len(groups)+1);R[-1]=start
 for j in range(len(groups)-1,-1,-1):R[j]=dp_group(R[j+1],opts[j],T,inf)
 fo=set();fi=set();must=[]
 for j,g in enumerate(groups):
  def other(v):
   v=max(0,T-v);return int(np.min(F[j][:v+1]+R[j+1][v::-1]))
  good=[i for i in g if A[i]+other(sc[i])<=B];fo.update(set(g)-set(good))
  if other(0)>B:
   if not good:return True,set(),set(),[],int(F[-1][T])
   if len(good)==1:fi.add(good[0])
   else:must.append(tuple(good))
 return False,fo,fi,must,int(F[-1][T])

def floor_row(A,B,cap=192):
 q=max(1,(B+cap-1)//cap);return [int(a)//q for a in A],B//q,q

def two_cost(groups,sc,A,B,C,E,T):
 """min exact C-cost for score >=s and A-cost <=b. Nonnegative costs;
 all entries saturate at E+1. Initial F[0,b]=0. Group choices include none.
 All A,B,C,E are integers; caller may independently floor-round each row."""
 assert T>=0 and B>=0 and E>=0 and all(v>=0 for v in A+C)
 assert sorted(i for g in groups for i in g)==list(range(len(sc)))
 assert 2*(E+1)<2**63
 inf=E+1;M=np.full((T+1,B+1),inf,dtype=np.int64);M[0,:]=0
 for g in groups:
  N=M.copy()
  for v,a,c in {(sc[i],A[i],C[i]) for i in g}:
   if a>B or c>E:continue
   v=min(v,T);z=np.empty((T+1,B+1-a),dtype=np.int64);z[:v+1]=M[0,:B+1-a];z[v+1:]=M[1:T+1-v,:B+1-a]
   np.minimum(z+c,inf,out=z);np.minimum(N[:,a:],z,out=N[:,a:])
  M=N
 return int(M[T,B])

def two_test():
 rng=random.Random(826)
 for _ in range(1000):
  n=rng.randrange(1,10);g=[]
  for i in range(n):
   if not g or rng.random()<.5:g.append([])
   g[-1].append(i)
  sc=[rng.randrange(1,7) for _ in range(n)];a=[rng.randrange(0,15) for _ in range(n)];c=[rng.randrange(0,15) for _ in range(n)];B=rng.randrange(0,30);E=rng.randrange(0,30);T=rng.randrange(1,20)
  vals=[sum(c[i] for i in p if i>=0) for p in itertools.product(*[[-1]+x for x in g]) if sum(sc[i] for i in p if i>=0)>=T and sum(a[i] for i in p if i>=0)<=B]
  assert two_cost(g,sc,a,B,c,E,T)==min([E+1]+vals)
 print('PASS 1000 exhaustive random two-cost grouped DP comparisons')

def cuts(R,adj,parts,lam,red,constant,T,nparts=4,nrows=4,twocost=True):
 # Dual bound using group max rather than independent Boolean maxima.
 sc=list(map(int,R.sc));fo=set();fi=set();must=[];checks=[];combos=[];A,B,m=combined_row(R,lam)
 combos.append((A,B,'dual'))
 for k in sorted(range(len(lam)),key=lambda i:-lam[i]*R.rhs[i]):
  if not lam[k]:continue
  a=list(map(int,R.rows[k]));b=R.rhs[k]
  if max(a)<=1 and b<=1:continue
  combos.append((a,b,('row',k,R.tags[k])))
  if len(combos)>=nrows:break
 for pi,(M,groups) in enumerate(parts[:nparts]):
  assert all((adj[i]>>j)&1 for g in groups for i,j in itertools.combinations(g,2))
  costs=[max([0]+[red[i] for i in g]) for g in groups];U=constant+sum(costs);delta=U-T*D
  if delta<0:return True,set(),set(),[],checks+[('group-dual',pi,str(U))]
  for g,mx in zip(groups,costs):
   good=[i for i in g if mx-red[i]<=delta];fo.update(set(g)-set(good))
   if mx>delta:
    if not good:return True,set(),set(),[],checks
    if len(good)==1:fi.add(good[0])
    else:must.append(tuple(good))
  for a,b,tag in combos:
   if b>=2**61:continue
   closed,o,z,gr,val=dp_fix(groups,sc,a,b,T);checks.append((str(tag),pi,val,b,len(o),len(z)))
   if closed:return True,set(),set(),[],checks
   fo|=o;fi|=z;must.extend(gr)
  if twocost and not (fo or fi) and pi<2:
   # Use the exact combined cost as the objective, and individually rounded
   # active rows as separate hard constraints. Numerical choice is irrelevant.
   c,e,_=floor_row(A,B,2048)
   for a,b,tag in combos[1:]:
    aa,bb,q=floor_row(a,b,144)
    val=two_cost(groups,sc,aa,bb,c,e,T);checks.append(('two',str(tag),pi,val,e,q))
    if val>e:return True,set(),set(),[],checks
 return False,fo,fi,must,checks

def analyze(base,ws,R0,L,nparts=4,nrows=4):
 adj=incompat(base,ws,R0);parts=partitions(ws,adj,N=250);R=constraints(base,ws,adj,parts)
 for _ in range(10):
  res,U,lam,red,constant=R.solve();delta=U-(L+1)*D
  if delta<0 or not separate(R,adj,res.x):break
 res,U,lam,red,constant=R.solve();delta=U-(L+1)*D
 out={'L':L,'pool':len(ws),'rows':len(R.rows),'U':str(U),'gap':delta/D,'closed':False,'reason':'unresolved','fixed_out':[],'fixed_in':[],'mandatory':[]}
 if delta<0:out.update(closed=True,reason='dual');return out,None
 fo={i for i,r in enumerate(red) if r< -delta};fi={i for i,r in enumerate(red) if r>delta}
 closed,of,inf,must,checks=cuts(R,adj,parts,lam,red,constant,L+1,nparts,nrows)
 out['checks']=checks
 if closed:out.update(closed=True,reason='group-exact');return out,None
 fo|=of;fi|=inf;out['fixed_out']=[ws[i] for i in sorted(fo)];out['fixed_in']=[ws[i] for i in sorted(fi)];out['mandatory']=[[ws[i] for i in g] for g in must]
 return out,(adj,parts,R,res,lam,red)

def close(root,i,maxnodes,nparts,nrows,trace):
 stats=Counter();seen=set();start=time.monotonic();rootbase,ex0,L0,_=get_branch(root,i)
 def rec(sel,ex,depth):
  stats['nodes']+=1;stats['depth']=max(stats['depth'],depth)
  if stats['nodes']>maxnodes or depth>80:return False
  key=(tuple(sorted(sel)),tuple(sorted(ex)))
  if key in seen:return True
  base=rootbase+list(sel);L=L0-sum(map(score,sel));R0=sp(base)
  if R0 is None or any(n>1 for (a,b),n in Counter(map(typ,base)).items() if a in (2,3)):
   stats['collision']+=1;return True
  if L<0:
   assert full_ud(base);print('LITERAL UD WITNESS',root,i,base,L,flush=True);stats['witness']+=1;return False
  ws,R0=pool(base,ex)
  if not ws:stats['empty']+=1;return True
  out,data=analyze(base,ws,R0,L,nparts,nrows)
  trace.write(json.dumps({'depth':depth,'selected':list(sel),'excluded':sorted(ex),**out},separators=(',',':'))+'\n');trace.flush()
  if out['closed']:stats[out['reason']]+=1;seen.add(key);return True
  fo=out['fixed_out'];fi=out['fixed_in']
  if set(fo)&set(fi):stats['contradiction']+=1;seen.add(key);return True
  if fo or fi:
   stats['fixed_out']+=len(fo);stats['fixed_in']+=len(fi);ok=rec(list(sel)+fi,set(ex)|set(fo),depth+1)
   if ok:seen.add(key)
   return ok
  adj,parts,R,res,lam,red=data;delta=int(out['U'])-(L+1)*D;n=len(ws);mandatory=[];opts=[]
  for q in out['mandatory']:
   gr=[ws.index(w) for w in q];assert all((adj[a]>>b)&1 for a,b in itertools.combinations(gr,2));mandatory.append((len(gr),0,gr))
  for row,b,l in zip(R.rows,R.rhs,lam):
   if b!=1 or int(row.max())!=1:continue
   gr=list(map(int,np.flatnonzero(row)));p=sum(res.x[a] for a in gr)
   if len(gr)<2 or any(not ((adj[a]>>b)&1) for a,b in itertools.combinations(gr,2)):continue
   if l>delta:mandatory.append((len(gr),-l,gr));continue
   if p<1e-8:continue
   W=sum(score(ws[a])*res.x[a] for a in gr);conflict=sum(adj[a].bit_count()*res.x[a] for a in gr)/max(p,1e-10)
   a=min(typ(ws[j])[0] for j in gr);priority=(6-a)**1.5*W*(1+conflict/max(1,n))/(1+len(gr)*0.45);opts.append((priority,gr))
  if mandatory:_,_,gr=min(mandatory);must=True
  elif opts:_,gr=max(opts,key=lambda x:x[0]);must=False
  else:gr=[max(range(n),key=lambda j:(min(res.x[j],1-res.x[j])*score(ws[j]),score(ws[j])))];must=False
  wgr=[ws[j] for j in gr];newex=set(ex)|set(wgr);stats['splits']+=1;stats['mandatory']+=int(must)
  trace.write(json.dumps({'depth':depth,'selected':list(sel),'excluded':sorted(ex),'split':wgr,'must':must},separators=(',',':'))+'\n');trace.flush()
  ok=True
  if not must and not rec(sel,newex,depth+1):ok=False
  for j in sorted(gr,key=lambda j:-res.x[j]):
   if not rec(list(sel)+[ws[j]],newex,depth+1):ok=False
   if stats['nodes']>maxnodes:break
  if ok:seen.add(key)
  return ok
 ok=rec([],set(ex0),0);return {'ok':ok,'root':root,'low':i,'base':rootbase,'stats':dict(stats),'seconds':round(time.monotonic()-start,3)}

def worker(task):
 r,i,out,n,p,q=task;out=pathlib.Path(out)
 try:
  with open(out/f'r{r}-low{i}.jsonl','w') as f:z=close(r,i,n,p,q,f)
 except Exception as e:
  import traceback;traceback.print_exc();z={'ok':False,'root':r,'low':i,'error':repr(e)}
 (out/f'r{r}-low{i}.result.json').write_text(json.dumps(z));return z

def main():
 p=argparse.ArgumentParser();p.add_argument('--out',default='exact');p.add_argument('--pairs',default='');p.add_argument('--nodes',type=int,default=300);p.add_argument('--parts',type=int,default=4);p.add_argument('--rows',type=int,default=4);p.add_argument('--workers',type=int,default=3);p.add_argument('--self-test',action='store_true');a=p.parse_args()
 if a.self_test:two_test();return
 out=pathlib.Path(a.out);out.mkdir(parents=True,exist_ok=True);pairs=[tuple(map(int,x.split(':'))) for x in a.pairs.split(',')] if a.pairs else [(r,i) for r,ls in PENDING.items() for i in ls];assert all(i in PENDING.get(r,[]) for r,i in pairs)
 with ProcessPoolExecutor(a.workers) as e:
  fs=[e.submit(worker,(r,i,str(out),a.nodes,a.parts,a.rows)) for r,i in pairs]
  for f in as_completed(fs):print('RESULT',json.dumps(f.result()),flush=True)
if __name__=='__main__':main()
