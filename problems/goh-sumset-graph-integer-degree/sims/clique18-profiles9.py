from math import gcd,isqrt
from collections import Counter

def divisors(q):return [j for j in range(1,q+1) if q%j==0]
def cd(x,j):return (x+j-1)//j
rows=[]
for q in range(23,529):
 if q%4==0 or gcd(q,3*5*7*11*13*17*19)!=1:continue
 ds=divisors(q);mu=max(j for j in ds if 2*j<q)
 for c in range(2,(q+1)//4+1):
  for b in range(1,(q+3-4*c)//2+1):
   if max(2*c-1,min((2*cd(c,j)-1)*j for j in ds))+2*(b+c-1)>q:continue
   dis=max(3*b+c-2*mu, min([(2*cd(b,j)-1)*j+(cd(b,k)+cd(c,k)-1)*k for j in ds[:-1] for k in ds[:-1] if gcd(j,k)==1 and 2*j!=q and 2*k!=q]+([q//2+2*b-1] if q%2==0 else [])))
   ov=max(b+2*c,cd(3*b+4*c-2*mu,2))
   lo=max(2*b+c-1,min(dis,ov))
   hi=min(q-2*c+1,18*b*c//q)
   if lo<=hi:rows.append((q,b,c,lo,hi,ov,dis))
assert [(q,b,c,lo,hi) for q,b,c,lo,hi,_,_ in rows]==[(23,6,3,14,14),(23,7,3,16,16),(23,5,4,15,15),(29,8,4,19,19),(29,6,5,18,18),(31,7,5,20,20),(37,10,5,24,24),(37,8,6,23,23),(41,10,6,26,26),(46,10,7,27,27)]
print('rows',len(rows));print(*rows,sep='\n')
N=Counter()
for q,b,c,lo,hi,ov,dis in rows:
 if q%2==0:
  assert 209*b*c >= (12*q-11)*hi
  N['G19']+=1;continue
 slack=q-(2*b+4*c-3)
 C=set(range(c))
 if slack==0:
  BS=[{(x+i)%q for i in range(b)} for x in range(q)]
 else:
  assert slack==2 and c>=3
  BS=[{(x+i)%q for i in range(b+1) if i!=hole} for x in range(q) for hole in range(1,b+1)]
 for B in BS:
  N['placements']+=1
  if B&C:continue
  S={(x+y)%q for x in B for y in B|C};CC={(x+y)%q for x in C for y in C}
  assert len(S)>hi or S&CC,(q,b,c,B,C,S)
assert N==Counter({'placements':388,'G19':1})
print(N)
