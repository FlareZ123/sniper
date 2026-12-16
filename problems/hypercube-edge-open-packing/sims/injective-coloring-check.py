#!/usr/bin/env python3
"""Exact checks of the multi-block and paired-shift syndrome colouring."""
from collections import Counter
from itertools import product

def runs(n):
 out=[]; j=0
 while n:
  if n&1:
   i=j
   while n&1:n>>=1;j+=1
   out.append((1<<j,1<<i))
  else:n>>=1;j+=1
 return out

def setup(n):
 q=1<<((n+1).bit_length()-1)
 assert q<=n+1<2*q
 r=n+1-q;blocks=runs(r)
 assert sum(Q-h for Q,h in blocks)==r
 assigned={};s=0
 for j,(Q,h) in enumerate(blocks):
  for shift in range(1,h):
   assert s<q
   assigned[s]=(j,shift);s+=1
 palette=q-s+sum(Q for Q,h in blocks)
 assert palette==n+1+len(blocks)
 return q,blocks,assigned,palette

def color_vector(a,b,assigned):
 p=assigned.get(a)
 aux=tuple(('T',i,x^(p[1] if p and p[0]==i else 0)) for i,x in enumerate(b))
 primary=aux[p[0]] if p else ('P',a)
 return (primary,)+aux

def quotient_check(n):
 q,blocks,S,k=setup(n)
 cache={(a,b):color_vector(a,b,S) for a in range(q) for b in product(*(range(Q) for Q,h in blocks))}
 for (a,b),colors in cache.items():
  neighbors=[((a2,b),0) for a2 in range(q) if a2!=a]
  for i,(Q,h) in enumerate(blocks):
   for d in range(h,Q):
    z=b[:i]+(b[i]^d,)+b[i+1:]
    neighbors.append(((a,z),i+1))
  assert len(neighbors)==n
  counts=Counter(c for x,block in neighbors for c in set(cache[x]))
  assert all(counts[cache[x][block]]==1 for x,block in neighbors)
 return len(cache),k

def direct_check(n):
 q,blocks,S,k=setup(n)
 columns=[(0,d) for d in range(1,q)]
 for i,(Q,h) in enumerate(blocks,1):columns.extend((i,d) for d in range(h,Q))
 assert len(columns)==n
 V=1<<n;colors=[]
 for x in range(V):
  a=[0]*(1+len(blocks))
  for d,(j,c) in enumerate(columns):
   if x>>d&1:a[j]^=c
  colors.append(color_vector(a[0],tuple(a[1:]),S))
 E={};pal=[set() for _ in range(V)];counts=Counter()
 for x in range(V):
  if x.bit_count()%2:continue
  for d,(j,c) in enumerate(columns):
   y=x^(1<<d);col=colors[x][j];E[x,y]=col;pal[x].add(col);pal[y].add(col);counts[col]+=1
 assert len(counts)<=k and sum(counts.values())==n*(V//2)
 for (x,y),c in E.items():assert pal[x]&pal[y]=={c}
 for y in range(V):
  if y.bit_count()%2:assert len(pal[y])==n
 return len(E),len(counts),sorted(Counter(counts.values()).items())

def paired_check(q,Q,h):
 r=Q-h+1; a0=h-1;D=list(range(h,Q))+[a0]; assert len(D)==r
 special={a:a+1 for a in range(h-2)};assert len(special)<=q
 def cols(a,b,p):
  if a in special:
   v=('T',b^special[a]^(a0 if p else 0));return v,v
  return ('P',a),('T',b)
 for a,b,p in product(range(q),range(Q),range(2)):
  ne=[((x,b,p),0) for x in range(q) if x!=a]+[((a,b^d,p^1),1) for d in D]
  counts=Counter(c for x,block in ne for c in set(cols(*x)))
  assert all(counts[cols(*x)[block]]==1 for x,block in ne)
 n=q-1+r;assert q+Q-len(special)==n+2
 return n,2*q*Q

if __name__=='__main__':
 for n in range(2,65):
  q,B,S,k=setup(n);size=q
  for Q,h in B:size*=Q
  if size*n*n<=8_000_000:
   z,k2=quotient_check(n);assert z==size and k2==k
   print('quotient',n,'states',z,'colors',k)
 for n in range(2,14):
  e,k,c=direct_check(n);print('full cube',n,e,'edges',k,'colors, class sizes',c)
 for q in (4,8,16,32):
  for Q in (4,8,16,32):
   if Q>q:continue
   for h in (2,4,8,16):
    if h>=Q:continue
    print('paired odd remainder',paired_check(q,Q,h))
