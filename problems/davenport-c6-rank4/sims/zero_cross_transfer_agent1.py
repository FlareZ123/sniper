#!/usr/bin/env python3
"""Agent1: two literal profiles transfer the doubled-row scalar.

At total marked mass p, assume type4 and type5 are constant nonzero,
m4>=1, and a marked m8- or m12-subset can be chosen with exactly one
zero scalar and all other selected marked scalars nonzero. Then t5=t4.
See zero-cross-transfer-agent1.md for the actual-position proof.
"""
E=(4,5,8,12)
U=(6,7,9,10,11,13,14,15)
I=(13,14,15)
ROWS=(((-1,1,0,0),-1,0),((0,0,0,0),1,1))
def hit(w,g):return (w&g).bit_count()%2
def gaps(d):
 return tuple(sum(hit(w,g)*(1-2*int(g in I)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16))
def verify():
 expected=((0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4),(0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2))
 for zero_type in (8,12):
  left={};right={};tie_counts=[]
  for (d,a,e),want in zip(ROWS,expected):
   assert all(-c<=v<=c+1 for v,c in zip(d,(1,0,int(zero_type==8),int(zero_type==12))))
   G=gaps(d);assert G==want and min(G)==0 and sum(d)+len(I)==3
   ties=[];right[e]=right.get(e,0)+a
   for w,gap in enumerate(G):
    if gap:continue
    dd=tuple(1-v if hit(w,g) else v for g,v in zip(E,d))
    s=sum(dd);zero_selected=1-hit(w,zero_type)
    assert s in (-1,0) and zero_selected==1
    ties.append((w,s,zero_selected,dd))
    if s==-1:continue
    assert w==0
    key=(w,e+dd[1]);left[key]=left.get(key,0)+a
   tie_counts.append(len(ties))
  assert tie_counts==[3,1]
  assert all(v==0 for v in left.values())
  assert right=={0:-1,1:1}
 print('PASS: zero at8 or12; two profiles; 32 gaps; four ties; common-H dual0; RHS x-1')
if __name__=='__main__':verify()
