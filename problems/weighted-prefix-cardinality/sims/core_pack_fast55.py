#!/usr/bin/env python3
"""Hereditary marker-free bounds accelerate exact mixed-realization packing."""
from core_pack55 import *
def taskbase(tup):
 i,B1,j,S,T,markers=tup;R=sp(B1);target=g(j,S)+(j==5);V=[w for w in pool(j,S) if sp_add(B1,R,w) is not None];fixed=sum(score(*typ(w)[:2],j,S) for w in B1);weights=[score(*typ(w)[:2],j,S) for w in V];stats=Counter();opens=[];records=[]
 fix,opt=generate(B1,V,T);ubs={};rows0={};bad0={}
 for mask in range(32):
  if not udmask(B1,mask):continue
  rows,bad=row_system(mask,B1,V,fix,opt,j-2)
  if rows is None:stats['incompat']+=1;continue
  bad.update(i for i,w in enumerate(V) if i not in bad and not udmask(B1+[w],mask))
  rows={tuple(i for i in r if i not in bad) for r in rows};rows={r for r in rows if len(r)>1}
  stat,ub,x=glp({(r,1) for r in rows},weights,bad,target-fixed);stats['free_'+stat]+=1
  if stat!='open':ubs[mask]=ub+fixed
  else:ubs[mask]=10**9;rows0[mask]=rows;bad0[mask]=bad
 for m in markers:
  if m and sp_add(B1,R,'b'*m) is None:continue
  F=B1+(['b'*m] if m else []);markscore=score(0,m,j,S) if m else 0;needed=target-fixed-markscore
  left=[mask for mask,ub in ubs.items() if udmask(F,mask) and ub+markscore>=target]
  stats['inherited']+=sum(udmask(F,mask) and ub+markscore<target for mask,ub in ubs.items())
  if not left:continue
  if m:
   FR=sp(F);W=[w for w in V if sp_add(F,FR,w) is not None];WW=[score(*typ(w)[:2],j,S) for w in W];fx,op=generate(F,W,T)
  else:W=V;WW=weights;fx,op=fix,opt
  for mask in left:
   if m:
    rows,bad=row_system(mask,F,W,fx,op,j-2)
    if rows is None:stats['marker_incompat']+=1;continue
    bad.update(k for k,w in enumerate(W) if k not in bad and not udmask(F+[w],mask))
    stat,ub,x=glp({(r,1) for r in rows},WW,bad,needed);stats['marker_'+stat]+=1
    if stat!='open':continue
   else:rows,bad=rows0[mask],bad0[mask]
   rr,bad=pairrows(F,W,j-2,mask,rows,bad)
   if rr is None:continue
   ans=solve(F,W,mask,rr,bad,WW,needed,cap=300);stats['cut_closed' if ans[0] else 'cut_open']+=1;records.append((m,mask,*ans[:4]))
   if not ans[0]:opens.append([m,mask,ans[1],ans[2],ans[4]])
 return i,'open' if opens else 'closed',dict(stats),opens,records
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('j',type=int);p.add_argument('S',type=int);p.add_argument('lo',type=int);p.add_argument('hi',type=int);p.add_argument('--T',type=int,default=None);p.add_argument('--workers',type=int,default=4);p.add_argument('--markers',type=int,nargs='*',default=None);a=p.parse_args();j,S=a.j,a.S;T=a.T or S;bs=bases(j-2);assert len(bs)=={4:4500,5:3662}[j];markers=a.markers if a.markers is not None else [0]+list(range(3 if j==4 or S==2 else 2,S+1));tasks=[(i,B1,j,S,T,markers) for i,B1 in enumerate(bs) if a.lo<=i<a.hi]
 print('bases',len(tasks),'marker regimes',markers,flush=True);start=time.time();out=[];stats=Counter()
 with ProcessPoolExecutor(max_workers=a.workers) as e:
  for k,r in enumerate(e.map(taskbase,tasks,chunksize=4)):
   out.append(r);stats.update(r[2])
   if (k+1)%100==0:print(k+1,Counter(x[1] for x in out),stats,round(time.time()-start,1),flush=True)
 print('result',Counter(x[1] for x in out),stats,round(time.time()-start,2),flush=True)
 json.dump(out,open(f'corepack_fast_{j}_{S}_{T}_{a.lo}_{a.hi}.json','w'))
 assert all(r[1]=='closed' for r in out)
