#!/usr/bin/env python3
"""Safe-axis triple/clique cuts, exact fixing, type-language pressure.
Numeric LP only proposes multipliers; exact integer arithmetic decides closures."""
from safe_axis_census22 import *
import glob
Dptr=C.POINTER(C.c_double)
lib.triple22.argtypes=[P,C.c_int,P,C.c_int,Dptr,C.c_int,P];lib.triple22.restype=C.c_int
lib.supports22.argtypes=[P,C.c_int,P,C.c_int,Dptr,C.c_int,P,C.c_int,C.c_int];lib.supports22.restype=C.c_int

def triple_cuts(D,V,sol,caps,G,maxrows=5000):
 J=sorted((i for i in range(len(V))if caps[i] and sol[i]>1e-7),key=lambda i:sol[i],reverse=True)
 if len(J)<3:return []
 out=(C.c_int*(maxrows*3))();loss=(C.c_double*len(J))(*(max(0,1-sol[i])for i in J))
 z=lib.triple22(ints(list(map(enc,D))),len(D),ints([enc(V[i])for i in J]),len(J),loss,maxrows,out)
 assert z>=0
 rows=[]
 for p in range(z):
  ids=tuple(J[out[3*p+j]]for j in range(3))
  if any(G[i]>>j&1 for i,j in combinations(ids,2)):continue
  assert sp(D+[V[i]for i in ids]) is None
  rows.append(({i:1 for i in ids},2))
 return rows

def lifted_triples(G,sol,caps,triples,rounds=3):
 n=len(G);stars=defaultdict(list)
 for a,b,c in triples:
  stars[a].append((b,c));stars[b].append((a,c));stars[c].append((a,b))
 out={};rnd=Random(2211)
 for u,E in stars.items():
  if not caps[u] or sol[u]<=1e-7:continue
  adj=defaultdict(int);V=0
  for a,b in E:
   if caps[a] and caps[b] and sol[a]+sol[u]>1+1e-7 and sol[b]+sol[u]>1+1e-7:
    adj[a]|=1<<b;adj[b]|=1<<a;V|=(1<<a)|(1<<b)
  if not V:continue
  H={v:(G[v]|adj[v])&V for v in bits(V)};w={v:sol[v]+sol[u]-1 for v in H}
  for r in range(rounds):
   if r==0:order=sorted(H,key=lambda v:(w[v],H[v].bit_count()),reverse=True)
   elif r==1:order=sorted(H,key=lambda v:(sum(w[j]for j in bits(H[v])),w[v]),reverse=True)
   else:order=sorted(H,key=lambda v:w[v]*(0.7+0.6*rnd.random()),reverse=True)
   for v in order:
    Qn=1<<v;pp=H[v];mass=w[v]
    for j in order:
     if pp>>j&1:Qn|=1<<j;pp&=H[j];mass+=w[j]
     if not pp:break
    s=Qn.bit_count()
    if s>=3 and mass>sol[u]+1e-7:
     assert all((Qn^(1<<j))&~H[j]==0 for j in bits(Qn))
     row={j:1 for j in bits(Qn)};row[u]=s-1;out[tuple(sorted(row.items()))]=s
 return [(dict(k),b)for k,b in out.items()]

def support_cuts(D,V,sol,caps,G,maxrows=5000,keep=32,maxsize=8,seed=0):
 J=sorted((i for i in range(len(V))if caps[i] and sol[i]>1e-7),key=lambda i:sol[i],reverse=True)
 if len(J)<2:return []
 if seed:Random(seed).shuffle(J)
 out=(C.c_int*(maxrows*(maxsize+1)))();loss=(C.c_double*len(J))(*(max(0,1-sol[i])for i in J))
 z=lib.supports22(ints(list(map(enc,D))),len(D),ints([enc(V[i])for i in J]),len(J),loss,maxrows,out,keep,maxsize)
 assert z>=0
 rows=[];seen=set()
 for p in range(z):
  s=out[p*(maxsize+1)];ids=tuple(sorted(J[out[p*(maxsize+1)+j+1]]for j in range(s)))
  if any(G[i]>>j&1 for i,j in combinations(ids,2)):continue
  assert sp(D+[V[i]for i in ids]) is None
  W=ambiguous_support(D,V,ids);T=tuple(sorted(W))
  if T not in seen:seen.add(T);rows.append(({i:1 for i in T},len(T)-1))
 return rows

