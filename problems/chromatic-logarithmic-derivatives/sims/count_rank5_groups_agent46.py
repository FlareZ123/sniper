import json,collections,sys
C=json.load(open('cores.json'));D=55

def mult(a,b):
 c=[0]*(D+1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b[:D+1-i]):
    if w:c[i+j]+=v*w
 return c

def count(c):
 p=len(c['S']);groups=[tuple(j for j in range(p) if m>>j&1) for m in c['code'] if m.bit_count()==2];used=set(sum(groups,()));q=len(groups);groups += [(i,) for i in range(p) if i not in used];ix={i:j for j,g in enumerate(groups) for i in g};A=sorted({tuple(ix[a[g[0]]] for g in groups) for a in c['aut']});out=[]
 for mode in (0,1):
  tot=0
  for a in A:
   seen=set();pol=[1]+[0]*D
   for i in range(len(groups)):
    if i in seen:continue
    j=i;k=0
    while j not in seen:seen.add(j);k+=1;j=a[j]
    lo=3 if i<q or 1<<groups[i][0] in c['code'] else 1;hi=24 if i<q else 12
    b=[0]*(D+1)
    for s in range(lo,min(hi,D//k)+1):b[k*s]=s//2-max(1,s-12)+1 if mode and i<q else 1
    pol=mult(pol,b)
   tot+=sum(pol)
  assert tot%len(A)==0;out.append(tot//len(A))
 return q,len(A),out
for i in map(int,sys.argv[1:]):print(i,count(C[i]))
