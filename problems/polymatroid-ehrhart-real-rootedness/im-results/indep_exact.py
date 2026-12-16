from math import comb
from itertools import product

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def hstar(a,b,c):
    B=[comb(b,k) for k in range(b+1)]
    D=[comb(c,k) for k in range(c+1)]
    def cc(arr,k): return arr[k] if 0<=k<len(arr) else 0
    hs=[]
    for j in range((a+b+c+1)//2+1):
        h=0
        for eps in (0,1):
            for k in range(min(a,j-eps)+1):
                for ell in range(max(0,j-k),j-eps+1):
                    h+=comb(a,k)*cc(B,ell)*cc(D,2*j-k-eps-ell)
        hs.append(h)
    while hs[-1]==0: hs.pop()
    return hs

def laguerre_int(h,p,q):
    d=len(h)-1
    A=B=D=0
    for k in range(d+1):
        r=h[d-k]
        A+=r*p**k*q**(d-k)
        if k>=1: B+=k*r*p**(k-1)*q**(d-k)
        if k>=2: D+=k*(k-1)*r*p**(k-2)*q**(d-k)
    return A,B,D,B*B-A*D

def ehrhart_count(a,b,c,t):
    return sum(comb(i+a-1,a-1)*comb(j+b-1,b-1)*comb(k+c-1,c-1)
               for i in range(t+1) for j in range(t+1)
               for k in range(min(t,2*t-i-j)+1))

if __name__=='__main__':
    for a,b,c in product(range(1,5),repeat=3):
        n=a+b+c;h=hstar(a,b,c)
        for t in range(n+1):
            assert ehrhart_count(a,b,c,t)==sum(v*C(n+t-j,n) for j,v in enumerate(h))
    print('small-case crosscheck passed')
    a,b,c=3,561,600;h=hstar(a,b,c);d=len(h)-1
    A,B,D,L=laguerre_int(h,-481,d*d)
    assert d==564 and h[0]==1 and h[1]==340083
    assert h[-1]==154278020159555327732501953305232285288099477163116660878900
    assert A>0 and B>0 and D>0 and L<0
    assert [abs(x).bit_length() for x in (A,B,D,L)]==[10468,10469,10470,20937]
    print('dimension',a+b+c,'degree',d,'h0',h[0],'h1',h[1],'hd',h[-1])
    print('sign A,B,D,laguerre',1,1,1,-1)
    print('bit lengths',*[abs(x).bit_length() for x in (A,B,D,L)])