def lift_root(F,V,k,S,m,xy,T=4,cap=10,maxiter=30):
 p=make_problem(F,V,k,S,m,xy,T,cap)
 if p is None:return True,-1,0,0,None
 rows,weights,caps,target,G=p;D=F+['a'*k];keys={(tuple(sorted(r.items())),b)for r,b in rows};triples=set()
 for it in range(maxiter):
  ok,val,sol=check_lp(rows,weights,caps,target)
  if not ok and val is None:ok,val,sol=check_lp(rows,weights,caps,target,'highs-ipm')
  if ok:return True,val,len(rows),it,None
  if val is None:return False,None,len(rows),it,(rows,weights,caps,target,G,sol)
  R=separate_cliques(G,sol,caps,3)
  if not R:
   T=triple_cuts(D,V,sol,caps,G);triples.update(tuple(sorted(r))for r,b in T)
   R=T+lifted_triples(G,sol,caps,triples,2)
  if not R:R=separate_ambiguous(D,V,G,sol,caps,16)
  new=[]
  for r,b in R:
   K=tuple(sorted(r.items())),b
   if K not in keys:keys.add(K);new.append((r,b))
  if not new:return False,val,len(rows),it,(rows,weights,caps,target,G,sol)
  rows+=new
 return False,val,len(rows),maxiter,(rows,weights,caps,target,G,sol)

def exact_fix(rows,weights,caps,target):
 n=len(weights);D=10**14;data=[];ii=[];jj=[];rhs=[];sc=[]
 for k,(r,b) in enumerate(rows):
  s=max(1,abs(b),max(map(abs,r.values()),default=0));sc.append(s);rhs.append(b/s)
  for i,v in r.items():
   if v and caps[i]:ii.append(k);jj.append(i);data.append(v/s)
 A=coo_matrix((data,(ii,jj)),shape=(len(rows),n)).tocsr()
 res=linprog(-np.asarray(weights,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*n,caps)),method='highs')
 if not res.success:res=linprog(-np.asarray(weights,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*n,caps)),method='highs-ipm')
 if not res.success:return None,None,None,None
 y=[max(0,round(-v*D/s))for v,s in zip(res.ineqlin.marginals,sc)]
 red=[D*c for c in weights];U=0
 for (a,b),l in zip(rows,y):
  if l:
   U+=b*l
   for i,v in a.items():red[i]-=v*l
 U+=sum(u*max(0,c)for u,c in zip(caps,red))
 if U<D*target:return True,Q(U,D),caps,[]
 Z=[i for i in range(n)if caps[i] and U+min(0,red[i])<D*target]
 I=[i for i in range(n)if caps[i] and U-max(0,red[i])<D*target]
 return False,Q(U,D),Z,I

def count_automaton(F,T,k,cap=20000):
 F=tuple(set(F)|{'a'*k});T=set(T);prefixes={''}|{w[:i]for w in F for i in range(1,len(w)+1)};ends=set(F)
 nexts={p:tuple(p+c if p+c in prefixes else None for c in 'ab')for p in prefixes}
 states0=sorted({(a,b)for A,B in T for a in range(A+1)for b in range(B+1)})
 idx0={p:i for i,p in enumerate(states0)};root=idx0.get((0,0));bits0=1<<root if root is not None else 0
 trans=[];accept=0
 for i,(a,b)in enumerate(states0):
  row=[]
  for q in [(a+1,b),(a,b+1)]:
   j=idx0.get(q);row.append(1<<j if j is not None else 0)
  trans.append(row)
  if (a,b)in T:accept|=1<<i
 st0=(bits0,('',))
 @lru_cache(None)
 def move(st,c):
  H,L=st;v=0
  for i in bits(H):v|=trans[i][c]
  w={nexts[p][c]for p in L};w.discard(None)
  if v&accept or w&ends:v|=bits0;w.add('')
  w=tuple(sorted(p for p in w if any(nexts[p])))
  return (v,w)if v or w else None
 states=[st0];idx={st0:0};edges=[]
 for st in states:
  seen={};row=[];g=0
  while st is not None and st not in seen:
   seen[st]=g;v=move(st,1)
   if v is not None:
    if v not in idx:
     idx[v]=len(states);states.append(v)
     if len(states)>cap:return None
    row.append((g,idx[v]))
   st=move(st,0);g+=1
  edges.append((g if st is None else seen[st],0 if st is None else g-seen[st],row))
 return edges

