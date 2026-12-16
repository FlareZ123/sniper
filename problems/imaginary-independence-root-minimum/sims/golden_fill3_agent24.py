#!/usr/bin/env python3
"""Solver-free sharp three-fill-edge golden quartic minimum."""
from golden_cap_joint_agent24 import *

N=37
B0=(-1,-1,-1)

@lru_cache(None)
def allowed(r,s):
 sigs={sig for sig,z in induced(3)[s][0]}
 return tuple(i for i,c in enumerate(columns(r,3)) if signature(*graphs(3)[c[1]])[0] in sigs)

def filldata(r,s):
 cs=columns(r,3);inds=allowed(r,s);t=N-r;mask=sum(1<<i for i in inds)
 def cut(row):return tuple(row[i] for i in inds)
 C,d,G,imp=constraints3(r,3,N);groups={cut(g) for g in G};rules={(cut(G[u]),cut(G[v]),j) for u,v,j in imp};C=[cut(c) for c in C];base=C[:10];rhs=d[:10];new={}
 def add(row,h):
  if not any(row) and h>=0:return
  new[row]=min(new.get(row,h),h)
 for row,h in zip(C[10:],d[10:]):add(row,h)
 ps={};Vs=set()
 for i in inds:
  c=cs[i];tau=c[3]
  if not tau:continue
  pp={tuple(b&mask for b in p) for p in profiles(r,3,*c[:2]) if all(b&mask for b in p)}
  ps[i]=pp
  for j in range(1,min(tau,t)+1):Vs.update(minimal_union_family(pp,j))
  if not pp:add(tuple(int(i==k) for k in inds),0)
 for v in Vs:
  qs={i:min((sum(not b&~v for b in p) for p in pp),default=cs[i][3]) for i,pp in ps.items()}
  for j in range(1,min(3,t)+1):
   ub=sum(1<<i for i,q in qs.items() if q>=j);sb=v&~ub
   if not ub:continue
   u=tuple(int(ub>>i&1) for i in inds);a=tuple(int(sb>>i&1) for i in inds);add(tuple(j*x-(t-j)*y for x,y in zip(u,a)),0)
   if any(a):groups.update((u,a));rules.add((u,a,j))
 for z in range(len(graphs(3))):
  for k in range(1,r+3):
   groups.add(tuple(int(cs[i][1]==z and cs[i][6]>=k) for i in inds));groups.add(tuple(int(cs[i][1]==z and cs[i][2]>=k) for i in inds))
 R=set()
 for u,a,j in rules:
  if not any(u):continue
  if not any(a):add(u,0);continue
  R.add((u,a,j));groups.update((u,a))
 G=sorted(g for g in groups if any(g));idx={g:i for i,g in enumerate(G)}
 for row,h in sorted(new.items()):base.append(row);rhs.append(h)
 return base,rhs,G,{(idx[u],idx[a],j) for u,a,j in R}

