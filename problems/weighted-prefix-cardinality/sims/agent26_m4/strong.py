"""Exact phase profile + mixed-list covers, adaptive modular graph LP."""
from refine import *
from modular import *
from phase_profile import RepeatPhase,MixedCover
from gap_markov import best_iid,iid_exact_rows
import argparse,pathlib,time

def lp(rows,cs):
 n=len(cs);ri=[];ci=[];va=[];rhs=[];scales=[]
 for k,(r,b) in enumerate(rows.items()):
  s=max(1,abs(b),max((abs(v) for i,v in r),default=1));scales.append(s);rhs.append(b/s)
  for i,v in r:ri.append(k);ci.append(i);va.append(v/s)
 A=csr_matrix((va,(ri,ci)),shape=(len(rows),n));sol=linprog(-np.array(cs,dtype=float),A_ub=A,b_ub=rhs,bounds=(0,1),method='highs')
 if not sol.success:return None,None,None,None
 lam=[max(0,round(-float(v)*DUAL/s)) for v,s in zip(sol.ineqlin.marginals,scales)]
 red=[DUAL*c for c in cs];U=0
 for (r,b),l in zip(rows.items(),lam):
  if not l:continue
  U+=l*b
  for i,c in r:red[i]-=l*c
 U+=sum(max(0,v) for v in red)
 return sol,lam,red,U

def system(base,V,o,B,I=6,T=5):
 V,adj,_=mod_graph(base,V,4,DS[o])
 if V is None:return None
 while True:
  rows=occupancy(base,V,o,I=I,T=T)
  if rows is None:return None
  ex={i for r,b in rows.items() for i,c in r if c>b}
  if not ex:break
  V,adj,_=mod_graph(base,tuple(w for i,w in enumerate(V) if i not in ex),4,DS[o])
 n=len(V);cs=[cost(*info(w)[:2]) for w in V]
 for r,b in rows.items():
  if len(r)>30:continue
  for (i,u),(j,v) in combinations(r,2):
   if u+v>b:adj[i]&=~(1<<j);adj[j]&=~(1<<i)
 for r in greedy_clique_rows(adj,n,cs):rows[r]=min(1,rows.get(r,1))
 aut=automaton(tuple(w for w in base if info(w)[1]==1))
 for x in XS[:19]:
  y=certify(aut,x);b=int(P*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)));assert b>=0
  r=tuple((i,int(P*x**info(w)[0]*y**info(w)[1])) for i,w in enumerate(V));rows[r]=min(b,rows.get(r,b))
 for i in range(n):
  for j in bits(((1<<i)-1)&~adj[i]):rows[((j,1),(i,1))]=1
 for r,b in finite_rows(base,V):rows[r]=min(b,rows.get(r,b))
 sol,lam,red,U=lp(rows,cs)
 if U is None:raise RuntimeError('LP failed')
 return V,adj,rows,lam,red,U,cs

def load(k):
 bad=json.load(open('phase_m4s4_all.json'))['bad'];ids,o,B,_=bad[k]
 for l in open('m4s4.txt'):
  v=list(map(int,l.split()));i=v.index(0)
  if v[:i]==ids:return tuple(map(decode,ids)),tuple(map(decode,v[i+1:])),o,B
 raise KeyError(k)

def clique_cut(rows,adj,x):
 n=len(x);V=[i for i,v in enumerate(x) if v>1e-7];full=sum(1<<i for i in V);before=len(rows)
 for order in [sorted(V,key=lambda i:-x[i]),sorted(V,key=lambda i:(adj[i]&full).bit_count()),sorted(V,key=lambda i:-x[i]/max(1,(adj[i]&full).bit_count()))]:
  for start in [-1]+order[:min(len(order),40)]:
   J=[];P=full
   if start>=0:J=[start];P&=~(adj[start]|(1<<start))
   for i in order:
    if P>>i&1:J.append(i);P&=~(adj[i]|(1<<i))
   if sum(x[i] for i in J)>1.00001:
    assert all(not(adj[i]>>j&1) for i,j in combinations(J,2));r=tuple((i,1) for i in sorted(J));rows[r]=1
 return len(rows)-before

def gap_cover(rows,base,V,x):
 W=[w for w in base if 'a' in w];rho,p=best_iid(tuple(W)+V,[1]*len(W)+list(x),4,5,G=10,starts=0)
 if rho<1.00001:return 0
 before=len(rows)
 for t in (1,3,7):
  a,c=iid_exact_rows(base,V,p,4,5,x,t)
  for th in (.99999,.9,.5,.1):
   J=[i for i,v in enumerate(x) if v>th];d=[sum(r[i] for i in J)-1 for r in a]
   if not d or min(d)<=0:continue
   M=10**9;g=[max(min(F(1),r[i]/s) for r,s in zip(a,d)) for i in J];co=[(M*z.numerator+z.denominator-1)//z.denominator for z in g]
   r=tuple((i,z) for i,z in zip(J,co) if z);b=sum(co)-M;assert b>=0
   assert all(z==M or z*s>=M*q[i] for q,s in zip(a,d) for i,z in zip(J,co))
   if sum(z*x[i] for i,z in r)>b+1e-5:rows[r]=min(b,rows.get(r,b))
 return len(rows)-before

def strong_system(base,V,o,B,I=10,T=7,rounds=10,gap=False):
 z=system(base,V,o,B)
 if z is None:return 'phase',None
 V,adj,rows,lam,red,U,cs=z
 if U<DUAL*(B+1):return 'dual',U
 rp=RepeatPhase(base,V,4,o,I,T);rp.add(rows);mix=MixedCover(rp);stat=Counter()
 for k in range(rounds+1):
  sol,lam,red,U=lp(rows,cs)
  if U is None:rp.close();return 'unresolved',None
  if U<DUAL*(B+1):rp.close();return 'dual',U
  if k==rounds:break
  x=sol.x;n=rp.add(rows,x);stat['secant']+=n
  n1=mix.add(rows,x);stat['mixed']+=n1
  n2=clique_cut(rows,adj,x);stat['clique']+=n2
  n3=gap_cover(rows,base,V,x) if gap else 0;stat['gap']+=n3
  if not(n+n1+n2+n3):break
 rp.close();return 'branch',(V,adj,rows,lam,red,U,cs,sol.x,dict(stat))

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('indices',nargs='+',type=int);p.add_argument('--gap',action='store_true');p.add_argument('--I',type=int,default=10);p.add_argument('--T',type=int,default=7);p.add_argument('--rounds',type=int,default=8);p.add_argument('--out',default='strong.json');a=p.parse_args();out=[]
 for k in a.indices:
  t=time.monotonic();base,V,o,B=load(k);s,z=strong_system(base,V,o,B,a.I,a.T,a.rounds,a.gap)
  v={'k':k,'B':B,'kind':s,'U':z[5] if s=='branch' else z,'cuts':z[-1] if s=='branch' else {},'secs':round(time.monotonic()-t,3)};out.append(v);print(v,flush=True)
  pathlib.Path(a.out).write_text(json.dumps(out))
