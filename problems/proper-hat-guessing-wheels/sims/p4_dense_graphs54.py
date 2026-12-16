import itertools as I,collections as C,sys
n=int(sys.argv[1]) if len(sys.argv)>1 else 14
# Enumerate all shore-4-by-5 matrices, quotient by row/column permutations.
rows=list(range(1,31))
perms=list(I.permutations(range(5)));T=[[sum(((m>>i)&1)<<p[i] for i in range(5)) for m in range(32)] for p in perms]
G=set()
for ms in I.combinations_with_replacement(rows,4):
 if sum(m.bit_count() for m in ms)!=n:continue
 if any(m.bit_count()>4 for m in ms):continue
 ms=min(tuple(sorted(t[m] for m in ms)) for t in T)
 G.add(ms)
print('canonical graphs',n,len(G),flush=True)

def check(ms):
 E=[(i,j+4) for i in range(4) for j in range(5) if ms[i]>>j&1]
 N=[set() for h in range(9)]
 for h,k in E:N[h].add(k);N[k].add(h)
 D2=[set().union(*(N[k] for k in N[h]))-{h}-N[h] for h in range(9)]
 if any(len(s)>4 for s in D2) or any(len(D2[h]&D2[k])>1 for h,k in E):return False,None,0
 # Variables endpoint guesses; candidates only outside closed neighbourhood;
 # use exact distance-2 saturation and degree-four multiplicity.
 dom={};exact=[];neq=[]
 for h in range(9):
  if not N[h]:continue
  for c in range(9):
   if h==c:continue
   d=set(range(9))-{h,c}-N[h]
   if len(D2[h])==4:d&=D2[h]
   if c in N[h] and len(D2[h])==4:d-=N[c]
   # if degree=4, counts two, and distance two z adjacent to c,
   # edge hc demands two hits from h with c excluded.
   if c in N[h] and len(N[h])==4:d-=N[c]
   dom[h,c]=d
 for h,k in E:
  for z in D2[h]&D2[k]:dom[h,k]&={z};dom[k,h]&={z}
  D=set(range(9))-{h,k}
  for z in D:exact.append(([(t,c) for t in (h,k) for c in D if c!=z],z,2))
  for c in D:neq.append(((h,c),(k,c)))
 for h in range(9):
  if len(D2[h])==4 or len(N[h])==4:
   Z=D2[h] if len(D2[h])==4 else set(range(9))-{h}-N[h]
   for z in Z:exact.append(([(h,c) for c in range(9) if c not in (h,z)],z,2))
 nodes=0
 def dfs(d):
  nonlocal nodes
  nodes+=1
  while 1:
   change=False
   if any(not s for s in d.values()):return None
   for v,w in neq:
    if len(d[v])==1 and d[v]&d[w]:d[w]=d[w]-d[v];change=True
    if len(d[w])==1 and d[w]&d[v]:d[v]=d[v]-d[w];change=True
   for vs,z,k in exact:
    fixed=[v for v in vs if d[v]=={z}]
    optional=[v for v in vs if len(d[v])>1 and z in d[v]]
    if len(fixed)>k or len(fixed)+len(optional)<k:return None
    if len(fixed)==k:
     for v in optional:d[v]=d[v]-{z};change=True
    elif len(fixed)+len(optional)==k:
     for v in optional:d[v]={z};change=True
   if not change:break
  todo=[v for v in d if len(d[v])>1]
  if not todo:return d
  v=min(todo,key=lambda v:(len(d[v]),-len(N[v[0]]),v))
  for z in sorted(d[v]):
   dd=d.copy();dd[v]={z};r=dfs(dd)
   if r is not None:return r
  return None
 r=dfs(dom);return r is not None,E,nodes

if __name__=='__main__':
 hist=C.Counter();allnodes=0
 for ms in sorted(G):
  print("checking",ms,flush=True)
  ok,E,nodes=check(ms);hist['sat' if ok else 'unsat']+=1;allnodes+=nodes
  if ok:print('survivor',ms,' '.join(''.join(map(str,e)) for e in E),nodes,flush=True)
 print(hist,allnodes)
