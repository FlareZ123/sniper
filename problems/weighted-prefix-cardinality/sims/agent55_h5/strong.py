"""Two-sided actual residual masks and exact aggregate endpoint capacity."""
from pack import *
from itertools import product

lib.udboth.argtypes=[P,C.c_int,C.c_int,C.c_int];lib.udboth.restype=C.c_int
lib.graphboth.argtypes=[P,C.c_int,P,P,P,C.c_int,C.c_int,C.c_int,C.c_int,Qp,Qp];lib.graphboth.restype=C.c_int
def udboth(F,f,r):
 assert all(0<enc(w)<1<<16 for w in F)
 return bool(lib.udboth(ints(list(map(enc,F))),len(F),f,r))
def graphboth(F,V,sparse,f,r):
 n=len(V);assert all(0<enc(w)<1<<16 for w in F+V)
 F0=ints(list(map(enc,F)));V0=ints(list(map(enc,V)));aa=ints([w.count('a') for w in V]);bb=ints([w.count('b') for w in V]);valid=np.zeros(n,dtype=np.uint8);G=np.zeros((n,n),dtype=np.uint8)
 ok=lib.graphboth(F0,len(F),V0,aa,bb,n,sparse,f,r,valid.ctypes.data_as(Qp),G.ctypes.data_as(Qp));return (valid,G) if ok else (None,None)

@lru_cache(None)
def adj2(f,r):
 return tuple(sum(1<<j for j,q in enumerate(P0) if compat(f,p,q) and compat(r,p[::-1],q[::-1])) for p in P0)
@lru_cache(None)
def cl2(f,r):
 G=adj2(f,r);C=maximal_cliques([ALL&~(a|1<<i) for i,a in enumerate(G)])
 return C,tuple(tuple(k for k,c in enumerate(C) if c>>i&1) for i in range(36))
@lru_cache(500000)
def omega(f,r,S):
 if not S:return 0
 G=adj2(f,r);i=min(indices(S),key=lambda i:(S&G[i]).bit_count());T=S^(1<<i)
 # If i is adjacent to everything else, every maximum can include it.
 if T&G[i]==T:return 1+omega(f,r,T)
 return max(omega(f,r,T),1+omega(f,r,T&G[i]))
def pointset(P,G):
 S=0
 for p,n in P.items():
  if n!=1 or S&~G[p]:return None
  S|=1<<p
 return S

def rows_both(f,r,F,V,fix,opt,rs,initialbad):
 G=adj2(f,r);C,INC=cl2(f,r);bad=set(initialbad);rows=set();fixed={}
 for c,P in fix.items():
  S=pointset(P,G)
  if S is None:return None,None
  fixed[c]=S
 # First prune all individually impossible tokens in every core.
 for c,D in opt.items():
  fp=fixed.get(c,0)
  for i,P in D.items():
   if i in bad:continue
   S=pointset(P,G)
   if S is None or any(fp&~G[p] for p in indices(S)):bad.add(i)
 for t in {(w.count('a'),w.count('b')) for i,w in enumerate(V) if i not in bad and w.count('a')<=rs}:
  rr=tuple(i for i,w in enumerate(V) if i not in bad and (w.count('a'),w.count('b'))==t)
  if len(rr)>1:rows.add((rr,1))
 # Capacity one for incompatible cliques; exact maximum compatible endpoint
 # cardinality for the whole core, with multiplicities in coefficients.
 for c,D in opt.items():
  d={i:P for i,P in D.items() if i not in bad}
  if len(d)<2:continue
  oc=defaultdict(list);S=0;rr=[]
  for i,P in d.items():
   seen=set()
   for p in P:
    S|=1<<p;seen.update(INC[p])
   for k in seen:oc[k].append(i)
   rr.extend([i]*len(P))
  for v in oc.values():
   if len(v)>1:rows.add((tuple(sorted(v)),1))
  cap=omega(f,r,S)
  if len(rr)>cap:rows.add((tuple(sorted(rr)),cap))
 return rows,bad

