"""Exact singular-chord assignment and disk bounds for saturated order-24 matrices."""
from order24_p5_h import *
import numpy as np

def tri_sign(t,e):return -1 if e==(t[0],t[2]) else 1

def target_profiles(E,caps,H,a,tris,cols,fixed):
 """All component assignments of triangles on singular vertices and ordinary H chords.
 Return target row counts of mixed triangles, chord owners, and pure triangle counts.
 Includes all fixed triangle/square disks, then deletes them (zero ordinary vertices).
 """
 n=len(a);allcols=fixed+cols;s=len(allcols);f=len(fixed);ed=sorted(H);idx={e:k for k,e in enumerate(ed)};ix={e:k for k,e in enumerate(E)}
 B=[tuple(c[ix[e]] if e in ix else 0 for e in ed) for c in allcols]
 supports=[{v for i,e in enumerate(ed) if b[i] for v in e} for b in B]
 te=[tuple(idx[e] for e in I.combinations(t,2)) for t in tris]
 by_e=[[i for i,t in enumerate(te) if j in t] for j in range(len(ed))]
 by_t={t:i for i,t in enumerate(tris)}
 forced={}
 for j,b in enumerate(B[:f]):
  vv=sorted(supports[j]);ee=[e for e,x in zip(ed,b) if x]
  if len(vv)==3: tt=[tuple(vv)]
  else:
   assert len(vv)==4
   diag=[e for e in I.combinations(vv,2) if e in H and e not in ee]
   if len(diag)!=1:return
   u,v=diag[0];tt=[tuple(sorted((u,v,w))) for w in vv if w not in (u,v)]
  for t in tt:
   k=by_t.get(t)
   if k is None or k in forced:return
   forced[k]=j
 # Glue H triangles along ordinary chords, derive consistent local orientations.
 G=nx.Graph();G.add_nodes_from(range(len(tris)))
 for e,k in idx.items():
  if e not in ix and len(by_e[k])==2:
   u,v=by_e[k];G.add_edge(u,v,factor=-tri_sign(tris[u],e)*tri_sign(tris[v],e))
 comps=[]
 for cc in nx.connected_components(G):
  u=min(cc);ss={u:1};stack=[u]
  while stack:
   v=stack.pop()
   for w,x in G[v].items():
    z=ss[v]*x['factor']
    if w in ss:
     if ss[w]!=z:return
    else:ss[w]=z;stack.append(w)
  c=C.Counter(k for t in cc for k in te[t] if ed[k] in ix)
  verts={v for t in cc for v in tris[t]};must={forced[t] for t in cc if t in forced}
  if len(must)>1:return
  ch={k for t in cc for k in te[t] if ed[k] not in ix}
  choices=[]
  for j,b in enumerate(B):
   if must and j not in must:continue
   if j<f and any(forced.get(t)!=j for t in cc):continue
   if not verts<=supports[j] or any(v>abs(b[k]) for k,v in c.items()):continue
   signs={ss[t]*tri_sign(tris[t],ed[k])*(1 if b[k]>0 else -1) for t in cc for k in te[t] if ed[k] in ix}
   if len(signs)<=1:choices.append(j)
  if not choices:return
  comps.append((tuple(cc),c,ch,choices))
 comps.sort(key=lambda t:len(t[-1]))
 free=[k for k,e in enumerate(ed) if e not in ix and not by_e[k]]
 free_choices=[[j for j in range(f,s) if set(ed[k])<=supports[j]] for k in free]
 if any(not x for x in free_choices):return
 rem=[[abs(x) for x in b] for b in B];owner=[-1]*len(ed);T=[0]*s;tri_owner=[-1]*len(tris)
 def rec(q):
  if q==len(comps):
   for choice in I.product(*free_choices):
    for k,j in zip(free,choice):owner[k]=j
    targets=[list(r) for r in rem]
    for k,e in enumerate(ed):
     if e not in ix:
      j=owner[k];assert j>=0
      targets[j][k]=2-len(by_e[k])
    if any(any(t) for t in targets[:f]):continue
    yield tuple(tuple(t) for t in targets[f:]),tuple(owner),tuple(T[f:]),tuple(tri_owner),ed
   return
  cc,c,ch,choices=comps[q]
  for j in choices:
   if any(rem[j][k]<v for k,v in c.items()):continue
   for k,v in c.items():rem[j][k]-=v
   for k in ch:owner[k]=j
   for t in cc:tri_owner[t]=j
   T[j]+=len(cc)
   yield from rec(q+1)
   T[j]-=len(cc)
   for k,v in c.items():rem[j][k]+=v
   for k in ch:owner[k]=-1
 yield from rec(0)


