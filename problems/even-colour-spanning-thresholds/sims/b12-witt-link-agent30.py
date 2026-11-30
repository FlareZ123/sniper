"""Exact point-link obstruction for K <=147, and fixed relative link LP bound.
Run Python 3 + NumPy; all certificate operations are integer arithmetic.
"""
from itertools import combinations
from collections import Counter
import numpy as np
SQS=['1245','2356','3467','4578','5689','6790','1780','1289','2390','1340','1237','2348','3459','4560','1567','2678','3789','4890','1590','1260','1358','2469','3570','1468','2579','3680','1479','2580','1369','2470']
A=[sum(1<<int(c) for c in s) for s in SQS]
L=[b|1024 for b in A]+[47,279,647,93,397,229,565,837,542,188,313,122,179,595,214,334,203,355,614,617,372,665,410,422,682,716,465,488,752,779,812,818,856,916,929,962]
N=[m for m in range(2048) if m.bit_count()==5 and m not in L]
assert len(set(L))==66 and len(N)==396
for m in range(2048):
 if m.bit_count()==4: assert sum(m&b==m for b in L)==1
W=np.array([[int(not (a&b)) for b in N] for a in N],dtype=np.int64)
assert np.all(W.sum(0)==5)
I=np.eye(396,dtype=np.int64)
P=I.copy(); B=np.zeros_like(W)
for coeff in [816,79,-1307,-43,399,17,-37,-1,1]:
 B+=coeff*P
 P=P@W
assert np.array_equal(W@B,180*I)
assert np.all(B%2==0)
M=B//2
assert np.array_equal(W@M,90*I)
# All matrix intermediates fit int64: row sums of W^r are 5^r, and
# coefficient magnitudes sum to <3000, so no overflow occurs.
for row in M.T:
 assert Counter(map(int,row))==Counter({-2:270,8:61,3:40,-7:20,18:5})
print('Witt inverse certificate: all 396 columns verified')
for K in [146,147]:
 for h in range((5*K-726)//4+1):
  m=K-66-h
  # For x=1_X, W*x=1+e, where H holes, R repeats, R-H=5m-396.
  # The m largest/smallest entries of M bound every column sum over X.
  row=sorted(map(int,M[:,0])); upper=sum(row[-m:]); lower=sum(row[:m])
  for H in range(h+1):
   R=5*m-396+H
   if R<0: continue
   bound=R*upper-H*lower
   assert bound<72*m, (K,h,H,R,bound,72*m)
   print('K,h,H,R,bound,required',K,h,H,R,bound,72*m)
# Fixed exact SQS relative 42-link, rational covering LP dual.
F={31,167,775,109,397,341,565,709,59,355,283,809,433,737,961,110,782,458,682,155,707,91,214,626,124,668,236,434,436,440,713,721,496,790,806,364,838,856,902,539,620,944}
T=[m for m in range(1024) if m.bit_count()==4 and m not in A]
U=[m for m in range(1024) if m.bit_count()==5 and m not in F]
C=[m for m in range(1024) if m.bit_count()==5 and 1023^m not in F]
E=[m for m in range(1024) if m.bit_count()==6 and 1023^m not in A]
# integer weights = 4 times the LP dual weights
TH={15,57,75,77,78,120,153,177,184,209,225,232,240,275,294,300,308,402,519,523,526,579,581,582,585,588,786,897,898,912}
UH={55,62,79,87,103,115,117,118,121,171,173,182,185,199,217,218,220,233,241,248,285,286,299,302,310,314,316,327,348,362,369,391,395,403,412,419,425,426,451,453,454,460,468,472,484,527,541,557,566,583,587,589,590,602,618,625,653,659,662,666,677,678,681,684,690,692,714,722,728,740,781,787,789,793,796,810,817,842,849,865,866,868,872,880,899,913,914,932,964,992}
wT={t:2 if t in TH else int(any(t&b==t for b in (1023^f for f in F))) for t in T}
wU={u:2 if u in UH else 0 for u in U}
assert sum(wT.values())+sum(wU.values())==330
assert all(sum(wT[t] for t in T if t&b==t)+wU.get(b,0)<=4 for b in C)
assert all(sum(wU[u] for u in U if u&b==u)<=4 for b in E)
print('Exact 42-link dual certificate: 330/4, max weight per remaining block 1')
