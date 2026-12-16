#!/usr/bin/env python3
"""Solver-free joint-defect and residue-lattice proof replay (Agent24)."""
from golden_cap_degree_agent24 import *
@lru_cache(None)
def signature(n,es):
 adj=[set() for _ in range(n)]
 for u,v in es:adj[u].add(v);adj[v].add(u)
 alive={i for i in range(n) if adj[i]};isols=n-len(alive);sig=[]
 while alive:
  q={min(alive)};cur=set(q)
  while q:
   w=q.pop();new=adj[w]-cur;cur.update(new);q.update(new)
  alive-=cur;vs=sorted(cur);ind={v:i for i,v in enumerate(vs)};e=tuple((ind[u],ind[v]) for u,v in es if u in cur and v in cur);sig.append((len(vs),canon(len(vs),e)))
 return tuple(sorted(sig)),isols
@lru_cache(None)
def induced(m):
 out=[]
 for n,es in graphs(m):
  vals=[];maxiso={}
  for mask in range(1<<n):
   vs=[v for v in range(n) if mask>>v&1];ind={v:i for i,v in enumerate(vs)};e=tuple((ind[u],ind[v]) for u,v in es if mask>>u&1 and mask>>v&1);s,z=signature(len(vs),e);vals.append((s,z));maxiso[s]=max(maxiso.get(s,-1),z)
  out.append((vals,maxiso))
 return out
@lru_cache(None)
def demands(a,si,m,j):
 n,es=graphs(m)[si];tau=shape_info(m)[si][1];assert 1<=j<=tau
 vals,_=induced(m)[si];mask=(1<<n)-1;choices=[]
 for u in range(n):
  closed=(1<<u)|sum(1<<v for v in range(n) if (min(u,v),max(u,v)) in es);choices.append((mask^closed,a))
 if a:choices.append((mask,a-1))
 d={}
 for rem,z in choices:
  s=rem
  while True:
   used=(rem^s).bit_count()
   if used<=j-1 and j-1-used<=z:
    sig,iso=vals[s];iso+=z-(j-1-used);d[sig]=min(d.get(sig,10**9),iso)
   if not s:break
   s=(s-1)&rem
 # If a closed-neighborhood deletion has fewer than j-1 residual vertices,
 # then the empty graph is a valid weakened demand.
 if any(rem.bit_count()+z<j-1 for rem,z in choices):return {():0}
 return d
@lru_cache(None)
def shape_rules(r,m,t):
 cs=columns(r,m);N=len(cs);ind=induced(m);rules=set();allbits=(1<<N)-1
 emb={}
 for i,c in enumerate(cs):
  a,si=c[:2]
  for sig,z in ind[si][1].items():
   for w in range(a+z+1):emb[sig,w]=emb.get((sig,w),0)|(1<<i)
 for j in range(1,min(m,t)+1):
  R={}
  for i,c in enumerate(cs):
   if c[3]<j:continue
   d=demands(c[0],c[1],m,j);bits=0
   for sig,z in d.items():bits|=emb.get((sig,z),0)
   R[i]=bits
  # For each possible successor union V, collect all types whose j required
  # later types belong to V, then use the last of these unsafe types.
  for v in set(R.values()):
   u=sum(1<<i for i,b in R.items() if not b&~v)
   s=v&~u
   if u:rules.add((u,s,j))
 # Remove duplicate or dominated implications.
 # A rule U>0 => |S|>=j follows from any rule with U' superset U,
 # S' subset S, and j' >= j.
 kept=[]
 for u,s,j in sorted(rules,key=lambda z:(-z[2],-z[0].bit_count(),z[1].bit_count(),z[0],z[1])):
  if any(not u&~v and not w&~s and k>=j for v,w,k in kept):continue
  kept.append((u,s,j))
 return tuple(kept)

def constraints2(r,m,N):
 C,d,G,imp=constraints(r,m,N);t=N-r;n=len(C[0]);groups=set(G);rules={(G[u],G[s],j) for u,s,j in imp};rows=set(C)
 for ub,sb,j in shape_rules(r,m,t):
  u=tuple((ub>>i)&1 for i in range(n));s=tuple((sb>>i)&1 for i in range(n))
  row=tuple(j*a-(t-j)*b for a,b in zip(u,s))
  if row not in rows:C.append(row);d.append(0);rows.add(row)
  if any(s):groups.update((u,s));rules.add((u,s,j))
  else: # U must be zero; linear inequality already suffices.
   groups.add(u)
 G=sorted(groups);idx={g:i for i,g in enumerate(G)}
 return C,d,G,{(idx[u],idx[s],j) for u,s,j in rules}
