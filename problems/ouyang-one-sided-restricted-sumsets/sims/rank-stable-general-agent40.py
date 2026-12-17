from math import comb
from collections import Counter

def M(s,k):
    q,t=divmod(s,k)
    return k*q*(q-1)//2+t*q

for n, expected_cap, expected_rows in [(17,26,[17,18,19]),(18,28,[18,19,20,21])]:
    # The p>=257 no-full branch is intrinsically capped at m=n.
    for m in range(n+1,2*n-3):
        assert (m-n+1)*(257-m-2*n+5)>(n-1)*(n-3)
    allowed=[m for m in range(n,2*n-3) if M(n*(m-1),m+n-4)<=(n-1)*comb(n,2)]
    assert max(allowed)==expected_cap
    a,b=(n+1)//2,n//2
    P=[(i,0) for i in range(a)]+[(i,1) for i in range(b)]
    H=Counter()
    for i,(x,y) in enumerate(P):
        for u,v in P[:i]:
            dx,dy=x-u,y-v
            H[min((dx,dy),(-dx,-dy))]+=1
    w=sorted(H.values(),reverse=True)
    r=len(w)
    assert r==n+a-2 and sum(w)==comb(n,2)
    rows=[]
    for m in allowed:
        U=[0]+[min(sum(max(0,m-j) for j in range(1,i+1)),comb(m,2)-(r-i)*(m-n+2),(n-1)*i) for i in range(1,r+1)]
        upper=sum(h*(U[i+1]-U[i]) for i,h in enumerate(w))
        lower=M(n*(m-1),m+n-4)
        if upper>=lower: rows.append(m)
        print(n,m,upper,lower)
    assert rows==expected_rows and max(rows)<=n+5
    assert 18*(a-1)==144<257
    assert 16*n-32<257
print("PASS n17/n18 exact rectangle energy and determinant bounds")
