from fractions import Fraction as F
from math import isqrt, comb, ceil
from itertools import combinations, permutations

def qc(n,m):
    a=(1+isqrt(1+8*m))//2
    b=m-a*(a-1)//2
    assert 0<=b<a<=n
    return b*a*a+(a-b)*(a-1)**2+b*b

def d2max(n,m):
    M=comb(n,2)
    return max(qc(n,m), n*(n-1)**2-4*(n-1)*(M-m)+qc(n,M-m))

def rectangle_sq_lb(n,m):
    return F(8*m*(n-1)*(n-2)-8*(n-1)*d2max(n,m)+16*m*m,n*(n-1)*(n-2)*(n-3))

def admissible(n,a,m,w_total,target):
    mean=F(2*a*(n-a)*m,n*(n-1))-F(a,n)*w_total
    return mean>=target+F(a//2,4)*rectangle_sq_lb(n,m)

def local_min(s,h,cell):
    n=(4 if cell=='P' else 2)*s
    w=2*s*h if cell=='P' else 0
    for m in range(ceil(h*(n-1)),comb(n,2)+1):
        if F(2*m-w,n)>=ceil(h) and all(admissible(n,a,m,w,ceil(h*a)) for a in range(2,s+1)):
            return m
    raise AssertionError("no admissible edge count")

def dense_bound(s):
    p=max(s*(4*s-1)+1,local_min(s,F(s),'P'))
    t=s//2
    j=ceil(F(12*t-2*s//t,2)) if s%2 else 0
    return 36*s*s+s*(2*s-1)+4*p+6*(s-1)*(t+1)+j

def check_small():
    count=0
    for n in (4,5):
        edges=list(combinations(range(n),2))
        quads=list(permutations(range(n),4))
        maxima=[0]*(len(edges)+1)
        for mask in range(1<<len(edges)):
            B=[[0]*n for _ in range(n)]
            for i,(u,v) in enumerate(edges):
                B[u][v]=B[v][u]=(mask>>i)&1
            m=mask.bit_count()
            d2=sum(sum(row)**2 for row in B)
            maxima[m]=max(maxima[m],d2)
            total=0
            for u,v,x,y in quads:
                diag=B[u][x]+B[v][y]
                off=B[u][y]+B[v][x]
                delta=diag-off
                assert 2*max(diag,off)-diag-off==abs(delta)
                total+=delta*delta
            assert total==8*m*(n-1)*(n-2)-8*(n-1)*d2+16*m*m
            assert F(total,len(quads))>=rectangle_sq_lb(n,m)
            count+=1
        assert maxima==[d2max(n,m) for m in range(len(edges)+1)]
    print("rectangle and extremal-moment checks:",count)

if __name__=='__main__':
    check_small()
    for s in [2,3,5,7,19,20,21,50,100,200,500,1000]:
        p=local_min(s,F(s),'P')
        print(s,p-s*(4*s-1),dense_bound(s))
    assert [dense_bound(s) for s in (3,5,7,19,21)]==[502,1411,2775,20539,25095]
