from math import comb
from collections import Counter
from itertools import product

G=[1<<i for i in range(8)]+[255]
def dist(x):return min(x.bit_count(),9-x.bit_count())
# The nine generators have no proper nonempty zero-sum subfamily.
for m in range(1,511):
 x=0
 for i in range(9):
  if m>>i&1:x^=G[i]
 assert x!=0
assert all(sum(dist(x^v)==0 for v in G)==(dist(x)==1) for x in range(256))
for x in range(256):
 assert sum(dist(x^v)==1 for v in G)==(9 if x==0 else 2 if dist(x)==2 else 0)
 assert sum(dist(x^v)==2 for v in G)==(8 if dist(x)==1 else 3 if dist(x)==3 else 0)

def histograms(M):
 E=9*M-512
 for a in range(E+1):
  for b in range((E-a)//2+1):
   for c in range((E-a-2*b)//3+1):
    for d in range((E-a-2*b-3*c)//4+1):
     rem=E-a-2*b-3*c-4*d
     if rem%5:continue
     e=rem//5
     if M==62 and e:continue
     Q=a+4*b+9*c+16*d+25*e;s=a+c+e;T=3*a+5*c+7*e
     if Q<(90 if M==62 else 79) or Q%4!=M%4 or s<12 or T<M or a+b+d+e<20:continue
     yield (a,b,c,d,e,Q,s,T)

def filter_one(M,h):
 E=9*M-512;*_,Q,s,T=h;tau=M%2
 for w in (range(0,10,2) if M==62 else [0]):
  F1=4*(9-w) if M==62 else 9
  F2=4*(comb(w,2)+comb(9-w,2)) if M==62 else 36
  if F1+F2+16*tau>8*Q-3*M*M+440*M-16384:continue
  if 6*Q<4*E-2*M-3*M*M+176*M+1024+2*T-2*s+12*tau+3*F1:continue
  yield w

if __name__=='__main__':
 for M in (62,63):
  old=list(histograms(M))
  keep=[h for h in old if list(filter_one(M,h))]
  assert len(old)==(67 if M==62 else 974)
  assert len(keep)==(38 if M==62 else 956)
  low=[h for h in keep if h[-3]<= (94 if M==62 else 79)]
  assert low==([(22,6,0,3,0,94,22,66)] if M==62 else [(31,12,0,0,0,79,31,93)])
  if M==62:
   assert list(filter_one(M,low[0]))==[8]
   keep=[h for h in keep if h[-3]>=98]
   assert len(keep)==37
  print(M,'previous',len(old),'new',len(keep),'low-energy exceptional scalar profiles',low)
  print('energy distribution',sorted(Counter(h[-3] for h in keep).items()))
