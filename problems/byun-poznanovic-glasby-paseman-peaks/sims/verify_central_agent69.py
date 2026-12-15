from math import comb
from collections import Counter
from itertools import product

def cert(m,a,r):
    b=[comb(m,i)*a**i for i in range(r+2)]
    d=[comb(r,i)*a**i for i in range(r+1)]
    e=[comb(r+1,i)*a**i for i in range(r+2)]
    c=Counter(x*y for x in b[:-1] for y in e)
    c.subtract(x*y for x in b for y in d)
    c={x:v for x,v in c.items() if v}
    assert c
    sign=1 if c[max(c)]>0 else -1
    p={x:sign*v for x,v in c.items() if sign*v>0}
    n={x:-sign*v for x,v in c.items() if sign*v<0}
    L=2
    if n:
        P,N=max(p),max(n); C,Q=p[P],sum(n.values())
        assert P>N
        hi=2
        while C*P**hi<=Q*N**hi:
            hi*=2
            assert hi<=2048
        lo=2
        while lo<hi:
            mid=(lo+hi)//2
            if C*P**mid>Q*N**mid: hi=mid
            else: lo=mid+1
        L=lo
        assert C*P**L>Q*N**L
    terms=[(x,v*x*x) for x,v in c.items()]
    signs=[]
    for l in range(2,L):
        H=sum(w for x,w in terms)
        signs.append((H>0)-(H<0))
        terms=[(x,w*x) for x,w in terms]
    return sign,L,signs

def main():
    maxL=0; n=0; finite=0
    for a,r in product(range(1,4),range(2,15)):
        for m in range(max(r+1,2),4*r+5):
            if (a*m+a+2)//(2*a+1)!=r: continue
            cl=cert(m,a,r-1); cr=cert(m,a,r)
            n+=1; maxL=max(maxL,cl[1],cr[1]); L=max(cl[1],cr[1],2)
            for l in range(2,L+1):
                x=cl[2][l-2] if l<cl[1] else cl[0]
                y=cr[2][l-2] if l<cr[1] else cr[0]
                finite+=1
                assert x!=0 and y!=0, (a,r,m,l,x,y)
                assert not (x>=0 and y<=0), (a,r,m,l,x,y)
    assert (n,maxL,finite)==(103,867,10237)
    print(f"PASS: {n} triples, {finite} finite or common-tail comparisons, largest cutoff {maxL}")

if __name__=="__main__":
    main()