@lru_cache(None)
def embeddings(r,m):
 cs=columns(r,m);ind=induced(m);emb={}
 for i,c in enumerate(cs):
  a,si=c[:2]
  for sig,z in ind[si][1].items():
   for w in range(a+z+1):emb[sig,w]=emb.get((sig,w),0)|(1<<i)
 return emb
@lru_cache(None)
def profiles(r,m,a,si):
 n,es=graphs(m)[si];tau=shape_info(m)[si][1];vals,_=induced(m)[si];emb=embeddings(r,m);full=(1<<n)-1
 closed=[(1<<u)|sum(1<<v for v in range(n) if (min(u,v),max(u,v)) in es) for u in range(n)];out=set()
 def dfs(used,z,bs):
  if len(bs)==tau:out.add(tuple(sorted(bs)));return
  if z<a:
   sig,iso=vals[full^used];b=emb.get((sig,iso+a-z-1),0)
   if b:dfs(used,z+1,bs+(b,))
  for u in range(n):
   if used>>u&1:continue
   sig,iso=vals[full&~used&~closed[u]];b=emb.get((sig,iso+a-z),0)
   if b:dfs(used|1<<u,z,bs+(b,))
 dfs(0,0,())
 # A profile with larger compatible sets under some matching is a weaker requirement.
 kept=[]
 for bs in sorted(out,key=lambda z:(-sum(b.bit_count() for b in z),z)):
  if any(any(all(not b&~c for b,c in zip(bs,cs)) for cs in permutations(xs)) for xs in kept):continue
  kept.append(bs)
 return tuple(kept)

def minimal_union_family(ps,j,cap=5000):
 # Inclusion-minimal V such that every possible joint profile requires >=j
 # positions with their complete compatibility sets contained in V.
 if not ps:return (0,)
 fam=[0]
 for p in sorted(ps,key=lambda p:(-sum(b.bit_count() for b in p),p)):
  new=set()
  for v in fam:
   missing=[b for b in p if b&~v];need=j-(len(p)-len(missing))
   if need<=0:new.add(v)
   else:
    for bs in combinations(missing,need):
     w=v
     for b in bs:w|=b
     new.add(w)
  keep=[]
  for v in sorted(new,key=lambda w:(w.bit_count(),w)):
   if not any(not u&~v for u in keep):keep.append(v)
   if len(keep)>cap: # Safe weakening: keep a deterministic subset of valid unions.
    keep=keep[:cap];break
  fam=keep
 return tuple(fam)

@lru_cache(None)
def joint_rules(r,m,t):
 cs=columns(r,m);n=len(cs);ps={};Vs=set()
 for i,c in enumerate(cs):
  if c[3]==0:continue
  p=profiles(r,m,*c[:2]);ps[i]=p
  for j in range(1,min(c[3],t)+1):Vs.update(minimal_union_family(p,j))
 rules=set()
 for v in Vs:
  qs={i:min((sum(not b&~v for b in p) for p in pats),default=c[3]) for i,pats in ps.items() for c in [cs[i]]}
  for j in range(1,min(m,t)+1):
   u=sum(1<<i for i,q in qs.items() if q>=j)
   if u:rules.add((u,v&~u,j))
 kept=[]
 for u,s,j in sorted(rules,key=lambda z:(-z[2],-z[0].bit_count(),z[1].bit_count(),z[0],z[1])):
  if any(not u&~v and not w&~s and k>=j for v,w,k in kept):continue
  kept.append((u,s,j))
 return tuple(kept)

def constraints3(r,m,N):
 C,d,G,imp=constraints2(r,m,N);t=N-r;n=len(C[0]);groups=set(G);rules={(G[u],G[s],j) for u,s,j in imp};rows=set(C)
 for ub,sb,j in joint_rules(r,m,t):
  u=tuple((ub>>i)&1 for i in range(n));s=tuple((sb>>i)&1 for i in range(n));row=tuple(j*a-(t-j)*b for a,b in zip(u,s))
  if row not in rows:C.append(row);d.append(0);rows.add(row)
  if any(s):groups.update((u,s));rules.add((u,s,j))
  else:groups.add(u)
 G=sorted(groups);idx={g:i for i,g in enumerate(G)}
 return C,d,G,{(idx[u],idx[s],j) for u,s,j in rules}

