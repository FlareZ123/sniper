from offset_lattice import *

def check_restricted(w,beta,H,ns,vs):
 if not ns:return 'empty'
 r=len(w);tau=(1-beta)/beta
 for a,b in H:
  cs=[w[a]*w[b]*sum(v[i]for i,x in enumerate(ns)if x[a]and x[b])-1 for v in vs];l,h=min(cs),max(cs);c=F(0)if l<=0<=h else min(abs(l),abs(h));d=(w[a]-1)*(w[b]-1)
  if d==0 and c!=0 or d and c*c*(tau+2)>tau*d:return 'pair_trace'
 if not gram_kernel(w,ns,H):return 'kernel'
 return 'survivor'

def main(path,out):
 rows=json.load(open(path));cache={};rem=[];cnt=Counter()
 for row in rows:
  w=tuple(map(F,row['w']));beta=F(row['beta']);r=len(w);H=[e for i,e in enumerate(combinations(range(r),2))if row['mask']>>i&1]
  if w not in cache:cache[w]=possible(w)
  ns,vs=cache[w];allN=[tuple((X>>i)&1 for i in range(r))for X in range(1,(1<<r)-1)if sum(w[i]for i in range(r)if X>>i&1)==r];rr,piv=rref([list(x)+[0]for x in allN],r);_,N,_=affine(rr,piv,r);constraints=[[z[i]/w[i]**2 for i in range(r)]for z in zip(*N)];D=derivatives(w,H,beta)[-1]
  seen=set();local=Counter()
  for v in vs:
   support=[x for x,p in zip(ns,v)if p];rr,piv=rref([list(x)+[0]for x in support+constraints+[D]],r);_,N,_=affine(rr,piv,r)
   if len(piv)==r:continue
   assert len(piv)==r-1;vec=tuple(z[0]for z in N)
   if vec in seen:continue
   seen.add(vec)
   keep=[i for i,x in enumerate(ns)if sum(a*b for a,b in zip(x,vec))==0];ks=set(keep);vs2=[tuple(v[i]for i in keep)for v in vs if all(not p or i in ks for i,p in enumerate(v))]
   good=[i for i in range(len(keep))if any(v[i]for v in vs2)];ns2=[ns[keep[i]]for i in good];vs2=[tuple(v[i]for i in good)for v in vs2]
   status=check_restricted(w,beta,H,ns2,vs2);local[status]+=1;cnt[status]+=1
   if status=='survivor':
    info={'row':row,'direction':list(map(str,vec)),'ns':[sum(x<<i for i,x in enumerate(a))for a in ns2],'vs':[[str(a)for a in v]for v in vs2]};rem.append(info);print('TANGENT SURV',row['mask'],row['beta'],info['direction'],info['ns'],'verts',len(vs2),flush=True)
  print('mask',row['mask'],'tangent',dict(local),flush=True)
 print('total',cnt,'remaining',len(rem));json.dump(rem,open(out,'w'))
if __name__=='__main__':main(sys.argv[1],sys.argv[2])
