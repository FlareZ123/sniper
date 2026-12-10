#!/usr/bin/env python3
"""Complete order-14 degree-complement census; degree 5 has its separate proof."""
from subprocess import Popen, PIPE
from allorder import certify
import sys
expected={1:(1,1),12:(1,1),2:(13,1),11:(13,2),3:(540,10),10:(540,1),4:(88193,2),9:(88193,2),5:(3459386,None),8:(3459386,3),6:(21609301,1),7:(21609301,2)}
def main(exe):
    seen=set()
    for d in range(1,7):
        p=Popen([exe,'14',str(d)],stdout=PIPE,text=True)
        for e in (d,13-d):
            n,dd,ng,N=map(int,p.stdout.readline().split())
            assert (n,dd)==(14,e) and e not in seen
            seen.add(e)
            count,size=expected[e]
            assert ng==count and (size is None or size==N)
            A=[tuple(map(int,p.stdout.readline().split())) for _ in range(N)]
            assert all(len(q)==8 and q[0]==1 and q[1]==7*e for q in A)
            if e>=3 and e!=5:
                for q in A:
                    r=certify(q,e,n)
                    assert r in ('coeff','q'),(e,q,r)
                print('PASS',e,ng,N,flush=True)
        assert not p.stdout.read().strip() and p.wait()==0
    assert seen==set(expected)
    print('All degree-14 cases covered (d=0,1,2,13 elementary; d=5 separately).')
if __name__=='__main__':main(sys.argv[1])
