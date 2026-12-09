#!/usr/bin/env python3
import census as C,ordinary_balance as B,region_budget as R,collections as K,sys,time,pickle

def main(N=84,mod=0,rem=1,maxT=100):
 a=N//14;groups=K.defaultdict(list)
 for row in C.arithmetic(N):
  if sum(row[:2])<=maxT:groups[row[:3]].append(row)
 stats=K.Counter();sur=[];start=time.time()
 items=sorted(groups.items(),key=lambda z:(sum(z[0][:2]),z[0]))
 for i,((p,q,l),rr) in enumerate(items):
  if i%rem!=mod:continue
  counts=K.Counter();st=time.time();maxF=max(r[3] for r in rr)
  for cycs,roots,aligned,split,nr in C.all_cycle_multisets(p,q,l,a):
   counts['cycle_multisets']+=1
   for bm in C.bmatch_counts(split,maxF):
    counts['b_count_match']+=1
    f0=sum(C.BP[e][0] for e in bm);nr1=nr
    for e in bm:nr1=C.plus(nr1,C.BP[e][2])
    for row in rr:
     extra=row[3]-f0
     if extra<0 or extra%6:continue
     vals=list(C.feasible_stubs(N,cycs,bm,extra,row,nr1,roots))
     if not vals:continue
     counts['valid']+=1
     vs=[v for v in vals if R.poss(B.special_counts(cycs,bm,extra,row,v[0],v[1]),v[2],v[3])]
     if vs:sur.append((cycs,bm,extra,row,vs));counts['ordinary']+=1
  stats+=counts;print((p,q,l),counts,'total',stats,'elapsed',round(time.time()-start,2),'group',round(time.time()-st,2),flush=True)
 print('FINAL',N,stats,len(sur),'hist',K.Counter(x[3][:2] for x in sur),flush=True)
 pickle.dump(sur,open(f'direct_sur_{N}_{mod}_{rem}_{maxT}.pkl','wb'))
if __name__=='__main__':main(*map(int,sys.argv[1:]))
