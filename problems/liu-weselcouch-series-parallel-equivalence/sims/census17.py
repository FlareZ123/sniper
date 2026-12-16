import itertools as I
from collections import defaultdict, Counter

def main(n):
 p=list(I.permutations(range(n))); pairs=list(I.combinations(range(n),2)); pc=list(I.combinations(range(n),4))
 signatures={}; shapes=[0,0]; labels=[set(),set()]; collisions=[]
 for m in range(1<<len(pairs)):
  r={(u,v) for k,(u,v) in enumerate(pairs) if (m>>k)&1}
  if any((a,c) not in r for a,b in r for bb,c in r if b==bb):continue
  # N is height two, path P4 comparability graph. Any P4 comparability orientation is alternating.
  sp=not any(sorted(sum((a,b) in r or (b,a) in r for b in q) for a in q)==[1,1,2,2] and sum((a,b) in r for a,b in I.combinations(q,2))==3 for q in pc)
  shapes[sp]+=1
  ext=[x for x in p if all(x.index(a)<x.index(b) for a,b in r)]
  for lab in p:
   rm=sum(1<<(lab[a]*n+lab[b]) for a,b in r)
   if rm in labels[sp]:continue
   labels[sp].add(rm)
   cnt=[0]*(1<<(n-1))
   for e in ext:cnt[sum((lab[e[j]]>lab[e[j+1]])<<j for j in range(n-1))]+=1
   sig=tuple(cnt)
   if sig not in signatures:signatures[sig]=(sp,r,lab)
   elif signatures[sig][0]!=sp:
    collisions.append((signatures[sig],(sp,r,lab),sig))
    if len(collisions)==1:print('FIRST',n,collisions[-1],flush=True)
 print(n,'natural',shapes,'labelled',[len(x) for x in labels],'signatures',len(signatures),'collisions',len(collisions),flush=True)
 return collisions
for n in range(1,6):main(n)
