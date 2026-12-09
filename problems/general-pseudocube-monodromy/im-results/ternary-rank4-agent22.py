import itertools as it
from collections import defaultdict, Counter, deque
D=4
pts=list(it.product(range(3),repeat=D)); pi={x:i for i,x in enumerate(pts)}
bits=list(it.product(range(2),repeat=D)); bi={x:i for i,x in enumerate(bits)}
boxes=[sum(1<<pi[x] for x in it.product(*[(b,2) for b in a])) for a in bits]
# linear coefficient maps under swaps 0<->1 and 1<->2, and adjacent coordinate swaps
maps=[]
for i in range(D):
 for a,b in [(0,1),(1,2)]:
  masks=[]
  for x in bits:
   y=list(x);y[i]=b if y[i]==a else a if y[i]==b else y[i]; k=pi[tuple(y)]
   masks.append(sum(1<<z for z,v in enumerate(boxes) if (v>>k)&1))
  maps.append(masks)
for i in range(D-1):
 masks=[]
 for x in bits:
  y=list(x);y[i],y[i+1]=y[i+1],y[i];masks.append(1<<bi[tuple(y)])
 maps.append(masks)
# precompute 8-bit lookup
trans=[]
for m in maps:
 trans.append(([sum(((x&t).bit_count()%2)<<j for j,t in enumerate(m)) for x in range(256)], [sum((((x<<8)&t).bit_count()%2)<<j for j,t in enumerate(m)) for x in range(256)]))
seen=set();orbits=[]
for x in range(1<<16):
 if x in seen:continue
 Q=[x];seen.add(x)
 for y in Q:
  for l,h in trans:
   z=l[y&255]^h[y>>8]
   if z not in seen:seen.add(z);Q.append(z)
 orbits.append((x,len(Q)))
print('orbits',len(orbits),sum(n for _,n in orbits),flush=True)

def graph(x):
 m=0
 for j,b in enumerate(boxes):
  if x>>j&1:m^=b
 B=[x for k,x in enumerate(pts) if m>>k&1]; n=len(B);idx={x:i for i,x in enumerate(B)};s=[]
 for i in range(D):
  p=defaultdict(list)
  for k,b in enumerate(B):p[b[:i]+b[i+1:]].append(k)
  assert all(len(v)==2 for v in p.values());a=[0]*n
  for l,r in p.values():a[l]=r;a[r]=l
  s.append(a)
 return B,s

def components(s,C):
 n=len(s[0]); comp=[];seen=set()
 for a in range(n):
  if a in seen:continue
  q=[a];c={a:0};bip=True;seen.add(a)
  for x in q:
   for i in C:
    y=s[i][x]
    if y not in c:c[y]=c[x]^1;seen.add(y);q.append(y)
    elif c[y]==c[x]:bip=False
  comp.append((q,c,bip))
 return comp

def rank(rows):
 a={}
 for x in rows:
  while x:
   j=x.bit_length()-1
   if j in a:x^=a[j]
   else:a[j]=x;break
 return len(a)

def constraints(s,i):
 n=len(s[0]);pairs=[(a,b) for a,b in enumerate(s[i]) if a<b]; idx={a:k for k,p in enumerate(pairs) for a in p}; k=len(pairs);rows=[];bip_count=0;ecount=0
 for j in range(D):
  if j==i:continue
  C=[z for z in range(D) if z!=j]; comps=components(s,C);bip_panels=[];nonbip_odd=[]
  for Q,c,bip in comps:
   P=sorted({idx[a] for a in Q});assert len(P)*2==len(Q)
   if bip:bip_panels.extend(P)
   if len(P)%2==0:rows.append(sum(1<<a for a in P))
   else:nonbip_odd.append(P)
   # Equivariant maps from this residual orbit to any other isomorphic orbit.
   a=Q[0]
   for b in range(n):
    if a==b:continue
    f={a:b};inv={b:a};ok=True
    for v in Q:
     if v not in f:raise RuntimeError('ordering')
     for t in C:
      x=s[t][v];y=s[t][f[v]]
      if x in f:
       if f[x]!=y:ok=False;break
      elif y in inv:ok=False;break
      else:f[x]=y;inv[y]=x
     if not ok:break
    if ok:
     assert len(f)==len(Q)
     for v,w in f.items():rows.append((1<<idx[v])^(1<<idx[w]));ecount+=1
  if bip_panels:
   bip_count+=1
   a=bip_panels[0]
   rows.extend((1<<a)^(1<<b) for b in bip_panels)
   for P in nonbip_odd:rows.append((1<<a)^sum(1<<b for b in P))
  elif nonbip_odd:
   a=sum(1<<b for b in nonbip_odd[0]);rows.extend(a^sum(1<<b for b in P) for P in nonbip_odd[1:])
 # all swaps must solve
 assert all(r.bit_count()%2==0 for r in rows)
 return k-rank(rows),bip_count,ecount

def group(G):
    n=len(G[0]);ident=tuple(range(n));seen={ident};q=[ident]
    for a in q:
        for g in G:
            b=tuple(g[x] for x in a)
            if b not in seen:seen.add(b);q.append(b)
            assert len(q)<=6144, "unexpectedly large exceptional group"
    return q

connected=0;checks=0;hist=Counter();fallback=[]
for code,size in orbits:
    B,s=graph(code)
    if not B:continue
    comps=components(s,list(range(D)))
    if len(comps)!=1:continue
    connected+=1
    for i in range(D):
        checks+=1
        dim,b,e=constraints(s,i);hist[dim]+=1
        if dim==1:continue
        assert code==278 and dim==4 and len(B)==40
        j=next(z for z in range(D) if z!=i)
        H=group([s[z] for z in range(D) if z!=j]);assert len(H)==6144
        good=[g for g in H if all(g[a] in (a,s[i][a]) for a in range(len(B)))]
        assert set(good)=={tuple(range(len(B))),tuple(s[i])}
        fallback.append((code,i,j,len(H),len(good)))
assert len(orbits)==30 and connected==29 and checks==116
assert hist==Counter({1:112,4:4}) and len(fallback)==4
print('connected reps',connected,'checks',checks,'dimension histogram',hist)
print('exceptional exact enumerations:',fallback)
print('PASS: all ternary rank-four thin pseudo-cubes have exact singleton parabolics.')
