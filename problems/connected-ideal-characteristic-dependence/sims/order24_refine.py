import json,itertools as I,collections,math,time
from order24_geometry import *

def allocations(total,lo,hi):
 if len(lo)==1:
  if lo[0]<=total<=hi[0]:yield (total,)
  return
 for a in range(max(lo[0],total-sum(hi[1:])),min(hi[0],total-sum(lo[1:]))+1):
  for b in allocations(total-a,lo[1:],hi[1:]):yield (a,)+b

def improved_sizes(E,caps,H,a,tris,cols,ds,N,known_min=None):
 s=len(cols);n=len(a);h=[x.bit_count() for x in a];pairs=list(I.combinations(range(s),2));counts=collections.Counter(e for t in tris for e in I.combinations(t,2))
 mult=[[abs(c[i]) for c in cols] for i in range(len(E))]
 inc=[[i for i,e in enumerate(E) if v in e] for v in range(n)]
 lower=[];sup=[];mark=[]
 for v in range(n):
  nb=[u for e in E if v in e for u in e if u!=v];mark.append(nb)
  L=[];S=[]
  for j in range(s):
   vals=[max(0,mult[i][j]-counts[E[i]]) for i in inc[v]]
   m=[mult[i][j] for i in inc[v]];support=any(m);S.append(support)
   l=max(max(vals,default=0),(sum(vals)+1)//2)
   if len(nb)==2 and all(caps[E[i]]==3 for i in inc[v]) and support:
    # Parallel link paths, each internal vertex has degree two.
    assert m[0]==m[1]
    q=m[0];minimum={1:int(not(a[nb[0]]>>nb[1]&1)),2:3,3:5}[q]
    l=max(l,minimum-(h[v]-2))
   L.append(l)
  lower.append(tuple(L));sup.append(tuple(S))
 D=[0]*(len(pairs)+1)
 for i,e in enumerate(E):
  choices=list(allocations(caps[e]-counts[e],(0,)*s,mult[i]))
  vals=[[x[j]*x[k] for j,k in pairs] for x in choices]
  for j in range(len(pairs)):D[j]+=min(v[j] for v in vals)
  D[-1]+=min(map(sum,vals))
 if known_min is None:known_min=[0]*s
 possible=[]
 for ks in allocations(N,tuple(known_min),(N,)*s):
  if any(k<l for k,l in zip(ks,[max(lower[v][j] for v in range(n)) for j in range(s)])):continue
  req=[ks[i]*ks[j]+D[z] for z,(i,j) in enumerate(pairs)]
  req.append(sum(ks[i]*ks[j] for i,j in pairs)+D[-1])
  vals=[]
  for v in range(n):
   hi=tuple(k if y else 0 for k,y in zip(ks,sup[v]));dv={}
   for d in range(h[v],12):
    xx=list(allocations(d-h[v],lower[v],hi))
    if not xx:continue
    yy=[[x[i]*x[j] for i,j in pairs] for x in xx]
    dv[d]=tuple(max(y[z] for y in yy) for z in range(len(pairs)))+(max(map(sum,yy)),)
   vals.append(dv)
  for d,M in ds:
   if any(x not in vals[v] for v,x in enumerate(d)):continue
   if all(M+sum(vals[v][x][z] for v,x in enumerate(d))>=r for z,r in enumerate(req)):
    possible.append(ks);break
 return possible

if __name__=='__main__':
 J=json.load(open('/tmp/order24_bad.json'));Ss=json.load(open('/tmp/order24_p7_survivors.json'));out=[];t=time.time();counts=collections.Counter()
 cache={}
 for i,j,H,cols,U,k,cand in Ss:
  r=J[i];E=list(map(tuple,r['edges']));H=set(map(tuple,H));cols=tuple(map(tuple,cols));caps={e:3 if list(e) in r['E'] else 4 for e in E};nZ=max(max(e) for e in E)+1;N=24-nZ
  if i not in cache:cache[i]=degree_options(24,E,caps,r['S'],r['T'])
  a=adjlist(nZ,H);tris=tri_list(a);_,good=cross_bound(E,cols,H,a,tris,cache[i]);
  # The earlier small-component search is exact up to k. Its absent sheets need >k.
  mins=[k+1]*len(cols)
  for q,m in cand:mins[q]=m
  sizes=improved_sizes(E,caps,H,a,tris,cols,good,N,mins)
  counts[i,j,'in']+=1
  if sizes:
   counts[i,j,'out']+=1;out.append((i,j,sorted(H),cols,k,cand,mins,sizes))
 print(counts,'surviving',len(out),'time',time.time()-t)
 with open('/tmp/order24_p7_refine.json','w') as f:json.dump(out,f)
