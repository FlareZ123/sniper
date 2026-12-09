"""Complete saturated order-24 char-5 residual search, streaming by matrix orbit.
Input files /tmp/order24_bad.json and /tmp/p5_local_survivors.json.
"""
from order24_p5_sheets import *
from order24_p5_degrees import DegreeFilter

def run(i,j,r,o,verbose=False):
 E=list(map(tuple,r['edges']));caps={e:3 if list(e) in r['E'] else 4 for e in E};nZ=max(max(e) for e in E)+1;N=24-nZ;cols=o['cols'];fixed=o['fixed'];allcols=fixed+cols
 maps,cyc,forbid=cochain_data(E,allcols);supp=[{v for k,e in enumerate(E) if c[k] for v in e} for c in allcols]
 forbid|={e for e in I.combinations(range(nZ),2) if e not in E and not any(set(e)<=S for S in supp)}
 ds,qs=degree_options(24,E,caps,r['S'],r['T']);DF=DegreeFilter(E,caps,ds,qs,N);maxd=[max(d[v] for d,_ in ds) for v in range(nZ)]
 stats=C.Counter();out=[];t=time.time()
 for H,a,tris in enumerate_H(E,caps,forbid,maps,5,maxd):
  stats['H']+=1
  if verbose and stats['H']%1000==0:print('progress',i,j,stats['H'],dict(stats),'time',time.time()-t,flush=True)
  profiles=list(target_profiles(E,caps,H,a,tris,cols,fixed));stats['profiles']+=len(profiles)
  if not profiles:stats['no_profile']+=1;continue
  U,good=DF(H,a,tris,cols);k=small_bound(N,len(cols),U)
  if k<0:stats['degree_fail']+=1;continue
  stats['H_degree']+=1
  for profile in profiles:
   sizes=profile_bounds(E,caps,H,a,tris,cols,fixed,profile,good,N)
   if not sizes:stats['profile_fail']+=1;continue
   stats['size_profiles']+=1;stats['sizes']+=len(sizes);cache={};valid_sizes=[]
   for ks,deg in sorted(sizes,key=lambda x:min(x[0])):
    valid=True
    for jj in sorted(range(len(ks)),key=lambda jj:ks[jj]):
     kk=ks[jj]
     if kk>8:continue # explicit relaxed cutoff; may leave survivors for a final joint test.
     if (jj,kk) not in cache:
      ans,st=sheet_search(E,caps,H,a,tris,cols,fixed,profile,jj,kk,cyc);cache[jj,kk]=bool(ans);stats.update(st);stats['tests']+=1
     if not cache[jj,kk]:valid=False;break
    if valid:valid_sizes.append(ks);stats['valid_sizes']+=1
   if valid_sizes:out.append((i,j,sorted(H),profile,valid_sizes));stats['valid_profiles']+=1
 print('CASE',i,j,'allowed',math.comb(nZ,2)-len(E)-len(forbid),'degrees',len(ds),'stats',dict(stats),'time',time.time()-t,flush=True)
 return out,stats

if __name__=='__main__':
 J=json.load(open('/tmp/order24_bad.json'));A=json.load(open('/tmp/p5_local_survivors.json'));t=time.time();tot=C.Counter();out=[]
 import sys,os
 sel=set(map(int,sys.argv[1:]));
 for o in A:
  i,j=o['i'],o['j']
  if sel and i not in sel:continue
  xx,ss=run(i,j,J[i],o,True);out+=xx;tot.update(ss)
  json.dump({'out':xx,'stats':ss},open('/tmp/p5_pipeline_case_%d_%d.json'%(i,j),'w'))
 print('total',tot,'out',len(out),'time',time.time()-t,flush=True)
