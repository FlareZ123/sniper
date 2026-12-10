from ninth69 import *
from mixed69finite import certify
if __name__=='__main__':
 total=0;ny=0;cnt=0
 for m,k in gen9():
  j,K=scalar9(m,k)
  if not fail9(m,k,j,K):continue
  for G in structures(m*9):
   if len([z for z in G if z%3==0])!=1:continue
   j,K=exact9(9*m,k,G)
   if not fail9(m,k,j,K):continue
   cnt+=1
   T,Y,R=certify(G,k,None,False);total+=T;ny+=Y
   print(G,k,T,Y,'surv',R,flush=True)
   assert not R
 assert (cnt,total,ny)==(79,83826,1222)
 print('PASS',cnt,total,ny)
