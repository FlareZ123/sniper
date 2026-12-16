import sys
def connected(C,p):
    cir=[v for v in C if not any(w!=v and (w&v)==w for w in C)]
    v=1
    while True:
        w=v
        for c in cir:
            if c&v:w|=c
        if w==v:return v==(1<<p)-1
        v=w
from math import comb
from collections import Counter
it=iter(map(int,open(sys.argv[1]).read().split()));r,n=next(it),next(it)
with open(sys.argv[2],'w') as f:
 print(r,48,file=f)
 for i in range(n):
  c,p,na,nt,nw=[next(it) for _ in range(5)];sig=[next(it) for _ in range(p)];aut=[tuple(next(it) for _ in range(p)) for _ in range(na)];terms=[tuple(next(it) for _ in range(3)) for _ in range(nt)];code=[next(it) for _ in range(nw)]
  if not connected(code,p):continue
  # orbit count if group <=64, otherwise labeled
  label=na>64
  order=[];H=list(aut)
  while len(order)<p:
   rem=set(range(p))-set(order);j=max(rem,key=lambda j:(len({a[j] for a in H}),-j));orb=sorted({a[j] for a in H});assert set(orb)<=rem
   order+=orb;H=[a for a in H if all(a[j]==j for j in orb)]
  inv={j:k for k,j in enumerate(order)}
  G=[tuple(inv[a[j]] for j in order) for a in aut];M=lambda m:sum(1<<inv[j] for j in range(p) if m>>j&1)
  tt=[(M(m),k,v) for m,k,v in terms];cc=[M(m) for m in code if m.bit_count()<=2]
  print(c,p,0 if label else na,nt,len(cc),file=f)
  if not label:
   for a in G:print(*a,file=f)
  for t in tt:print(*t,file=f)
  print(*cc,file=f)
  count=[0]*47
  for a in ([(tuple(range(p)))] if label else G):
   seen=set();sizes=[]
   for j in range(p):
    if j in seen:continue
    q=j;k=0
    while q not in seen:seen.add(q);k+=1;q=a[q]
    sizes.append(k)
   co=[1]+[0]*46
   for k in sizes:
    z=[0]*47
    for s in range(47):
     for v in range(1,22):
      if s+k*v>46:break
      z[s+k*v]+=co[s]
    co=z
   count=[u+v for u,v in zip(count,co)]
  div=1 if label else na;assert all(x%div==0 for x in count)
  print(*[x//div for x in count],file=f)
