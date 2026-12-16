from pathlib import Path
from marked_general77 import STAB
rem={'general_1_2':[(1,2)],'general_1_22':[(1,19)],'general_1_3':[(1,6)],'general_1_32':[(8,101)],'general_2_2':[(1,6)],'general_2_22':[(7,61)],'general_2_3':[(4,19)],'general_2_none':[(1,1)],'general_3_3':[(1,2)],'general_3_32':[(1,19)]}
P=[]
for name,intervals in rem.items():
 lines=Path(name+'.txt').read_text().splitlines()
 for a,b in intervals:
  for i in range(a,b+1):
   s,g=lines[i-1].split();assert g=='4';P.append((name,i,tuple(map(int,s))))
assert len(P)==len({m for _,_,m in P})==220
with open('current_profiles.txt','w') as f,open('current_expanded.txt','w') as h:
 for i,(name,k,m) in enumerate(P):
  f.write(f'{i} {name} {k} '+''.join(map(str,m))+'\n')
  for v in sorted(set(tuple(m[q.index(j)] for j in range(12)) for q in STAB)):
   h.write(f'{i} '+''.join(map(str,v))+'\n')
print('expanded',len(Path('current_expanded.txt').read_text().splitlines()))