# Integer LP rows may have repeated variable indices (token multiplicity).
def glp2(rows,prows,weights,bad,target,forced=()):
 n=len(weights);rem=[i for i in range(n) if i not in bad and i not in forced];fixed=sum(weights[i] for i in forced);t=target-fixed
 if t<=0:return 'open',fixed,[(i,1.) for i in forced]
 if sum(weights[i] for i in rem)<t:return 'cap',fixed+sum(weights[i] for i in rem),None
 fs=set(forced);ix={i:k for k,i in enumerate(rem)};rr={}
 for r,b in rows:
  b-=sum(i in fs for i in r)
  if b<0:return 'cap',-1,None
  row=tuple(i for i in r if i in ix)
  if len(row)>b:rr[row]=min(rr.get(row,b),b)
 rr=sorted(rr.items());ind=[];ptr=[0];data=[];rhs=[];exact=[];sc=[]
 for r,b in rr:
  a=Counter(r);ind.extend(ix[i] for i in a);data.extend(float(v) for v in a.values());ptr.append(len(ind));rhs.append(float(b));exact.append((a,b));sc.append(1)
 for ar,b in prows:
  b-=sum(ar.get(i,0) for i in fs)
  ar={i:v for i,v in ar.items() if i in ix and v};ind.extend(ix[i] for i in ar);data.extend(float(v)/10**8 for v in ar.values());ptr.append(len(ind));rhs.append(float(b)/10**8);exact.append((ar,b));sc.append(10**8)
 if not exact:return 'open',fixed+sum(weights[i] for i in rem),[(i,1.) for i in (*forced,*rem)]
 A=csr_matrix((np.array(data),ind,ptr),shape=(len(exact),len(rem)))
 w=np.array([weights[i] for i in rem],dtype=float);res=linprog(-w,A_ub=A,b_ub=rhs,bounds=(0,1),method='highs')
 den=10**12
 def check(mult):
  caps={i:weights[i]*den for i in rem};ub=0
  for (r,b),y in zip(exact,mult):
   if y:
    ub+=b*y
    for i,v in r.items():caps[i]-=y*v
  ub+=sum(max(0,caps[i]) for i in rem)
  assert all(y>=0 for y in mult)
  return ub
 if not res.success:
  from scipy.sparse import hstack
  aug=hstack([A,-np.ones((len(exact),1))],format='csr')
  res2=linprog(np.r_[np.zeros(len(rem)),1.],A_ub=aug,b_ub=rhs,bounds=[(0,1)]*len(rem)+[(0,None)],method='highs')
  if res2.success and res2.x[-1]>0:
   for scale in (10**3,10**6,10**9):
    ub=check([max(0,round(-x*den*scale/s)) for x,s in zip(res2.ineqlin.marginals,sc)])
    if ub<t*den:return 'infeas-certified',fixed+ub//den,None
  return 'open',fixed+sum(weights[i] for i in rem),[(i,1.) for i in (*forced,*rem)]
 ub=check([max(0,round(-x*den/s)) for x,s in zip(res.ineqlin.marginals,sc)])
 if ub<t*den:return 'lp',fixed+ub//den,None
 return 'open',fixed+float(ub)/den,[(i,1.) for i in forced]+[(rem[k],float(x)) for k,x in enumerate(res.x) if x>1e-8]

def pairrows2(F,V,rs,f,r,rows,bad):
 valid,G=graphboth(F,V,rs,f,r)
 if valid is None:return None,None
 bad.update(i for i,v in enumerate(valid) if not v)
 rem=[i for i in range(len(V)) if i not in bad];adj={i:sum(1<<j for j in rem if j!=i and not G[i,j]) for i in rem}
 rr=set(rows)
 for i in rem:
  for j in indices(adj[i]&((1<<i)-1)):
   T=adj[i]&adj[j];cl=[i,j]
   while T:
    k=max(indices(T),key=lambda k:(T&adj[k]).bit_count());cl.append(k);T&=adj[k]
   rr.add((tuple(sorted(cl)),1))
 return rr,bad

def solve2(F,V,f,r,rows,prows,bad,weights,target,cap=300):
 nodes=0;cuts=0;stats=Counter();rng=Random(55);witness=None;FR=[w[::-1] for w in F];VR=[w[::-1] for w in V]
 def feasible(S):
  return udboth(F+[V[i] for i in S],f,r)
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
   bad=bad|{i for i,w in enumerate(V) if i not in bad and i not in forced and (typ(w)[:2] in sf or not udboth(F+ft+[w],f,r))}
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
