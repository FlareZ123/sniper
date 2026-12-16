import sys
from math import comb,lcm

def check(n, layers):
    ds=[comb(n,k) for k in range(n+1)]
    # exp(D_k H_k) = D_k^D_k / product_j count_j^count_j
    qs=[]
    for k,c in enumerate(layers):
        assert sum(c)==ds[k] and all(x>0 for x in c)
        q=1
        for x in c:q*=x**x
        qs.append(q)
    for k in range(1,n):
        L=lcm(ds[k-1],ds[k],ds[k+1]); a,b,c=(L//ds[j] for j in (k-1,k,k+1))
        lhs=ds[k]**(2*L)*qs[k-1]**a*qs[k+1]**c
        rhs=ds[k-1]**L*ds[k+1]**L*qs[k]**(2*b)
        assert lhs>=rhs,(n,k,layers)
        if len(layers[1])>1: assert lhs>rhs,(n,k,layers)
EXPECTED = {2:2,3:3,4:7,5:15,6:70,7:563}
n=int(sys.argv[1])
count=0
for line in sys.stdin:
    a=list(map(int,line.split()));i=0;layers=[]
    for k in range(n+1):
        c=a[i];layers.append(a[i+1:i+1+c]);i+=c+1
    assert i==len(a)
    check(n,layers);count+=1
if n in EXPECTED: assert count==EXPECTED[n],(n,count)
print(n,count,'strict except all equal')
