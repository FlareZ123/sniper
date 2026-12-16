#!/usr/bin/env python3
"""Finite five-server degree cells from deterministic matching improvement."""
from b5_mixture_certificate import dense,star,joint

def white_bound(M,d):
    X=M-d
    if X>=3 and X%2 and d>=4:
        return (X+3)//2
    if X>=10 and X%2==0 and d>=5:
        return X//2+2
    return 0

def scan():
    residual={}
    for n in range(12,31):
        A=3*(n-1)//5
        for e,w in ((0,0),(2,3)):
            M=n-e
            new=[]; bad=[]
            for d in range(2,M):
                if dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A):continue
                if M+e-white_bound(M,d)<=A:new.append(d)
                else:bad.append(d)
            residual[n,e]=bad
            if new or bad: print(n,e,'closed by lemma',new,'unresolved by these tests',bad)
    assert all(not residual[n,e] for n in (26,28,30) for e in (0,2))
    assert all(not residual[n,0] for n in (15,16,18,20,*range(22,31)))
    assert all(residual[n,2]==[6] for n in (21,23,25,27))
    assert residual[29,2]==[6,7]
    print('PASS deterministic matching frontier')
if __name__=='__main__':scan()