def profile_bounds(E,caps,H,a,tris,cols,fixed,profile,ds,N,known_min=None):
 """Necessary ordinary size vectors for an exact H-triangle/chord allocation.
 Returns size vectors plus compatible degree-vector count. All pruning integer.
 """
 targets,owner,T,tri_owner,ed=profile;n=len(a);s=len(cols);f=len(fixed);h=[x.bit_count() for x in a];pairs=list(I.combinations(range(s),2));ix={e:k for k,e in enumerate(E)};ex={e:k for k,e in enumerate(ed)}
 supp=[{v for k,e in enumerate(E) if c[k] for v in e} for c in cols];b=[sum(map(abs,c)) for c in cols]
 ch=[[e for k,e in enumerate(ed) if owner[k]==j+f] for j in range(s)];c=list(map(len,ch));W=list(map(sum,targets));L=[[0]*s for _ in range(n)]
 for v in range(n):
  marked=[e for e in E if v in e];nb=[next(u for u in e if u!=v) for e in marked]
  for j in range(s):
   vals=[targets[j][k] for k,e in enumerate(ed) if v in e];L[v][j]=max(max(vals,default=0),(sum(vals)+1)//2)
   if len(marked)==2 and all(caps[e]==3 for e in marked):
    q=abs(cols[j][ix[marked[0]]]);assert q==abs(cols[j][ix[marked[1]]])
    if not q:continue
    x,y=nb;cx=sum(v in e for e in ch[j]);direct=bool(a[x]>>y&1)
    if direct:
     t=tris.index(tuple(sorted((v,x,y))));m=tri_owner[t]==j+f;need=3*(q-int(m))
    else:need=2*q-1
    L[v][j]=max(L[v][j],need-cx)
 # Exact #cross pairs with two common neighbors.
 dup=[sum(targets[i][ex[e]]*targets[j][ex[e]] for e in E) for i,j in pairs]
 minsize=[max(L[v][j] for v in range(n)) for j in range(s)]
 if known_min:minsize=[max(x,y) for x,y in zip(minsize,known_min)]
 D=np.array([d for d,M in ds],dtype=np.int16);Ms=np.array([M for d,M in ds],dtype=np.int16)
 possible=[]
 for ks in allocations(N,tuple(minsize),(N,)*s):
  al=[];au=[];bad=False
  for j,k in enumerate(ks):
   # A_j mixed edges, e_j ordinary edges. E = 3k+2b-3.
   # e_j=3k+b-3-c-A; planar ordinary subgraph, 5<=d<=11.
   maxe=min(k*(k-1)//2,3*k-6) if k>=3 else k*(k-1)//2
   low=max(W[j],3*k+b[j]-3-c[j]-maxe,2*b[j]-6-2*c[j]-5*k,sum(L[v][j] for v in range(n)))
   hi=min(3*k+b[j]-3-c[j],k+2*b[j]-6-2*c[j],2*k+b[j]-2-T[j],k*len(supp[j]))
   if low>hi:bad=True;break
   al.append(low);au.append(hi)
  if bad:continue
  req=[ks[i]*ks[j]+dup[z] for z,(i,j) in enumerate(pairs)];req.append(sum(req))
  dim=len(req);lo=np.zeros((len(ds),s),dtype=np.int16);hi=lo.copy();pb=np.zeros((len(ds),dim),dtype=np.int16);pl=pb.copy();ok=np.ones(len(ds),dtype=bool)
  for v in range(n):
   hi_v=tuple(k if v in supp[j] else 0 for j,k in enumerate(ks))
   amin=np.zeros((12,s),dtype=np.int16);amax=amin.copy();pmin=np.zeros((12,dim),dtype=np.int16);pmax=pmin.copy();valid=np.zeros(12,dtype=bool)
   for d in set(D[:,v].tolist()):
    aa=list(allocations(d-h[v],L[v],hi_v))
    if not aa:continue
    pp=[[x[i]*x[j] for i,j in pairs] for x in aa];pp=[y+[sum(y)] for y in pp]
    valid[d]=True;amin[d]=np.min(aa,axis=0);amax[d]=np.max(aa,axis=0);pmin[d]=np.min(pp,axis=0);pmax[d]=np.max(pp,axis=0)
   dv=D[:,v];ok&=valid[dv];lo+=amin[dv];hi+=amax[dv];pb+=pmax[dv];pl+=pmin[dv]
   if not np.any(ok):break
  if not np.any(ok):continue
  ok&=np.all(lo<=au,axis=1)&np.all(hi>=al,axis=1)&np.all(pb+Ms[:,None]>=req,axis=1)&np.all(pl<=req,axis=1)
  if np.any(ok):possible.append((ks,int(np.sum(ok))))
 return possible

