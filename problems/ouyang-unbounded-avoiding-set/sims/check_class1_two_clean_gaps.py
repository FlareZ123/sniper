import json,itertools
from pathlib import Path
r=Path(__file__).parent;p=json.load(open(r/'class1_clean_gap_words.json'));n=p['N'];S=p['targets'];FULL=(1<<n)-1

def rot(x,k):
 k%=n
 return ((x<<k)|(x>>(n-k)))&FULL

def masks(word,at=0):
 a=d=za=zd=0
 for i,c in enumerate(map(int,word)):
  b=1<<((at+i)%n)
  if c&1:a|=b
  else:za|=b
  if c&2:d|=b
  else:zd|=b
 return a,d,za,zd

def propagate(a,d,za,zd):
 if a&za or d&zd:return None,'fixed conflict'
 ds=[rot(d,s)for s in S];aa=[rot(a,-s)for s in S]
 L2=R2=0
 for i,j in itertools.combinations(range(len(S)),2):L2|=ds[i]&ds[j];R2|=aa[i]&aa[j]
 if a&L2 or d&R2:return None,'fixed star'
 za|=L2;zd|=R2;E=[a&v for v in ds];F=[d&v for v in aa]
 lm=0;rm=0
 for e,f in zip(E,F):lm|=e;rm|=f
 for s,e,f in zip(S,E,F):zd|=rot(lm&~e,-s);za|=rot(rm&~f,s)
 if a&za or d&zd:return None,'forced conflict'
 return (za,zd),None

single=[]
for i,w in enumerate(p['clean_words']):
 z,why=propagate(*masks(w));absent=sum(x.bit_count()for x in z)if z else None
 single.append({'word_index':i,'length':len(w)-1,'forced_absent':absent,'contradiction':why,'positive_surplus_excluded':why is not None or absent>=n})
keep=[x['word_index']for x in single if not x['positive_surplus_excluded']];assert len(keep)==12
counts={};survivors=[];tested=0;lo={0:3,1:18,3:11,9:11,56:3,90:11}
for i in keep:
 w=p['clean_words'][i];L=len(w)-1;m1=masks(w)
 for j in keep:
  v=p['clean_words'][j];K=len(v)-1
  for start in range(L,n-K+1):
   tested+=1;m2=masks(v,start);combined=tuple(a|b for a,b in zip(m1,m2));z,why=propagate(*combined)
   if why:pass
   elif sum(x.bit_count()for x in z)>=n:why='occupancy bound'
   if why:counts[why]=counts.get(why,0)+1
   else:survivors.append({'first':i,'second':j,'start':start,'forced_absent':sum(x.bit_count()for x in z)})
assert tested==10224 and not survivors
assert counts=={'occupancy bound':2,'fixed star':10222}
o={'scope':'positive-surplus class1 has at most one clean gap; hence delta<=1','single_words':single,'remaining_words':keep,'placements_tested':tested,'excluded_counts':counts,'survivors':survivors}
(r/'class1_two_clean_gaps_final_report.json').write_text(json.dumps(o,indent=2)+'\n')
print('single surviving',len(keep),'two-gap placements',tested,'survivors',len(survivors),'excluded',counts)
print('first survivors',survivors[:10])
