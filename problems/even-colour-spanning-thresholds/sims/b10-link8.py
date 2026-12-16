from itertools import combinations, permutations
from collections import Counter
V=set(range(1,8));P=list(combinations(sorted(V),2));T=list(combinations(sorted(V),3));Pidx={p:i for i,p in enumerate(P)}
pm=[sum(1<<Pidx[p] for p in combinations(t,2)) for t in T];full=(1<<len(P))-1
by=[[i for i,t in enumerate(T) if p[0] in t and p[1] in t] for p in P]
links=[['12','34','45','56','67'],['12','34','35','36','37'],['12','34','35','36','67'],['12','23','45','56','67'],['12','23','45','46','47'],['12','34','56','57','67']]
reps=[];canon=set();cnt=0
for Ls in links:
 L=[tuple(map(int,s)) for s in Ls];lm=sum(1<<Pidx[p] for p in L);deg=Counter(x for p in L for x in p);rem=[0]+[4-deg[i] for i in range(1,8)];found=[]
 def dfs(un,avail,sel):
  if not un:
   if len(sel)==6 and all(not x for x in rem):found.append(tuple(sel))
   return
  slots=6-len(sel)
  if slots<=0 or un.bit_count()>3*slots:return
  p=min((i for i in range(len(P)) if un>>i&1),key=lambda i:sum((avail>>j&1) and all(rem[v]>0 for v in T[j]) for j in by[i]))
  for j in by[p]:
   if not avail>>j&1 or any(rem[v]<=0 for v in T[j]):continue
   avail^=1<<j
   for v in T[j]:rem[v]-=1
   dfs(un&~pm[j],avail,sel+[j])
   for v in T[j]:rem[v]+=1
 dfs(full&~lm,(1<<len(T))-1,[])
 print(Ls,len(found),flush=True);cnt+=len(found)
 for sel in found:
  A=[(0,*p) for p in L]+[T[j] for j in sel]
  can=min(tuple(sorted(sum(1<<([0,*p][i]) for i in t) for t in A)) for p in permutations(range(1,8)))
  if can not in canon:canon.add(can);reps.append(A)
print('total',cnt,'reps',len(reps))
with open('link8reps.txt','w') as f:
 for A in reps:
  line=' '.join(''.join(map(str,t)) for t in A);print(line);f.write(line+'\n')
