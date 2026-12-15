"""Exact endpoint rounding lemma plus short-arm finite regressions.
Analytic logarithmic threshold is separate; small-c cases test the construction.
"""
from math import comb
from bernstein_aggregate70 import regular
from bernstein_half70 import construct

def endpoint_lemma():
    count=0
    for c in range(2,19):
        alt=[(-1)**j*comb(c+1,j) for j in range(c+2)]
        for K in (c,c+1,2*c,3*c+1):
            for k in range(1,K):
                for u in range(2,c+2,2):
                    H=k**u*(K-k)**(c+1-u)
                    num=[0]*(c+2);num[u]=K**(c+1)
                    q=regular(num,H,k,K,alt)
                    for j,v in enumerate(q):
                        B=comb(c+1,j if j<u else j+1)
                        assert abs(v)<=K**c*B,(c,K,k,u,j)
                        count+=1
    print("PASS",count,"exact coefficient-sensitive endpoint quotient inequalities",flush=True)

if __name__=="__main__":
    endpoint_lemma()
    count=total=0
    for c in (48,64,96,128):
        S=c//4
        for r,s in ((c+2,S),(2*c,S),(4*c,S),(S,2*c+1),(S,4*c)):
            n=construct(r,s,c,200*c*(c+1))
            count+=1;total+=n
            print("PASS logarithmic-sector sample",r,s,c,n,"word types",flush=True)
    print("ALL PASS",count,"short-arm constructions;",total,"word types",flush=True)
