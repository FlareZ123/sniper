#!/usr/bin/env python3
"""Exact local certificate for r_(z+t)>=3delta at targets z,z+t,z+3t."""
from itertools import product
import json
P=[0,0,0,3,0,0,0,3,0,0,0,0,0,2,3,0,
   0,0,0,3,0,0,1,3,0,0,2,0,0,2,3,0,
   0,0,0,3,0,1,2,3,0,1,3,0,0,0,0,0,
   0,0,0,3,0,2,2,5,0,2,3,0,0,0,0,0]
A=lambda s:s%2
D=lambda s:s//2
pot=lambda a,b,c:P[16*a+4*b+c]
assert len(P)==64
legal=0;slacks=[]
for a,b,c,d in product(range(4),repeat=4):
    if A(d)*(D(d)+D(c)+D(a))>1:continue
    if D(a)*(A(a)+A(b)+A(d))>1:continue
    legal+=1
    reward=3*(A(d)+D(d)-1)-A(d)*D(c)
    slack=pot(b,c,d)-pot(a,b,c)-reward
    assert slack>=0,(a,b,c,d,slack)
    slacks.append(slack)
assert legal==164
left={0,2,5,6,8};right={0,1,3,4,7};S={0,1,3};n=9
assert len(left)+len(right)-n==1
assert all(sum((x-y)%n in S for y in right)<=1 for x in left)
assert all(sum((x-y)%n in S for x in left)<=1 for y in right)
reps={s:sum((x-s)%n in right for x in left) for s in S}
assert reps=={0:1,1:3,3:1}
print(json.dumps({'status':'PASS','all_words':256,'legal_words':legal,
                  'minimum_slack':min(slacks),'potential_entries':len(P),
                  'sharp_witness_order':9,'sharp_witness_surplus':1,
                  'sharp_witness_representations':reps},sort_keys=True))
