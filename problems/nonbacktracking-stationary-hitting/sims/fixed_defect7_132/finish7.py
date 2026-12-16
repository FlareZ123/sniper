"""Exact final pair-trace, bounded-offset and tangent-lattice checks."""
from high_all7 import *
from tangent_spectral import check_restricted,main as tangent_screen

def data(row,cache):
 w=tuple(map(F,row['w']));beta=F(row['beta']);H=[e for i,e in enumerate(combinations(range(7),2))if row['mask']>>i&1]
 if w not in cache:cache[w]=possible(w)
 ns,vs=cache[w]
 return w,beta,H,ns,vs

def restrict(ns,vs):
 good=[i for i in range(len(ns))if any(v[i]for v in vs)]
 return [ns[i]for i in good],[tuple(v[i]for i in good)for v in vs]

def main(path,pairpath,tanpath):
 cache={};rows=json.load(open(path));remain=[];count=Counter()
 for row in rows:
  w,beta,H,ns,vs=data(row,cache);status=check_restricted(w,beta,H,ns,vs);count[status]+=row['mult']
  if status=='survivor':remain.append(row)
 print('pair-trace masks',count,'orbits',len(remain),flush=True);assert len(remain)==19
 with open(pairpath,'w')as f:json.dump(remain,f)
 tangent_screen(pairpath,tanpath)
 tangent=json.load(open(tanpath));assert len(tangent)==3
 for info in tangent:
  row=info['row'];w,beta,H,_,_=data(row,cache);direction=tuple(map(F,info['direction']));twins=tuple(i for i,x in enumerate(direction)if x);assert len(twins)==2 and direction[twins[0]]==-direction[twins[1]] and beta==F(3,4)
  a,b=twins;assert w[a]==w[b]==F(7,3) and (a,b)not in H
  assert all(((min(a,i),max(a,i))in H)==((min(b,i),max(b,i))in H)for i in range(7)if i not in twins)
  ns=[tuple((a>>i)&1 for i in range(7))for a in info['ns']];vs=[tuple(map(F,v))for v in info['vs']];keep=[]
  for v in vs:
   support=[x for x,p in zip(ns,v)if p];y,z=system_extra(w,H,beta,support,twins=twins)
   if possibles(y,z,F(81,14)):keep.append(v)
  status=check_restricted(w,beta,H,*restrict(ns,keep));print('tangent lattice',row['mask'],twins,len(keep),status,flush=True);assert status!='survivor'
 # Bounded offsets: all incidence vertices, including rank-deficient ones.
 nres=0
 for row in remain:
  w,beta,H,ns,vs=data(row,cache);keep=[v for v in vs if system(w,H,beta,[x for x,p in zip(ns,v)if p])[0]]
  status=check_restricted(w,beta,H,*restrict(ns,keep));print('bounded lattice',row['mask'],len(keep),status,flush=True)
  if status!='survivor':continue
  raw,na,nf,cnt,rem=residue_masks(w,H,beta,ns,vs);print('residues',row['mask'],raw,na,nf,cnt,'surviving',len(rem),flush=True)
  for mask,supp in rem:
   nres+=1;res=high_screen(w,H,beta,supp);print('high exception',row['mask'],mask,res,flush=True);assert not res[2]
 assert nres==4
 print('EXCLUDED: all fixed minimum complement deficiency r=7 limiting configurations',flush=True)
if __name__=='__main__':main(*sys.argv[1:])
