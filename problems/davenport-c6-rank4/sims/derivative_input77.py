# Run the two existing marked generators first.
from pathlib import Path
from marked_general77 import AUT, STAB
from itertools import product
def transform(m,p):return tuple(m[p.index(j)] for j in range(12))
rem={'general_1_2':[(1,2)],'general_1_22':[(1,19)],'general_1_3':[(1,6)],'general_1_32':[(8,101)],'general_2_2':[(1,6)],'general_2_22':[(7,61)],'general_2_3':[(4,19)],'general_2_none':[(1,1)],'general_3_3':[(1,2)],'general_3_32':[(1,19)],'marked_222':[(55,89),(100,117)]}
P=[]
for name,intervals in rem.items():
 lines=Path(name+'.txt').read_text().splitlines()
 for a,b in intervals:
  for i in range(a,b+1):
   s,g=lines[i-1].split()
   m=tuple(map(int,s));g=int(g)-4
   maps=[p for p in AUT if p[g]==0];assert len(maps)==48
   P.append((name,i,min(transform(m,p) for p in maps)))
assert len(P)==len({m for _,_,m in P})==273
with open('residual_profiles77.txt','w') as f,open('residual_expanded77.txt','w') as h:
 for i,(name,k,m) in enumerate(P):
  f.write(f'{i} {name} {k} '+''.join(map(str,m))+'\n')
  for v in sorted(set(transform(m,q) for q in STAB)):h.write(f'{i} '+''.join(map(str,v))+'\n')
assert len(Path('residual_expanded77.txt').read_text().splitlines())==9392
# Rank two iff the two contractions are linearly independent.
forms={q for q in product(range(5),repeat=4) if any((q[0],2*q[1]%5,2*q[2]%5)[i]*(2*q[1]%5,2*q[2]%5,q[3])[j]%5!=(q[0],2*q[1]%5,2*q[2]%5)[j]*(2*q[1]%5,2*q[2]%5,q[3])[i]%5 for i in range(3) for j in range(3))}
def ev(q,x,y):return (q[0]*x**3+q[1]*x*x*y+q[2]*x*y*y+q[3]*y**3)%5
def change(q,A):
 a,b,c,d=A
 E=lambda x,y:ev(q,(a*x+b*y)%5,(c*x+d*y)%5)
 x,y=E(1,0),E(0,1);u=(E(1,1)-x-y)%5;v=(E(1,-1)-x+y)%5
 return (x,3*(u-v)%5,3*(u+v)%5,y)
M=[m for m in product(range(5),repeat=4) if (m[0]*m[3]-m[1]*m[2])%5]
assert len(forms)==600
got=[]
while forms:
 q=min(forms);O={tuple(s*v%5 for v in change(q,m)) for m in M for s in range(1,5)}
 assert O<=forms;forms-=O;got.append((q,len(O)))
assert got==[((0,0,1,0),120),((0,1,0,1),80),((0,1,0,2),240),((1,0,1,1),160)]
print(got)