def tree(r,s,journal):
 C,d,G,imp=filldata(r,s);stack=[[]];nodes=leaves=cuts=0
 for entry in journal:
  assert stack;path=stack.pop();nodes+=1
  if entry[0]=='branch':
   g,k=entry[1:];assert 0<=g<len(G) and isinstance(k,int)
   stack.append(path+[(neg(G[g]),-k-1)]);stack.append(path+[(G[g],k)])
  elif entry[0]=='imp':
   u,a,j=entry[1:];assert (u,a,j) in imp
   stack.append(path+[(neg(G[u]),-1),(neg(G[a]),-j)]);stack.append(path+[(G[u],0)])
  elif entry[0] in ('modcut','modbranch'):
   D,M,k=entry[1:];assert len(D)==5 and all(isinstance(z,int) for z in D) and isinstance(M,int) and M>1 and isinstance(k,int)
   row,h,L=modrow(C,d,D,M);assert L>1
   if entry[0]=='modbranch':stack.append(path+[(neg(row),-h-L*(k+1))]);stack.append(path+[(row,h+L*k)])
   else:
    assert k in (0,1);rw=(neg(row),-h) if k==0 else (row,h+L*(((N-r)*max(row)-h)//L));stack.append(path+[rw]);cuts+=1
  else:
   assert entry[0]=='ray';cb=C+[row for row,d0 in path];db=d+[d0 for row,d0 in path];w=ray(cb,db,*entry[1:])
   assert sum(db[i]*x for i,x in w)<0 and all(x>=0 for i,x in w)
   assert all(sum(cb[i][j]*x for i,x in w)>=0 for j in range(len(cb[0])));leaves+=1
 assert not stack and nodes==2*leaves-1+cuts
 return nodes,leaves,cuts

@lru_cache(None)
def types(r):return tuple((k,b,mul(power(P,b-k),power((1,2,0,0),k))) for k in range(4) for b in range(k,r))
@lru_cache(None)
def dag(r):
 ts=types(r);idx={(k,b):i for i,(k,b,v) in enumerate(ts)};states={B0};out=defaultdict(list);todo=[B0]
 while todo:
  B=todo.pop();p=sum(x>=0 for x in B);full=(r,)+B
  for k in range(1,p+1):
   b=full[k]
   if b>=r:continue
   C=tuple(max(B[j],b+1) if j<k else B[j] for j in range(3));out[B].append((C,idx[k,b]))
   if C not in states:states.add(C);todo.append(C)
  if p<3:
   for b in range(p,min(r,full[p])):
    C=B[:p]+(b+1,)+B[p+1:];out[B].append((C,idx[p,b]))
    if C not in states:states.add(C);todo.append(C)
 states=tuple(sorted(states,key=lambda b:(sum(x+1 for x in b),b)));return states,dict(out)
@lru_cache(None)
def finalcols(r,B):return tuple(i for i,(k,b,v) in enumerate(types(r)) if b<(r,*B)[k])
@lru_cache(None)
def subdag(r,B):
 st,ed=dag(r);states=tuple(s for s in st if all(x<=y for x,y in zip(s,B)));idx={s:i for i,s in enumerate(states)};edges=tuple(tuple((idx[t],k) for t,k in ed.get(s,()) if t in idx) for s in states);assert states[-1]==B
 return states,edges

def suffix(r,B,w):
 st,ed=subdag(r,B);z=[None]*len(st);z[-1]=0
 for i in range(len(st)-2,-1,-1):
  vals=[w[c]+z[k] for k,c in ed[i] if z[k] is not None];z[i]=min(vals) if vals else None
 return z

def separates(r,B,D):
 ts=types(r);v=[dot(D,p) for k,b,p in ts];M=max(v[i] for i in finalcols(r,B));w=[M-x for x in v];z=suffix(r,B,w)
 return z[0] is None or (N-r)*M-dot(D,mul(power(P,r),H))<z[0]

def slack_exclusion(r,B,D,L):
 ts=types(r);inds=finalcols(r,B);w=[L-dot(D,p) for k,b,p in ts];assert L>0 and all(w[i]>=0 for i in inds)
 S=(N-r)*L-dot(D,mul(power(P,r),H));st,ed=subdag(r,B);z=suffix(r,B,w);assert z[0] is not None
 budget=S-z[0]
 if budget<0:return 0
 # Unbounded nonnegative slack sums: relaxing the attachment count is safe.
 ws=sorted(set(w[i] for i in inds if 0<w[i]<=budget));g=math.gcd(*ws) if ws else 1;cap=budget//g;bits=1;mask=(1<<(cap+1))-1
 for a in ws:
  b=a//g
  while b<=cap:bits=(bits|(bits<<b))&mask;b*=2
 count=0
 def dfs(i,sl,l):
  nonlocal count
  if i==len(st)-1:
   count+=1;rem=S-sl;assert rem>=0 and (rem%g or not (bits>>(rem//g))&1);return
  if l>=N-r:return
  for k,c in ed[i]:
   assert w[c]>=0
   if z[k] is not None and sl+w[c]+z[k]<=S:dfs(k,sl+w[c],l+1)
 dfs(0,0,0);return count

def witness():
 r=13;d=9;q=3;edges=set(combinations(range(r),2));fill=set();anchors=list(range(r,r+q));n=r+q
 for i,v in enumerate(anchors):
  edges.update((u,v) for u in range(d) if u!=i);fill.add((i,v))
 edges.update(combinations(anchors,2))
 att=[((7,0,0),1),((7,0,1),1),((6,1,0),1),((6,2,0),10),((7,2,0),6),((7,2,5),2),((7,3,4),1)]
 for (S,k,ell),mult in att:
  ids=[i for i in range(q) if S>>i&1];U=set(anchors[i] for i in ids)|set(ids[:k])|set([i for i in range(d) if i not in ids][:ell])
  for _ in range(mult):edges.update((u,n) for u in U);n+=1
 assert n==38 and len(fill)==3 and not(fill&edges);order=list(range(r+q,n))+anchors+list(range(r));C=[1]+[0]*n
 for j,v in enumerate(order):
  ns=[u for u in order[j+1:] if tuple(sorted((u,v))) in edges];ps=[u for u in order[j+1:] if tuple(sorted((u,v))) in edges|fill]
  assert all(tuple(sorted(e)) in edges|fill for e in combinations(ps,2));miss=[(i,k) for i,k in combinations(range(len(ns)),2) if tuple(sorted((ns[i],ns[k]))) not in edges];assert len(miss)<=3
  for S in range(1<<len(ns)):
   if all(not(S>>i&1 and S>>k&1) for i,k in miss):C[1+S.bit_count()]+=1
 assert C[r]>0 and not any(C[r+1:]);print('WITNESS',n,C[:r+1])
 for j in range(len(C)-1,3,-1):z=C[j];C[j]=0;C[j-2]-=3*z;C[j-4]-=z
 assert not any(C)

def main():
 p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('golden_fill3_agent24.b64');data=json.loads(gzip.decompress(base64.b64decode(p.read_bytes())))
 sup=data['support'];tr=data['trees'];assert sorted([*sup,*tr])==sorted(f'{s}:{r}' for s in (4,6,7,8) for r in range(1,N+1))
 for key,D in sup.items():
  s,r=map(int,key.split(':'));cs=columns(r,3);assert dot(D,mul(power(P,r),H))>sum(max(dot(D,cs[i][5]) for i in allowed(r,s) if cs[i][3]<=j) for j in range(N-r))
 tot=[0]*3
 for key,J in tr.items():
  s,r=map(int,key.split(':'));z=tree(r,s,J);tot=[x+y for x,y in zip(tot,z)];print('NONMATCH TREE',s,r,*z)
 print('NONMATCH PASS',len(sup),len(tr),*tot)
 ms=data['matching_support'];mc=data['matching_cover'];md=data['matching_dual'];assert sorted(map(int,[*ms,*mc]))==list(range(1,N+1))
 for key,D in ms.items():
  r=int(key);assert dot(D,mul(power(P,r),H))>sum(max(dot(D,v) for k,b,v in types(r) if k<=j) for j in range(N-r))
 states=closed=slack=paths=0
 for key,Ds in mc.items():
  r=int(key)
  for B in dag(r)[0]:
   if B[2]<4:continue
   states+=1
   if any(separates(r,B,D) for D in Ds):closed+=1;continue
   k=f'{r}:'+','.join(map(str,B));D,L=md[k];paths+=slack_exclusion(r,B,D,L);slack+=1
 print('MATCH PASS',len(ms),len(mc),states,closed,slack,paths)
 witness();print('ALL PASS: minimum 38 for at most three chordal fill edges')
if __name__=='__main__':main()
