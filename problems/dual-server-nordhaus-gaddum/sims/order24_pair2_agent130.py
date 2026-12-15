#!/usr/bin/env python3
"""Exact scalar certificate for order23/24 residual pair-codegree-two closure.
The new graph covering and recoloring arguments are in the companion note.
"""
from residual_witness_agent23 import cost
from order24_degree5_agent130 import verify_anchors

def check(M):
    def F(r,s,x,y):
        return cost(M,7,4,(7,2),3,(2,1),0,3,r,s,x,y)
    bad=[]
    for a in range(M-1):
        for b in range(M-1-a):
            if max(a,b)>M-8:
                continue
            for p in range(a+1):
                for q in range(b+1):
                    if p+q>12 or 12-p-q>M-2-a-b:
                        continue
                    if F(1,1,a,q)>4 and F(1,1,b,p)>4:
                        bad.append((p+q,p,q,a,b))
    assert len(bad)=={20:1107,21:1702}[M],(M,len(bad))
    assert all(p>=1 and q>=1 and t>={20:5,21:4}[M] for t,p,q,a,b in bad)
    assert [z for z in bad if z[0]==4]==([] if M==20 else [(4,1,3,3,8),(4,3,1,8,3)])
    assert all(F(2,2,0,y)<=2 for y in range(4))
    assert all(F(1,2,x,0)<=3 for x in range(6))
    print("PASS pair-codegree-two scalar inequalities",M,len(bad),flush=True)

if __name__=="__main__":
    for M in (20,21):
        check(M)
        verify_anchors(M,6,range(4,9))
