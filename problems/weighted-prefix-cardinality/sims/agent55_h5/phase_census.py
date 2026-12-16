"""Phase-conditioned finite H5[S] obstruction census."""
from strong import *
from phase import *
from box import box_rows
from marker import marker_rows
from axis import axis_rows
import os,sys,time,json
from concurrent.futures import ProcessPoolExecutor,as_completed

def phase_pairrows(F,V,rs,m,D,f,r,rows,bad):
 rem=[i for i in range(len(V)) if i not in bad];U=[V[i] for i in rem]
 valid,G=graphphase(F,U,rs,m,D);val2,G2=graphboth(F,U,rs,f,r)
 if valid is None or val2 is None:return None,None
 bad.update(i for i,v,z in zip(rem,valid,val2) if not v or not z)
 ok=[k for k,i in enumerate(rem) if i not in bad];adj={i:sum(1<<j for j in ok if j!=i and not(G[i,j] and G2[i,j])) for i in ok}
 rr=set(rows)
 for i in ok:
  for j in indices(adj[i]&((1<<i)-1)):
   T=adj[i]&adj[j];cl=[i,j]
   while T:
    k=max(indices(T),key=lambda k:(T&adj[k]).bit_count());cl.append(k);T&=adj[k]
   rr.add((tuple(sorted(rem[k] for k in cl)),1))
 return rr,bad

def phase_solve(F,V,m,D,f,r,rows,prows,bad,weights,target,cap=300):
 nodes=0;cuts=0;stats=Counter();rng=Random(55);witness=None
 def feasible(S):
  L=F+[V[i] for i in S];return udboth(L,f,r) and udphase(L,m,D)
 def minimize(S,order):
  S=set(S)
  for i in order:
   if i in S and not feasible(sorted(S-{i})):S.remove(i)
  return tuple(sorted(S))
 def dfs(bad,forced):
  nonlocal nodes,cuts,witness
  nodes+=1
  if nodes>cap:return False
  if not feasible(sorted(forced)):stats['forced']+=1;return True
  if forced:
   ft=[V[i] for i in forced];sf=[typ(w)[:2] for w in ft if w.count('a')<=3]
   if len(sf)!=len(set(sf)):stats['sparse']+=1;return True
   bad=bad|{i for i,w in enumerate(V) if i not in bad and i not in forced and (typ(w)[:2] in sf or not feasible(sorted(forced|{i})))}
  for rep in range(20):
   stat,ub,x=glp2(rows,prows,weights,bad,target,forced);stats[stat]+=1
   if stat!='open':return True
   xx=dict(x);S=[i for i,v in x if v>.5];new=0
   T=[];loss=0.
   for i,v in sorted(x,key=lambda z:-z[1]):
    loss+=1-v
    if loss>=1-1e-8:break
    T.append(i)
   if T and not feasible(T):
    for k in range(6):
     order=T.copy()
     if k==0:order.sort(key=lambda i:xx[i])
     else:rng.shuffle(order)
     cut=minimize(T,order);row=(cut,len(cut)-1)
     assert not feasible(cut)
     if row not in rows:rows.add(row);cuts+=1;new+=1
    if new:continue
   if all(abs(v-1)<1e-8 for i,v in x):
    if feasible(S):witness=[V[i] for i in S];return False
    cut=minimize(S,S);row=(cut,len(cut)-1)
    assert not feasible(cut)
    if row not in rows:rows.add(row);cuts+=1;continue
   break
  frac=[(i,v) for i,v in x if i not in forced and i not in bad and 1e-8<v<1-1e-8]
  if frac:i,v=max(frac,key=lambda z:min(z[1],1-z[1])*weights[z[0]])
  else:
   rem=[i for i,v in x if i not in forced and i not in bad]
   if not rem:return False
   i=max(rem,key=lambda i:weights[i])
  return dfs(bad|{i},forced) and dfs(bad,forced|{i})
 result=dfs(set(bad),set());return result,nodes,cuts,dict(stats),witness