def finite_automaton(D,cap=5000):
 trie=[[False,None,None]]
 for w in set(D):
  p=0
  for c in w:
   i=1+(c=='b');v=trie[p][i]
   if v is None:v=len(trie);trie[p][i]=v;trie.append([False,None,None])
   p=v
  trie[p][0]=True
 canon={};nodes=[];idmap={None:-1}
 for p in range(len(trie)-1,-1,-1):
  t,a,b=trie[p];q=t,idmap[a],idmap[b]
  if q not in canon:canon[q]=len(nodes);nodes.append(q)
  idmap[p]=canon[q]
 root=idmap[0];rb=1<<root;transition=[]
 for t,a,b in nodes:
  row=[]
  for v in (a,b):
   if v<0:row.append(0);continue
   u,c,d=nodes[v];row.append((rb if u else 0)|((1<<v) if c>=0 or d>=0 else 0))
  transition.append(row)
 @lru_cache(None)
 def move(st,c):
  ns=0
  for i in bits(st):ns|=transition[i][c]
  return ns
 states=[rb];idx={rb:0};edges=[]
 for st in states:
  seen={};row=[];g=0
  while st and st not in seen:
   seen[st]=g;v=move(st,1)
   if v:
    if v not in idx:
     idx[v]=len(states);states.append(v)
     if len(states)>cap:return None
    row.append((g,idx[v]))
   st=move(st,0);g+=1
  edges.append((g if not st else seen[st],0 if not st else g-seen[st],row))
 return edges

def type_rows(F,V,k,caps):
 T=tuple(sorted({(w.count('a'),w.count('b'))for w,u in zip(V,caps)if u}));E=count_automaton(tuple(F),T,k)
 if E is None:return [],None
 xy=[(x,max(1-x,cert(E,x,iterations=40)[0]))for x in (Q(2,3),Q(7,10),Q(3,5))]
 return mass_rows(F,V,k,xy),len(E)

def fix_root(F,V,k,S,m,xy,T=4,cap=10,maxiter=15,log=False):
 ok,val,nr,it,p=lift_root(F,V,k,S,m,xy,T,cap,maxiter=8)
 if ok:return ok,val,nr,it,None
 rows,weights,caps,target,G,sol=p;D=F+['a'*k];keys={(tuple(sorted(r.items())),b)for r,b in rows};triples=set();fixed=set();profiles=set()
 for it in range(maxiter):
  ok,val,Z,I=exact_fix(rows,weights,caps,target)
  if log:print('fix',it,'bound',float(val)if val is not None else None,'target',target,'zeros',len(Z)if Z is not None else None,'ones',len(I)if I is not None else None,flush=True)
  if ok:return True,val,len(rows),it,None
  if ok is None:return False,None,len(rows),it,(rows,weights,caps,target,G,sol)
  for i in Z:caps[i]=0
  newfixed=set(I)-fixed;fixed.update(I)
  if any(not caps[i]for i in fixed)or any(G[i]>>j&1 for i,j in combinations(fixed,2))or sp(D+[V[i]for i in sorted(fixed)])is None:return True,-1,len(rows),it,None
  for i in newfixed:
   for j in bits(G[i]):caps[j]=0
   rows.append(({i:-1},-1))
  T0=tuple(sorted({(w.count('a'),w.count('b'))for w,u in zip(V,caps)if u}));R=[]
  if T0 not in profiles:
   profiles.add(T0);R,nst=type_rows(F,V,k,caps)
   if log:print('types',T0,'dfa',nst,flush=True)
  if not R and not Z and not newfixed:
   E=finite_automaton(D+[w for w,u in zip(V,caps)if u],cap=15000)
   if E is not None:R=mass_rows(F,V,k,[(x,max(1-x,cert(E,x,iterations=40)[0]))for x in XS])
  new=[]
  for r,b in R:
   K=tuple(sorted(r.items())),b
   if K not in keys:keys.add(K);new.append((r,b))
  rows+=new
  ok,val,sol=check_lp(rows,weights,caps,target)
  if not ok and val is None:ok,val,sol=check_lp(rows,weights,caps,target,'highs-ipm')
  if ok:return True,val,len(rows),it,None
  if val is None:return False,None,len(rows),it,(rows,weights,caps,target,G,sol)
  R=separate_cliques(G,sol,caps,3)
  if not R:
   T=triple_cuts(D,V,sol,caps,G);triples.update(tuple(sorted(r))for r,b in T);R=T+lifted_triples(G,sol,caps,triples,2)
  if not R:R=support_cuts(D,V,sol,caps,G,keep=48,maxsize=10,seed=it)
  nn=[]
  for r,b in R:
   K=tuple(sorted(r.items())),b
   if K not in keys:keys.add(K);nn.append((r,b))
  rows+=nn
  if not nn and not new and not Z and not newfixed:return False,val,len(rows),it,(rows,weights,caps,target,G,sol)
 return False,val,len(rows),maxiter,(rows,weights,caps,target,G,sol)

