#!/usr/bin/env python3
"""Independent exact diagnostic for odd shifted positivity and Newton failure.
The theorem is analytic; these bounded checks are supplementary.
"""
from math import comb

def literal(t,d,falling):
    E=t*(d-1)
    p=[comb(comb(n+t,t)+(0 if falling else d-1),d) for n in range(E+1)]
    a=[(-1)**j*comb(t*d+1,j) for j in range(E+1)]
    return [sum(a[j]*p[k-j] for j in range(k+1)) for k in range(E+1)]

def s_min(t,d):
    s=0
    while comb(t+s,t)<d:
        s+=1
    return s

def signed_step(t,c,H):
    E=t*c
    out=[0]*(E+1)
    for i,hi in enumerate(H):
        if not hi: continue
        for j in range(t+1):
            K=comb(i+t,t-j)*comb(E-i,j)-c*(-1)**j*comb(t,j)
            assert K>=0
            out[i+j]+=hi*K
    assert all(v%(c+1)==0 for v in out)
    return [v//(c+1) for v in out]

def check():
    count=0; checked=0
    for t in range(3,26,2):
        H=[1]
        for d in range(2,26):
            H=signed_step(t,d-1,H)
            E=t*(d-1); s=s_min(t,d)
            assert H[-1]==1 and H[:s]==[0]*s and all(v>0 for v in H[s:])
            h=H[::-1]
            assert h[0]==1 and all(v>0 for v in h[:E-s+1]) and all(v==0 for v in h[E-s+1:])
            assert 2*h[2]>h[1]**2
            X=comb(t+d,d); M=comb(t+2,2); Y=comb(M+d-1,d); W=t*d+1
            assert X>=M and X>W and 2*Y*M>=(M+1)*X**2
            assert 2*h[2]-h[1]**2==2*Y-X**2-W
            count+=1
            if t<=13 and d<=10:
                assert H==literal(t,d,True) and h==literal(t,d,False)
                checked+=1
    print(f"{count} exact signed-recursion/support/strict-gap cases; {checked} independent literal numerator/reflection checks")

if __name__=="__main__":
    check()