def taskphase(tup):
 i,B1,m,S,stage,fs=tup;assert m>=2;F=B1+['b'*m];R=sp(F);V0=[w for w in pool(5,S) if sp_add(F,R,w) is not None];fixed=sum(score(*typ(w)[:2],5,S) for w in F);target=g(5,S)+1-fixed;stats=Counter();opens=[];edges=automaton(B1);FR=[w[::-1] for w in F];reverse=[r for r in range(32) if udmask(FR,r)]
 for D in masks(m):
  if not udphase(F,m,D):stats['phase_base']+=1;continue
  V=[w for w in V0 if udphase(F+[w],m,D)];weights=[score(*typ(w)[:2],5,S) for w in V];fix,opt=generate(F,V,5);pfix,popt=phase_generate(F,V,m,5);pr=pressure_rows(F,V,edges)
  mr,mb=marker_rows(F,V,m,5);br,bb=box_rows(F,V,m,5);ppr,pbad=phase_rows(m,D,pfix,popt,mb|bb)
  if ppr is None:stats['phase_incompat']+=1;continue
  for f in fs:
   if not udmask(F,f):continue
   rows,bad=row_system(f,F,V,fix,opt,3)
   if rows is None:stats['incompat']+=1;continue
   bad|=pbad;bad.update(i for i,w in enumerate(V) if i not in bad and not udmask(F+[w],f))
   rr={(r,1) for r in rows}|mr|br|ppr
   ax,k=axis_rows(F,V,f);stat,ub,x=glp2(rr,pr+ax,weights,bad,target);stats[stat]+=1
   if stat!='open':continue
   if stage==0:opens.append([D,f,None]);continue
   for r in reverse:
    if f&r or not udboth(F,f,r):continue
    b2=bad|{i for i,w in enumerate(V) if i not in bad and not udboth(F+[w],f,r)}
    rr,b2=rows_both(f,r,F,V,fix,opt,3,b2)
    if rr is None:stats['both_incompat']+=1;continue
    rr.update((v,1) for v in rows);rr|=mr|br|ppr
    rem=[i for i in range(len(V)) if i not in b2];pp=pressure_rows(F,[V[i] for i in rem],edges);pp=[({rem[i]:v for i,v in a.items()},b) for a,b in pp]
    ax,k=axis_rows(F,V,f,r);pp+=ax;stat,ub,x=glp2(rr,pp,weights,b2,target);stats['both_'+stat]+=1
    if stat!='open':continue
    if stage==1:opens.append([D,f,r]);continue
    rr,b2=phase_pairrows(F,V,3,m,D,f,r,rr,b2)
    if rr is None:continue
    stat,ub,x=glp2(rr,pp,weights,b2,target);stats['pair_'+stat]+=1
    if stat!='open':continue
    if stage==2:opens.append([D,f,r]);continue
    ans=phase_solve(F,V,m,D,f,r,rr,pp,b2,weights,target,cap=300);stats.update({'solve_'+k:v for k,v in ans[3].items()})
    if not ans[0]:opens.append([D,f,r,ans[1],ans[2],ans[4]])
 return i,m,'open' if opens else 'closed',dict(stats),opens

if __name__=='__main__':
 S,stage=map(int,sys.argv[1:3]);path=sys.argv[3];ms=set(map(int,sys.argv[4].split(','))) if len(sys.argv)>4 else set(range(2,S+1));bs=bases(3);assert len(bs)==3662
 if path.endswith('.jsonl'):
  a=[json.loads(l) for l in open(path) if l.strip()];keys=[(r[0],r[1],[f for f,*_ in r[4]]) for r in a if r[2]=='open' and r[1] in ms]
 else:keys=[(i,m,list(range(32))) for i,m in json.load(open(path)) if m in ms]
 tasks=[(i,bs[i],m,S,stage,sorted(set(fs))) for i,m,fs in keys];start=time.time();tot=Counter();stats=Counter();out=[];p=f'phase_census_{S}_{stage}_{"-".join(map(str,sorted(ms)))}'
 print('tasks',len(tasks),flush=True)
 with open(p+'.jsonl','w') as f,ProcessPoolExecutor(max_workers=int(os.environ.get('WORKERS',4))) as e:
  futures=[e.submit(taskphase,t) for t in tasks]
  for k,fu in enumerate(as_completed(futures)):
   r=fu.result();f.write(json.dumps(r)+'\n');f.flush();out.append(r);tot[r[2]]+=1;stats.update(r[3])
   if (k+1)%10==0 or (len(tasks)<50 and r[2]=='open'):print(k+1,tot,stats,round(time.time()-start,1),flush=True)
 print('result',tot,stats,round(time.time()-start,2),flush=True)
 json.dump([[r[0],r[1]] for r in out if r[2]=='open'],open(p+'_hard.json','w'))
