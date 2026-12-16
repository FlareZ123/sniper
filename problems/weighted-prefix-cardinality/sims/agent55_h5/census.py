"""Root and two-sided-mask census. Incremental output, no capped branch claims."""
from strong import *
from marker import marker_rows
from box import box_rows
from axis import axis_rows
import sys,time,json,os
from concurrent.futures import ProcessPoolExecutor,as_completed
@lru_cache(1024)
def getedges(B1):return automaton(B1)

def taskroot(tup):
 i,B1,m,S,T,stage=tup;j=5;F=B1+(['b'*m] if m else []);R=sp(F);V=[w for w in pool(j,S) if sp_add(F,R,w) is not None];fixed=sum(score(*typ(w)[:2],j,S) for w in F);target=g(j,S)+1-fixed;stats=Counter();opens=[]
 fix,opt=generate(F,V,T);weights=[score(*typ(w)[:2],j,S) for w in V];edges=getedges(tuple(B1));pr=pressure_rows(F,V,edges)
 mr,mb=marker_rows(F,V,m,T)
 if mr is None:return i,m,'closed',{'marker_incompat':1},[]
 FR=[w[::-1] for w in F];reverse=[r for r in range(32) if udmask(FR,r)]
 fix5=opt5=None;br=bb=None
 for f in range(32):
  if not udmask(F,f):continue
  rows,bad=row_system(f,F,V,fix,opt,j-2)
  if rows is None:stats['incompat']+=1;continue
  bad|=mb
  bad.update(i for i,w in enumerate(V) if i not in bad and not udmask(F+[w],f))
  rr={(r,1) for r in rows}|mr
  ax,k=axis_rows(F,V,f);stat,ub,x=glp2(rr,pr+ax,weights,bad,target);stats[stat]+=1
  if stat!='open':continue
  if stage==0:opens.append([f,None]);continue
  if fix5 is None:
   fix5,opt5=(generate(F,V,5) if T<5 else (fix,opt))
   br,bb=box_rows(F,V,m,5)
   if br is None:return i,m,'closed',{'box_incompat':1},[]
  for r in reverse:
   if f&r or not udboth(F,f,r):continue
   b2=bad|bb|{i for i,w in enumerate(V) if i not in bad and not udboth(F+[w],f,r)}
   rr,b2=rows_both(f,r,F,V,fix5,opt5,j-2,b2)
   if rr is None:stats['both_incompat']+=1;continue
   rr.update((v,1) for v in rows);rr|=mr|br
   ax,k=axis_rows(F,V,f,r);stat,ub,x=glp2(rr,pr+ax,weights,b2,target);stats['both_'+stat]+=1
   if stat!='open':continue
   rem=[i for i in range(len(V)) if i not in b2];pp=pressure_rows(F,[V[i] for i in rem],edges)
   pp=[({rem[i]:v for i,v in a.items()},b) for a,b in pp]+ax
   stat,ub,x=glp2(rr,pp,weights,b2,target);stats['reprice_'+stat]+=1
   if stat!='open':continue
   if stage==1:opens.append([f,r]);continue
   rr,b2=pairrows2(F,V,j-2,f,r,rr,b2)
   if rr is None:continue
   stat,ub,x=glp2(rr,pp,weights,b2,target);stats['pair_'+stat]+=1
   if stat!='open':continue
   if stage==2:opens.append([f,r]);continue
   ans=solve2(F,V,f,r,rr,pp,b2,weights,target,cap=300);stats.update({'solve_'+k:v for k,v in ans[3].items()})
   if not ans[0]:opens.append([f,r,ans[1],ans[2],ans[4]])
 return i,m,'open' if opens else 'closed',dict(stats),opens

if __name__=='__main__':
 S,T,stage=map(int,sys.argv[1:4]);keys=json.load(open(sys.argv[4]));lo=int(sys.argv[5]) if len(sys.argv)>5 else 0;hi=int(sys.argv[6]) if len(sys.argv)>6 else len(keys);bs=bases(3);assert len(bs)==3662
 tasks=[(i,bs[i],m,S,T,stage) for i,m in keys[lo:hi]];start=time.time();tot=Counter();stats=Counter();out=[];p=f'census_{S}_{T}_{stage}_{lo}_{hi}'
 print('tasks',len(tasks),flush=True)
 with open(p+'.jsonl','w') as f,ProcessPoolExecutor(max_workers=int(os.environ.get("WORKERS",4))) as e:
  for k,r in enumerate(e.map(taskroot,tasks,chunksize=1)):
   f.write(json.dumps(r)+'\n');f.flush();out.append(r);tot[r[2]]+=1;stats.update(r[3])
   if (k+1)%100==0 or (len(tasks)<200 and (k+1)%10==0):print(k+1,tot,stats,round(time.time()-start,1),flush=True)
 print('result',tot,stats,round(time.time()-start,2),flush=True)
 json.dump([[r[0],r[1]] for r in out if r[2]=='open'],open(p+'_hard.json','w'))
