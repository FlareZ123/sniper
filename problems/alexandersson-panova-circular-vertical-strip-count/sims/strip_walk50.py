"""Exact integer checks for the all-ceiling circular vertical-strip count."""
from math import comb

def bC(n,k):return comb(n,k) if 0<=k<=n else 0

def H_formula(n,w):
    return sum((j*comb(n,j)**2+2*comb(n,j)*bC(n-1,j)-comb(2*n,2*j))*w**j for j in range(n+1))

def L_formula(n,w):
    return sum(comb(n,j)*bC(n-1,j-1)*w**j for j in range(n+1))

def cf(N,A,k,w):
    if k<0:return 0
    return sum(comb(N,j)*(w-1)**j*comb(A+k-j-1,k-j) for j in range(min(N,k)+1))

def H_width(n,h,w):
    ans=H_formula(n,w)+(h-n+1)*L_formula(n,w)
    for q in range(1,n//(h+3)+1):
        a,b=q*(h+3),q*(h-1)
        ans+=w**(2*q)*((h+3)*cf(n+b,n+a+1,n-a,w)+(h-1)*(w-1)*cf(n+b-1,n+a,n-a-1,w))
    return ans

def row_closed(n,h,w,i):
    v=[0]*(h+1);v[i]=1
    for _ in range(n):
        v=[sum(v[j]*(1 if k==j-1 or j==h else w) for j in range(h+1) if k>=j-1) for k in range(h+1)]
    return v[i]

def H_rows(n,h,w):
    return sum(row_closed(n,h,w,i) for i in range(h+1))

def strip_poly(n,h,k):
    L=2*n-k; total=0
    for i in range(h+2):
        v=[[0]*(k+1) for _ in range(h+2)];v[i][0]=1
        for _ in range(L):
            new=[[0]*(k+1) for _ in range(h+2)]
            for j in range(h+2):
                for a,c in enumerate(v[j]):
                    if j>0:new[j-1][a]+=c
                    if j<h+1:new[j+1][a]+=c
                    if 0<j<h+1 and a<k:new[j][a+1]+=c
            v=new
        total+=v[i][k]
    assert n*total%L==0
    return n*total//L

def main():
    count=0
    for n in range(1,21):
        for h in range(0,n+3):
            for w in [0,1,2,3]:
                a,b=H_width(n,h,w),H_rows(n,h,w)
                assert a==b,(n,h,w,a,b)
                count+=1
    print("exact width formula / row trace checks",count)
    count2=0
    for n in range(1,10):
        for h in range(0,n+2):
            xs=[0]*(n+1)
            for i in range(h+1):
                v=[[0]*(n+1) for _ in range(h+1)];v[i][0]=1
                for z in range(n):
                    new=[[0]*(n+1) for _ in range(h+1)]
                    for j in range(h+1):
                        for k in range(max(j-1,0),h+1):
                            s=int(k>=j and j<h)
                            for a,c in enumerate(v[j][:z+1]):
                                new[k][a+s]+=c
                    v=new
                for a,c in enumerate(v[i]):xs[a]+=c
            for k in range(n+1):
                expected=sum(xs[j]*bC(j,k) for j in range(k,n+1))
                actual=strip_poly(n,h,k)
                assert expected==actual,(n,h,k,expected,actual)
                count2+=1
    print("exact step trace marked coefficient checks",count2)

if __name__=="__main__":
    main()
