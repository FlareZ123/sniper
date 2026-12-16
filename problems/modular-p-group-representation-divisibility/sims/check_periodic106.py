#!/usr/bin/env python3
"""Independent exact orbit-count comparison of the corner evaluator."""
from subprocess import check_output
import csv
from edge106 import parameters
from check_frobenius34 import count_table,vp

def main():
    cases=0
    for r in range(2,7):
        d,L,M,*_=parameters(r);den=2*d*L
        for p,v in [(2,1),(3,1),(2,2),(5,1)]:
            A,_,_=count_table(r,p**v,25)
            rows=list(csv.reader(check_output(['./corner_eval106',str(r),'25','250',str(p),str(v)],text=True).splitlines()))
            for n,a in enumerate(A):
                exact=vp(a,p)*den-v*(r*r*d*n*n-2*d*(M-1)*n)
                assert int(rows[n][2])==exact, (r,p,v,n,rows[n],exact)
                cases+=1
    print('PASS',cases,'corner evaluation vs exact orbit valuation')
if __name__=='__main__':main()
