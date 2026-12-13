"""Integer diagnostics, not used by the symbolic proof."""
from math import lcm,gcd

def check(a,b,d):
    assert d>=2 and a>=d and b>=2 and gcd(a,d*b)>d
    L=a+d*(b-1)
    r=[sum(0<=j-d*i<a for i in range(b)) for j in range(L)]
    c=[2*r[j-1]-r[j] for j in range(1,L)]+[2*r[-1]]
    assert min(c)>=0 and c[0]==1 and c[-1]==2
    n0=lcm(a,d*b)+1
    H=[1];s=1
    for n in range(1,n0):
        H.append(sum(c[j]*H[n-j-1] for j in range(min(n,L)))+(n<L))
        B=1+s-H[-1];s+=H[-1]
        if B<0:break
    assert n+1==n0 and B==-1,(a,b,d,L,n0,n+1,B)
    return L,n0
for m in range(1,11): assert check(6*m+3,3*m,2)==(12*m+1,12*m*m+6*m+1)
for m in range(1,21): assert check(4*(m+1),2*m,2)==(8*m+2,(2*m+1)**2)
print("30 exact families PASS")
