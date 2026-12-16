"""Exact cut constraints at cubic X=248. Reuse scalar definitions and checks."""
from cone_cubic_pole2_57 import F,X,b,Y,q0,s0,ds,K
expected=[[],[],[4,6,8,10],list(range(1,20,2)),list(range(2,27,2)),list(range(3,36,2)),list(range(2,49,2))]
for k,exp in enumerate(expected):
    ns=[]
    for n in range(1,X//2+1):
        if (3*n-k)%2 or 3*n<k or 3*n-k>n*(n-1): continue
        t=F(n*b,X)%1
        if k*q0*s0>=ds*n*(1-F(n,X))+K*Y*t*(1-t):
            ns.append(n)
    assert ns==exp,(k,ns,exp)
    print(k,ns)
