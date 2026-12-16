"""Independent exact Routh extension; Python 3, no dependencies."""
from math import comb, gcd
from functools import reduce

def count(m,n):
    a=[comb(n,k)+(comb(m,k) if k<=m else 0)-(k==0)
       for k in range(n,-1,-1)]
    if n==1:
        return 0
    p=a[::2]; q=a[1::2]
    q += [0]*(len(p)-len(q))
    signs=[1,1]
    for _ in range(n-1):
        assert q[0], (m,n,"zero pivot")
        b,c=q[0],p[0]
        v=[(b*p[j+1]-c*q[j+1])*(1 if b>0 else -1)
           for j in range(len(p)-1)]+[0]
        d=reduce(gcd,v)
        assert d and v[0], (m,n,"degenerate row")
        v=[x//d for x in v]
        signs.append(1 if v[0]>0 else -1)
        p,q=q,v
        while len(p)>1 and p[-1]==q[-1]==0:
            p.pop(); q.pop()
    return sum(a!=b for a,b in zip(signs,signs[1:]))

EXPECTED={9:(22,26),10:(21,33),11:(22,39),12:(23,44),13:(24,50),
          14:(25,55),15:(26,60),16:(28,65),17:(29,70),18:(30,75),
          19:(31,81),20:(33,86)}

def check(m):
    # Tail ratio (k+1)^(k+1)/k^k strictly increases for k>0.
    k=1
    while m*m*pow(k,k)>=pow(k+1,k+1):
        k+=1
    bad=[]
    for n in range(m,m+k):
        v=count(m,n)
        if v:
            bad.append(n)
            assert v==2,(m,n,v)
    expected=list(range(EXPECTED[m][0],EXPECTED[m][1]+1)) if m in EXPECTED else []
    assert bad==expected,(m,bad,expected)
    print(m,k,EXPECTED.get(m,"none"),flush=True)

if __name__=="__main__":
    for m in range(1,21):
        check(m)
