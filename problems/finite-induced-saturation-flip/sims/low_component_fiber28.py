#!/usr/bin/env python3
"""Exact mask-Sidon, near-row, and arithmetic checks for Agent28's fiber theorem."""
MASKS=(3,7,11,12,13,14)
def dot(a,b): return (a&b).bit_count()&1
def mask_set(t): return tuple(m << (4*j) for j in range(t) for m in MASKS)
def ceildiv(a,b): return (a+b-1)//b
def check(t):
 q=6*t; n=1 << (4*t); masks=mask_set(t)
 assert len(masks)==q and len(set(masks))==q
 # S_t is Sidon: distinct unordered pairs have distinct XOR sums.
 pair_sums=set()
 for i,a in enumerate(masks):
  for b in masks[i+1:]:
   z=a^b
   assert z not in pair_sums
   pair_sums.add(z)
 for s in masks:
  block=(s.bit_length()-1)//4
  local_s=s>>(4*block)
  u=tuple(x for x in MASKS if dot(x,local_s)==0)
  assert len(u)==4
  for x in u:
   assert sum(dot(x,z)==0 for z in MASKS)==4
   assert sum(dot(x,z)==0 for z in MASKS if z!=local_s)==3
  assert 6*(t-1)+len(u)==q-2
 a0=(2*q-3)*(n//2+2*q-2)
 b0=ceildiv(a0-1,q-2)+1
 assert b0==n+4*q-1+ceildiv(n//2+1,q-2)
 d0=b0-1
 assert (q-2)*d0>=a0-1
 assert (q-2)*(d0-1)<a0-1
 return {"t":t,"q":q,"N":n,"A_min":a0,"B_min":b0,"d_B_min":d0,
         "host_min":a0+b0+2*q-3}
def main():
 rows=[check(t) for t in range(2,101)]
 assert rows[0]["B_min"]==316 and rows[0]["host_min"]==3487
 print("PASS: global Sidon masks, near-row fibers, and improved bounds for t=2..100")
 print("t=2:",rows[0]); print("t=100:",rows[-1])
if __name__=="__main__": main()
