#!/usr/bin/env python3
from fractions import Fraction as Q
rho, lam = Q(16651,73260), Q(19147,73260)

def cutbound(d,q,k,r):
    # Partition of a spanning tree after removing N selected low cuts.
    large = max(0,2-k//(d-r))
    return max(0,min(q-1,((d-1)*q+k-2*(d-1)-(d-1)**2*large)//(2*(d-1)-r)))

def bound(d,q,k):
    e=(d*q-k)//2
    l=Q(2,d+1); h=Q(q-1,q)
    W=(h+l)*(q-1)-h*l*e
    W0=(1+l)*(q-1)-l*e
    n3=cutbound(d,q,k,3); n2=min(n3,cutbound(d,q,k,2))
    raw=(W+Q(q-1,2)+Q(n3,6)+Q(n2,3))/3
    series=(W0+Q(q-1,2)+Q(n3,6)+min(Q(n2,3),Q(q+k-d-1,3*(d-1))))/3
    return min(raw,series)-Q(q,d)+1

bad=[]; best=None; n=0
for q in range(9,41):
 for k in (1,2,3):
  for d in range(5,q):
   if (d*q-k)%2: continue
   n+=1
   gap=rho*q+lam*(k-2)-bound(d,q,k)
   if gap<=0: bad.append((d,q,k,gap,cutbound(d,q,k,2),cutbound(d,q,k,3)))
   else: best=gap if best is None else min(best,gap)
print('checked',n,'min positive gap',best,'bad',len(bad))
print(*bad,sep='\n')
assert n==776 and best==Q(273,4070)
assert bad==[(7,9,1,Q(-1592,384615),0,0)]
W=(Q(1,3)+Q(1,4))*8-Q(1,3)*Q(1,4)*31
E=(W+4)/3+1-Q(9,7)
assert W==Q(25,12) and E==Q(439,252)
assert rho*9-lam-E==Q(21619,512820)
assert (rho-Q(37,180))*41+lam-Q(17,180)-Q(1,3)-2*lam==Q(7393,36630)
assert (rho-Q(37,180))*9+4*(lam-Q(17,180))-Q(1,3)-2*lam==Q(263,36630)
assert (rho-Q(37,180))*9+Q(7,15)-2*lam==Q(5111,36630)
print('PASS: 776 parameter triples, sole dense residual strict gap',rho*9-lam-E)
