#!/usr/bin/env python3
"""Independent exact subset DP and closed contrasts for C2 x F_p^r,
non-involution outside-2G deletion a=(1,b), b!=0. No external dependencies.
"""
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def S(n,k):return (-1 if k%2 else 1)*C(n,k)

def group(p,r):
    m=p**r; n=2*m
    A=[[sum((((u//p**i)%p+(v//p**i)%p)%p)*p**i for i in range(r)) for v in range(m)] for u in range(m)]
    add=[[2*A[x//2][y//2]+((x^y)&1) for y in range(n)] for x in range(n)]
    neg=[row.index(0) for row in add]
    return m,n,A,add,neg

def dp(n,add,U,K):
    B=[[0]*n for _ in range(K+1)];B[0][0]=1
    for y in U:
        for k in range(K,0,-1):
            prev=B[k-1]; row=B[k]
            for x,v in enumerate(prev):
                if v:row[add[x][y]]+=v
    return B

def incidence(B,add,neg,k,x,y):
    ans=0
    for j in range(1,k+1):
        x=add[x][neg[y]];ans+=B[k-j][x]*(1 if j&1 else -1)
    return ans

def endpoint(p,M,k,T):
    K=k-1; a,B=divmod(K-T,p)
    return (-1)**K*((T+1)*(B+1)*S(2*M-4,a)+((T+1)*(p-B-1)+(B+1)*(p-T-1))*S(2*M-4,a-1)+(p-T-1)*(p-B-1)*S(2*M-4,a-2))

def contrasts(p,M,k):
    j=k//2;h,w=divmod(j,p)
    A=-w*C(2*M-3,2*h)+(p-w-1)*C(2*M-3,2*h-1)
    B=0 if w%2==0 else (-1)**(h+1)*(C(M-3,h)-C(M-3,h-2))
    return A,B

def check(p,r):
    m,n,A,add,neg=group(p,r); M=m//p; U=[y for y in range(n) if y not in (0,3)];K=m-1
    B=dp(n,add,U,K)
    copies=dp(m,A,[u for u in range(m) if u not in (0,1) for _ in range(2)],K-1)
    profiles=positive=endpoint_cells=contrast_cells=signed_cells=midpoint_cells=0
    for k in range(4,K+1,2):
        j=k//2;h,w=divmod(j,p);l=j-1; rr=l%p
        for x in range(n):
            t=x//2;s=x%2; eps=1 if s==0 else -1
            rs=incidence(B,add,neg,k,x,1);rb=incidence(B,add,neg,k,x,2)
            assert 2*(rs-rb)==copies[k-1][t]-copies[k-1][A[t][p-1]]
            if r>=2 and t<p:
                assert 2*(rs-rb)==endpoint(p,M,k,t)-endpoint(p,M,k,(t-1)%p)
                endpoint_cells+=1
            if r>=2 and t==w:
                u=p
                ru=incidence(B,add,neg,k,x,2*u)+incidence(B,add,neg,k,x,2*u+1)
                a,b=contrasts(p,M,k)
                assert 2*rs-ru==a+eps*b,(p,r,k,x,2*rs-ru,a,b)
                contrast_cells+=1
                if 1<=w<=(p-1)//2 and h>=1:
                    c=(p+1)//2
                    rm=incidence(B,add,neg,k,x,2*c)+incidence(B,add,neg,k,x,2*c+1)
                    assert rm-2*rs== -((p-1)//2-w)*C(2*M-2,2*h-1),(p,r,k,x,rm-2*rs)
                    midpoint_cells+=1
            if r>=2:
                u=p;c=t%p;d=t//p%p
                if t<p*p:
                    i0=c*pow(2,-1,p)%p;i1=(c-1)*pow(2,-1,p)%p;j0=(d-1)*pow(2,-1,p)%p
                    z0=S(M-3,(l-i0-j0)//p);z1=S(M-3,(l-i1-j0)//p)
                    r0=incidence(B,add,neg,k,x,2*u);r1=incidence(B,add,neg,k,x,2*u+1)
                    assert r0-r1==-eps*(z0-z1),(p,r,k,x,r0-r1,z0-z1)
                    signed_cells+=1
            actual=B[k][x]>0 and all(incidence(B,add,neg,k,x,y)==rs for y in U)
            pred=k==K and (2*t)%p==p-1 and t<p
            assert actual==pred,(p,r,k,x,actual,pred)
            profiles+=1;positive+=actual
    return profiles,positive,endpoint_cells,contrast_cells,signed_cells,midpoint_cells

if __name__=='__main__':
    total=[0]*6
    for p,r in [(3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(7,2),(11,1),(13,1),(17,1),(19,1),(23,1),(29,1),(31,1)]:
        z=check(p,r);total=[x+y for x,y in zip(total,z)];print(p,r,z)
    print('PASS totals: profiles, positives, endpoint, outside, signed, midpoint:',total)
