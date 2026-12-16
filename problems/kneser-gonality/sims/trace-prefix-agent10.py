"""Exact arithmetic corroboration of the hypergeometric prefix identity and bounds."""
from math import comb
from fractions import Fraction as F
def check(K=69):
    count=0
    for k in range(2,K+1):
        for t in range(2,k+1):
            w=[comb(2*k+2-t,k-j) for j in range(t+1)]
            q=[comb(t-1,j)*w[j] for j in range(t)]
            qp=[comb(t-1,j)*w[t-j] for j in range(t)]
            S=Q=0
            for l in range(1,t//2+1):
                S+=q[l-1]-qp[l-1];Q+=q[l-1]
                B=F(l,k+2)*(1+F(k*(k+2-l),(k+1)*(k+1-t+l)))
                assert F(S,qp[l])==F(2*Q,(k+2)*qp[l])+B,(k,t,l)
                assert B<=F(t,k+1),(k,t,l,B)
                assert F(q[l-1],qp[l])<=1+F(2,k),(k,t,l)
                count+=1
    print("PASS exact prefix identities and inequalities:",count)
if __name__=="__main__":
    check()
