import sys,itertools as it,collections as co
C=lambda n:n*(n-1)//2
# group=(color, source-mask), no rescues in C=1

def patterns(s):
 incoming=[[b for b in range(8) if b!=z and s[b]>>z&1] for z in range(8)]
 active=[z for z in range(8) if incoming[z]]
 if len(active)<7:return
 for z in active:
  a=incoming[z]
  if len(a)<2:continue
  for b in (a[:1] if len(a)==2 else a):
   groups=[(w,sum(1<<j for j in incoming[w])) for w in active if w!=z]+[(z,1<<b),(z,sum(1<<j for j in a if j!=b))]
   if len(groups) not in (8,9):continue
   yield tuple((g,) for g in groups)
   if len(groups)==9:
    for i,j in it.combinations(range(9),2):
     x,A=groups[i];y,B=groups[j]
     if x==y or A&B or A>>y&1 or B>>x&1:continue
     yield tuple((g,) for k,g in enumerate(groups) if k not in (i,j))+((groups[i],groups[j]),)

def mixed_u(p):
 rows=[]
 for G in p:
  r=[1]*8
  for z,mask in G:
   for b in range(8):
    if mask>>b&1:r[b]-=1;r[z]+=1
  rows.append(tuple(r))
 rows+=[(1,)*8]*(11-len(rows))
 return tuple(sorted(rows))
if __name__=='__main__':
 hist=co.Counter();tot=0;un=0
 for i,l in enumerate(open(sys.argv[1])):
  s=tuple(map(int,l.split()))
  U=set(mixed_u(p) for p in patterns(s));tot+=len(U);hist.update([sum(x==(1,)*8 for x in u) for u in U]);un+=bool(U)
  for u in sorted(U):
   print(i,*s,*it.chain.from_iterable(u))
 print(hist,tot,un,file=sys.stderr)
