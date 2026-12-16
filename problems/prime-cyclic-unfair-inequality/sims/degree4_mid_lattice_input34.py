#!/usr/bin/env python3
import sys
from degree4_kbounded34 import candidates
q=int(sys.argv[1]);data=candidates(q,2)
assert q==23 and [(p,len(rr[0][1])) for p,rr in data]==[(47,161),(139,92),(277,23),(691,23),(967,23)]
print(q,len(data))
for p,rr in data:
 assert len(rr)==1 and rr[0][0]==p
 rs=rr[0][1]
 print(p,len(rs))
 for a,b,_,c,d in rs:
  assert d==1
  print(a,b,c,(-c*pow(a,-1,p))%p)
