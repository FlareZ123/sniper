# Necessary exact geometric conditions for tetrahedral sections of 4-polytopes.
# Retain a conservative catalogue; no numerical realizability tests.
import itertools as it,collections,sys
f=open(sys.argv[1]);out=open(sys.argv[2],'w');ct=collections.Counter();reason=collections.Counter()
while s:=f.readline():
 n,k=map(int,s.split());line=f.readline();U=list(map(int,line.split()));full=(1<<n)-1
 F={full,0}
 for u in U:F|={v&u for v in F}
 tris={v for v in F if v.bit_count()==3};E=[v for v in F if v.bit_count()==2];adj=[0]*n
 for e in E:
  i=(e&-e).bit_length()-1;j=(e^(1<<i)).bit_length()-1;adj[i]|=1<<j;adj[j]|=1<<i
 sec=[];bad=False
 for A in it.combinations(range(n),4):
  a=sum(1<<j for j in A)
  if any(a&u==a for u in U) or any(a^(1<<j) not in tris for j in A):continue
  # Each open halfspace has a nonempty connected vertex graph (linear
  # objective monotone path to maximum/minimum), and no vertex lies on
  # the section other than its four vertices.
  unseen=full^a;comps=[]
  while unseen:
   x=unseen&-unseen;C=0
   while x:
    C|=x;unseen&=~x;y=0
    for i in range(n):
     if x>>i&1:y|=adj[i]
    x=y&unseen
   comps.append(C)
  if len(comps)!=2:
   bad=True;reason[n,'component']+=1;break
  sec.append((a,comps))
 if not bad:
  for (a,A),(b,B) in it.combinations(sec,2):
   if a&b:continue
   aa=[x for x in A if not x&b];bb=[x for x in B if not x&a]
   if len(aa)!=1 or len(bb)!=1 or aa[0]&bb[0]:bad=True;reason[n,'incompatible sides']+=1;break
 ct[n,'all']+=1
 if bad:continue
 ct[n,'kept']+=1;out.write(s+line)
print(dict(ct),dict(reason))
