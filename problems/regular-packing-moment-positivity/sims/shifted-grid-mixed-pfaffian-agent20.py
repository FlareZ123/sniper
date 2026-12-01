from fractions import Fraction as F
from itertools import product, combinations, permutations
from math import comb

def det(a):
    n=len(a); a=[list(map(F,r)) for r in a]; ans=F(1)
    for i in range(n):
        p=next((j for j in range(i,n) if a[j][i]),None)
        if p is None: return F(0)
        if p!=i: a[i],a[p]=a[p],a[i];ans=-ans
        v=a[i][i];ans*=v
        for j in range(i+1,n):
            c=a[j][i]/v
            for k in range(i+1,n): a[j][k]-=c*a[i][k]
    return ans

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def match(v):
    if not v:yield 1,();return
    for j in range(1,len(v)):
        for s,p in match(v[1:j]+v[j+1:]):yield (-1)**(j-1)*s,((v[0],v[j]),)+p

def L(x,y,l):return F((y-x)*(x*y)**l,(x+y)**(2*l+1))

def mixed(xs,ls):
    m=len(xs); z=F(0)
    for sign,ps in match(tuple(range(m+(m%2)))):
        edges=[(i,j) for i,j in ps if j<m]
        for lperm in set(permutations(ls)):
            p=F(sign)
            for (i,j),l in zip(edges,lperm):p*=L(xs[i],xs[j],l)
            z+=p
    return z

def grid():
    cnt=0
    for m in (4,5):
        for ls in product(range(3),repeat=2):
            for ts in product(range(4),repeat=2):
                cols=[(t,l+j) for t,l in zip(ts,ls) for j in (0,1)]
                if m%2:cols.append((max(ts),0))
                for hs in combinations(range(7),m):
                    assert det([[C(t,h-l) for t,l in cols] for h in hs])>=0
                    cnt+=1
    return cnt

def mixed_tests():
    cnt=0
    for m in range(2,8):
        for xs in (tuple(range(1,m+1)),tuple(i*i for i in range(1,m+1)),tuple(2**i for i in range(m))):
            for ls in combinations(range(6),m//2):
                assert mixed(xs,ls)>=0
                cnt+=1
    return cnt

if __name__=='__main__':print('birth path determinants',grid(),'mixed pfaffians',mixed_tests())
