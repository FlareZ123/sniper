# Direct top-degree obstruction for the pinned quaternary additive core.
from itertools import combinations
M=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
B=(52,20,21,26,39,42)
def mul(a,b):
 c=[0]*3
 for i in range(3):
  for j in range(3):
   z=M[(a>>(2*i))&3][(b>>(2*j))&3]
   if i+j>=3:z=M[z][2]
   c[(i+j)%3]^=z
 return c[0]|c[1]<<2|c[2]<<4
def twist(a):
 b=0
 for i in range(6):
  if a>>i&1:b^=B[i]
 return b
def fg(a,w):
 z=mul(a,w)
 x=(z&3)|((mul(4,z)&3)<<2)
 return mul(twist(a),x)
def minor(a,I,J):
 i,k=I;j,l=J;v=fg(a,1<<(2*j));w=fg(a,1<<(2*l))
 return M[(v>>(2*i))&3][(w>>(2*k))&3]^M[(v>>(2*k))&3][(w>>(2*i))&3]
found=[]
for I in combinations(range(3),2):
 for J in combinations(range(3),2):
  f=[minor(a,I,J) for a in range(64)]
  for i in range(6):
   for a in range(64):
    if a>>i&1:f[a]^=f[a^(1<<i)]
  assert all(f[a]==0 for a in range(64) if a.bit_count()>4)
  for a in range(64):
   if a.bit_count()==4 and f[a]:found.append((I,J,a,f[a]))
assert found
print('nonzero degree-four coefficients:',len(found),'of',9*15)
print('first witness (row pair,column pair,binary mask,field value):',found[0])
