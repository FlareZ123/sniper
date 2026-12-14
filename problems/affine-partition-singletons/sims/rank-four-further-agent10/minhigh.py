import itertools,functools,collections,time
p=17

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
 return tuple(c)

def poly_of_points(A):
 c=(1,)
 for a in A:c=mul(c,((-a)%p,1))
 return c

@functools.lru_cache(None)
def prefix_options(n):
 tries=[collections.defaultdict(set) for _ in range(n)]
 for A in itertools.combinations(range(p),n):
  q=tuple(reversed(poly_of_points(A)))[1:]
  for j in range(n):tries[j][q[:j]].add(q[j])
 return tries

def solve_profile(A,n,e):
 n=tuple(n)+(13-e,)
 nmax=max(n); pre=[prefix_options(x) for x in n]
 powpol=[[poly_of_points([a]*k) for k in range(ni+1)] for a,ni in zip(A,n)]+[[(1,)]*(n[-1]+1)]
 levels=[]
 for j in range(1,nmax+1):
  active=[i for i in range(6) if n[i]>=j];lo=max(0,14-j);hi=min(16,30-j);h=hi-lo+1 if j<=15 else 0;hi=lo+h-1
  terms=[];mat=[[0]*len(active) for _ in range(h)]
  def make(k,s):
   if len(k)==6:
    if s:return
    pol=(1,)
    for i,ki in enumerate(k):pol=mul(pol,powpol[i][n[i]-ki])
    v=tuple(pol[ell] if ell<len(pol) else 0 for ell in range(lo,hi+1))
    if j in k:
     i=k.index(j);c=active.index(i)
     for r,x in enumerate(v):mat[r][c]=x
    elif any(v):terms.append((tuple((i,ki) for i,ki in enumerate(k) if ki),v))
    return
   i=len(k)
   for a in range(min(s,n[i])+1):make(k+[a],s-a)
  make([],j)
  ext=[row+[int(i==k) for k in range(h)] for i,row in enumerate(mat)]
  w=len(active);ii=0;piv=[]
  for col in range(w):
   k=next((k for k in range(ii,h) if ext[k][col]),None)
   if k is None:continue
   ext[ii],ext[k]=ext[k],ext[ii];z=pow(ext[ii][col],-1,p);ext[ii]=[x*z%p for x in ext[ii]]
   for k in range(h):
    if k!=ii and ext[k][col]:
     z=ext[k][col];ext[k]=[(x-z*y)%p for x,y in zip(ext[k],ext[ii])]
   piv.append(col);ii+=1
  free=[k for k in range(w) if k not in piv]
  levels.append((j,active,h,terms,ext,piv,free))
 c=[[1] for _ in n];nodes=[0]*(nmax+1);surv=[]
 def dfs(j):
  nodes[j-1]+=1
  if j>nmax:
   B=[]
   for i in range(5):
    pts=[x for x in range(p) if sum(a*pow(x,n[i]-k,p) for k,a in enumerate(c[i]))%p==0]
    assert len(pts)==n[i]
    B.extend((A[i],x) for x in pts)
   bad=[x for x in range(p) if sum(a*pow(x,n[5]-k,p) for k,a in enumerate(c[5]))%p==0];assert len(bad)==n[5]
   if all(len({(x-s*a)%p for a,x in B})==p for s in range(p) if s not in bad):surv.append((bad,B))
   return
  _,active,h,terms,ext,piv,free=levels[j-1];w=len(active)
  rhs=[0]*h
  for term,v in terms:
   z=1
   for i,k in term:
    z=z*c[i][k]%p
    if not z:break
   if z:
    for r,a in enumerate(v):rhs[r]=(rhs[r]-z*a)%p
  y=[sum(a*b for a,b in zip(row[w:],rhs))%p for row in ext]
  if any(y[len(piv):]):return
  opts=[pre[i][j-1].get(tuple(c[i][1:]),set()) for i in active]
  if j==1:
   opts[0]=opts[0]&{0};opts[-1]=opts[-1]&{0}
  if any(not x for x in opts):return
  for f in itertools.product(*(opts[k] for k in free)):
   v=[0]*w
   for k,x in zip(free,f):v[k]=x
   for i,k in enumerate(piv):v[k]=(y[i]-sum(ext[i][a]*v[a] for a in free))%p
   if any(x not in opt for x,opt in zip(v,opts)):continue
   for i,x in zip(active,v):c[i].append(x)
   dfs(j+1)
   for i in active:c[i].pop()
 dfs(1)
 return nodes, [len(L[6]) for L in levels],surv

def parse_profiles(fn,e):
 rows=[]
 for l in open(fn):
  if l.startswith(f'WITNESS e={e} '):
   a,b=l.strip().split(' A=')[1].split(' n=');rows.append((tuple(map(int,a.strip(',').split(','))),tuple(map(int,b.strip(',').split(',')))))
 reps=[];seen=set()
 for A,n in sorted(rows):
  key=min(tuple(sorted(((s*a+t)%17,m) for a,m in zip(A,n))) for s in range(1,17) for t in range(17))
  if key not in seen:seen.add(key);reps.append((A,n))
 return reps
if __name__=='__main__':
 import sys
 e=int(sys.argv[1]);rows=parse_profiles(sys.argv[2] if len(sys.argv)>2 else '/tmp/minhigh_profiles10.out',e)
 print('normalized profiles',len(rows),flush=True);start=time.time();total=0;ok=0;hist=collections.Counter();pos=0
 for i,(A,n) in enumerate(rows):
  if len(sys.argv)>3 and i<int(sys.argv[3]):continue
  if len(sys.argv)>4 and i>=int(sys.argv[4]):break
  nodes,free,surv=solve_profile(A,n,e);total+=sum(nodes);ok+=len(surv);pos+=bool(surv);hist[next((i for i,x in enumerate(nodes) if not x),len(nodes))]+=1
  print(i,A,n,'nodes',nodes,'nullities',free,'found',len(surv),flush=True)
  for B in surv:print('WITNESS',B,flush=True)
 print('e',e,'total',total,'found',ok,'positive profiles',pos,'first-empty-depth',sorted(hist.items()),'sec',time.time()-start)