def modrow(A,b,D,M):
 assert M>1 and len(D)==5
 row=tuple(sum(D[k]*A[k][i] for k in range(5))%M for i in range(len(A[0])));rhs=sum(D[k]*b[k] for k in range(5))%M
 g=math.gcd(M,*row,rhs)
 return tuple(x//g for x in row),rhs//g,M//g

def ray(C,d,S,Z):
 """Reconstruct the unique ray on the specified support and tight columns."""
 k=len(S);n=len(C[0]);assert k>=1 and len(Z)==k-1 and len(set(S))==k and len(set(Z))==k-1
 assert all(isinstance(i,int) and 0<=i<len(d) for i in S)
 assert all(isinstance(j,int) and 0<=j<n for j in Z)
 M=[[Q(C[i][j]) for i in S] for j in Z];piv=[]
 for col in range(k):
  p=next((i for i in range(len(piv),len(M)) if M[i][col]),None)
  if p is None:continue
  q=len(piv);M[p],M[q]=M[q],M[p];a=M[q][col];M[q]=[z/a for z in M[q]]
  for i in range(len(M)):
   if i!=q and M[i][col]:
    a=M[i][col];M[i]=[x-a*y for x,y in zip(M[i],M[q])]
  piv.append(col)
 assert len(piv)==k-1
 j=next(i for i in range(k) if i not in piv);v=[Q(0)]*k;v[j]=Q(1)
 for i,p in enumerate(piv):v[p]=-M[i][j]
 if all(a<=0 for a in v):v=[-a for a in v]
 assert all(a>=0 for a in v)
 L=math.lcm(*(a.denominator for a in v));return [(i,int(a*L)) for i,a in zip(S,v) if a]

def replay(r,m,N,journal,mode):
 fn={'base':constraints,'shape':constraints2,'lattice':constraints3}[mode];C,d,G,imp=fn(r,m,N);stack=[[]];nodes=leaves=cuts=mods=0
 for entry in journal:
  assert stack;path=stack.pop();nodes+=1
  if entry[0]=='branch':
   g,k=entry[1:];assert 0<=g<len(G) and isinstance(k,int)
   stack.append(path+[(neg(G[g]),-k-1)]);stack.append(path+[(G[g],k)])
  elif entry[0]=='imp':
   u,s,j=entry[1:];assert (u,s,j) in imp
   stack.append(path+[(neg(G[u]),-1),(neg(G[s]),-j)]);stack.append(path+[(G[u],0)])
  elif entry[0] in ('modcut','modbranch'):
   D,M,k=entry[1:];assert mode=='lattice' and all(isinstance(z,int) for z in D) and isinstance(M,int) and M>1 and isinstance(k,int)
   row,h,L=modrow(C,d,D,M);assert L>1
   if entry[0]=='modbranch':stack.append(path+[(neg(row),-h-L*(k+1))]);stack.append(path+[(row,h+L*k)]);mods+=1
   else:
    assert k in (0,1);rw=(neg(row),-h) if k==0 else (row,h+L*(((N-r)*max(row)-h)//L));stack.append(path+[rw]);cuts+=1
  else:
   cb=C+[row for row,d0 in path];db=d+[d0 for row,d0 in path]
   if entry[0]=='ray':w=ray(cb,db,*entry[1:])
   else:assert entry[0]=='leaf';w=entry[1]
   assert all(isinstance(i,int) and 0<=i<len(db) and isinstance(x,int) and x>=0 for i,x in w)
   assert sum(db[i]*x for i,x in w)<0
   assert all(sum(cb[i][j]*x for i,x in w)>=0 for j in range(len(cb[0])));leaves+=1
 assert not stack and nodes==2*leaves-1+cuts
 return nodes,leaves,cuts,mods

def main():
 assert mul(P,Pinv)==ONE and mul(X,H)==(-1,0,0,0)
 if len(sys.argv)>1:paths=[Path(p) for p in sys.argv[1:]]
 else:paths=sorted(Path(__file__).parent.glob('golden_cap_joint_agent24.cert*.b64'))
 assert paths
 data=json.loads(gzip.decompress(base64.b64decode(b''.join(p.read_bytes().strip() for p in paths))));m,N=data['m'],data['N'];tot=[0]*4
 assert sorted(int(r) for mode in ('base','shape','lattice') for r in data[mode])==list(range(1,N+1))
 for mode in ('base','shape','lattice'):
  for r,j in sorted(data[mode].items(),key=lambda z:int(z[0])):
   z=replay(int(r),m,N,j,mode);tot=[a+b for a,b in zip(tot,z)];print('PASS',m,N,r,mode,*z)
 print('ALL PASS',m,N,*tot)
if __name__=='__main__':main()
