"""Exact finite coefficient witness for Agent 43's all-degree transition theorem."""
from fractions import Fraction as F
from math import comb

def coeff12(m,n,a,b):
    d=m+n
    H=[F(0)]
    for j in range(1,d):
        H.append(H[-1]+F(1,j))
    W=[F((-1)**(j+1)*(comb(a,j)*comb(m-1,j-1)+
           comb(b,j)*comb(n-1,j-1)-comb(a-1,j-1)*comb(b-1,j-1)),
           d*comb(d-1,j)) for j in range(1,max(a,b)+1)]
    return sum(W), F(1,m*n)+sum(w*(H[d-1-j]-H[j]) for j,w in enumerate(W,1))

if __name__ == "__main__":
    d=1000
    c1,c2=coeff12(500,500,10,10)
    assert F(-809,1000)<d*d*c1<F(-808,1000)
    assert F(-117,1000)<d*d*c2<F(-116,1000)
    print("Exact rational inequalities for c1,c2 at d=1000: PASS")
