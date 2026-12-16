from itertools import permutations
from collections import Counter
Q=8
MUL=[[0]*Q for _ in range(Q)]
for a in range(Q):
 for b in range(Q):
  c=0;x=a;y=b
  while y:
   if y&1:c^=x
   y>>=1;x<<=1
   if x&8:x^=11
  MUL[a][b]=c
POW=[[1]*Q for _ in range(Q)]
for x in range(Q):
 for i in range(1,Q):POW[x][i]=MUL[POW[x][i-1]][x]
valid=0;bad=0;moments=Counter();examples=[]
for tail in permutations(range(2,Q)):
 pi=(0,1)+tail
 m=[pi[b]^b for b in range(Q)]
 if sorted(Counter(m).values())!=[2]*4:continue
 E=[]
 for x in range(2,Q):
  row=Counter(b^MUL[x][m[b]] for b in range(Q))
  if sorted(row.values())!=[2]*4:break
  E.extend((x,y) for y in range(Q) if y not in row)
 else:
  valid+=1
  wit=[]
  for i in range(5):
   for j in range(5-i):
    z=0
    for x,y in E:z^=MUL[POW[x][i]][POW[y][j]]
    if z:wit.append((i,j,z))
  if not wit:
   bad+=1;examples.append((pi,E))
  else:moments[wit[0][:2]]+=1
print('valid',valid,'zero all degree <=4',bad,'first nonzero moment',moments)
print(examples[:1])