def mixed_rows(F,V,k,T,cap,axis,sol,caps,depth=2,phase=True):
 oth='b' if axis=='a' else 'a';W=[]
 for w in F:
  if oth in w:W.append((gapword(w,axis),(),1.0))
 for i,w in enumerate(V):
  if caps[i] and sol[i]>1e-8 and oth in w:W.append((gapword(w,axis),(i,),float(sol[i])))
 counts={}
 def insert(w,J,val):
  l,G,r=w
  if sum(G)>cap or B(w)>T:return
  keys=[G]
  if phase:keys.append((G,l%k,r%k))
  for key in keys:
   if key not in counts:counts[key]=[0,defaultdict(int),0.0]
   z=counts[key];z[0]+=1-len(J);z[2]+=val
   for i in J:z[1][i]+=1
 def join(u,J,val,remaining):
  insert(u,J,val)
  if not remaining:return
  for v,H,_ in W:
   if B(u)+B(v)>T:continue
   K=tuple(sorted(set(J)|set(H)));z=1-len(K)+sum(sol[i]for i in K)
   if z<=1e-8:continue
   for pp in append_norm(u,v,k,cap):join(pp,K,z,remaining-1)
 for w,J,z in W:
  if B(w)<=T and sum(w[1])<=cap:join(w,J,z,depth-1)
 out={}
 for key,(c,r,z)in counts.items():
  b=1 if phase and len(key)==3 and isinstance(key[0],tuple)else k
  if z>b+1e-7:
   K=tuple(sorted(r.items()));rhs=b-c;out[K]=min(rhs,out.get(K,rhs))
 return [(dict(r),b)for r,b in out.items()]

def mix_root(F,V,k,S,m,xy,T=4,cap=10,maxiter=20,log=False):
 p=make_problem(F,V,k,S,m,xy,T,cap)
 if p is None:return True,-1,0,0,None
 rows,weights,caps,target,G=p;D=F+['a'*k];keys={(tuple(sorted(r.items())),b)for r,b in rows};triples=set()
 for it in range(maxiter):
  ok,val,sol=check_lp(rows,weights,caps,target)
  if not ok and val is None:ok,val,sol=check_lp(rows,weights,caps,target,'highs-ipm')
  if ok:return True,val,len(rows),it,None
  if val is None:return False,None,len(rows),it,(rows,weights,caps,target,G,sol)
  R=separate_cliques(G,sol,caps,3)
  if not R:
   R=mixed_rows(F,V,k,S,10,'a',sol,caps,2)
   if m:R+=mixed_rows(F,V,m,10,10,'b',sol,caps,2)
  if not R:
   T=triple_cuts(D,V,sol,caps,G);triples.update(tuple(sorted(r))for r,b in T);R=T+lifted_triples(G,sol,caps,triples,2)
  if not R:R=support_cuts(D,V,sol,caps,G,keep=32,maxsize=8,seed=it)
  if not R:R=separate_ambiguous(D,V,G,sol,caps,16)
  new=[]
  for r,b in R:
   K=tuple(sorted(r.items())),b
   if K not in keys:keys.add(K);new.append((r,b))
  if not new:return False,val,len(rows),it,(rows,weights,caps,target,G,sol)
  rows+=new
 return False,val,len(rows),maxiter,(rows,weights,caps,target,G,sol)

def job(t):
 i,S,m,k=t;F=list(bs[i])+(['b'*m]if m else []);D=F+['a'*k];R=sp(D)
 if R is None:return t,'base-ambiguous',None
 V=[v for v in pool(S)if add(D,R,v)is not None];xy=getpressure(bs[i],k)
 ok,val=test_group(F,V,k,S,m,xy)
 if ok:return t,'mass',float(val)
 ok,val,n,nr=test(F,V,k,S,m,xy,T=4,cap=10)
 if ok:return t,'core',float(val)
 ok,val,n,nr=pairtest(F,V,k,S,m,xy,T=4,cap=10)
 if ok:return t,'pair',float(val)
 ok,val,nr,it,_=fix_root(F,V,k,S,m,xy,T=4,cap=10,maxiter=10)
 return t,'closed' if ok else 'open',None if val is None else float(val)

if __name__=='__main__':
 S,m,k=map(int,sys.argv[1:4]);lo=int(sys.argv[4]) if len(sys.argv)>4 else 0;hi=int(sys.argv[5]) if len(sys.argv)>5 else len(bs)
 D=[(i,S,m,k)for i in range(lo,hi)];start=time.time();tot=Counter();opened=[]
 with ProcessPoolExecutor(max_workers=4)as e:
  for n,(t,st,val)in enumerate(e.map(job,D,chunksize=1),1):
   tot[st]+=1
   if st=='open':opened.append((t,val));print('OPEN',t,val,flush=True)
   if n%100==0:print(n,tot,round(time.time()-start,1),flush=True)
 print('total',tot,'time',time.time()-start,'unresolved',opened,flush=True)
 json.dump(opened,open(f'refine_open_{S}_{m}_{k}_{lo}_{hi}.json','w'))
 if opened:sys.exit(1)
