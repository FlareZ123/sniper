from functools import lru_cache

J=[(1,1,1,[1]),(2,2,3,[-2,-1]),(3,2,4,[-1,1]),(4,3,8,[1,1,-1]),(5,3,9,[-1,-2]),(6,4,14,[1,3,1]),(7,4,16,[1,1]),(8,5,23,[-1,-3,-1]),(10,6,33,[1,-1,-1]),(12,7,45,[1,2]),(14,8,59,[-1])]
LEAD=[(1,0),(1,0),(-1,1),(-1,-1),(0,-1),(-1,1),(-1,0),(1,1),(1,1),(-1,-1),(-1,0),(2,0),(-1,0),(-1,-1),(1,1),(1,1),(-1,-1),(-1,0),(2,2)]
def L(n):return (2*n*(n-1)+6)//7+(n%7==4)
@lru_cache(None)
def gb(n,k,q):
    if k<0 or k>n:return 0
    if k==0 or k==n:return 1
    return gb(n-1,k-1,q)+q**k*gb(n-1,k,q)
@lru_cache(None)
def gl(r,q):
    ans=1
    for i in range(r):ans*=q**r-q**i
    return ans
@lru_cache(None)
def N(n,r,q):return gb(n,r,q)*gb(n-r,r,q)*gl(r,q)
@lru_cache(None)
def F(x,y,q):return sum(gb(x,c,q)*gb(y,c,q)*gl(c,q)*q**(x*(y-c)) for c in range(min(x,y)+1))
@lru_cache(None)
def count(n,q):
    ans=0
    for r in range(n//2+1):
        s=n-2*r
        for a in range(r//2+1):
            x=r-2*a
            cp=(r-a)**2+a*a
            for b in range(s//2+1):
                y=s-2*b
                d=(r-a)*(s-b)+a*b
                ans+=N(n,r,q)*N(r,a,q)*N(s,b,q)*q**(2*(d-x*y)+cp)*F(x,y,q)
    return ans
@lru_cache(None)
def poch(n,q):return 1 if n==0 else poch(n-1,q)*(1-q**n)
@lru_cache(None)
def rec(n,q):
    if n==0:return 1
    return sum(sum(c*q**i for i,c in enumerate(cs))*q**(a*n-b)*(poch(n-1,q)//poch(n-j,q))*rec(n-j,q) for j,a,b,cs in J if j<=n)
def base():
    M=90
    def add(p,t):return [a+b for a,b in zip(p,t)]
    def shift(p,e):return ([0]*e+p)[:M+1]
    def scale(p,c):return [c*a for a in p]
    def mul(p,t):
        r=[0]*(M+1)
        for e,c in enumerate(t):r=add(r,scale(shift(p,e),c))
        return r
    A=[[1]+[0]*M]
    for n in range(1,19):
        p=[0]*(M+1)
        for j,a,b,c in J:
            if j>n:continue
            t=shift(mul(A[n-j],c),a*n-b)
            for ell in range(n-j+1,n):t=add(t,scale(shift(t,ell),-1))
            p=add(p,t)
        A.append(p)
    for n,p in enumerate(A):
        assert all(x==0 for x in p[:L(n)])
        assert tuple(p[L(n):L(n)+2])==LEAD[n],(n,p[L(n):L(n)+2])
    for n in range(19,26):
        for j,a,b,c in J:
            e=a*n-b+L(n-j)-L(n)
            if j in (7,14):assert e==(j==14)
            else:assert e>=2 and 7*a>=4*j
    print("19 base polynomial coefficients and 63 noncritical gaps: PASS")
def valuation(n,v):
    if n==4:return 6*v
    return v*L(n)+(n>=11 and n%7==4)
if __name__=="__main__":
    base()
    for v in (1,2,3):
        q=2**v
        for n in range(41):
            a=count(n,q)
            assert a==rec(n,q),(n,q)
            assert (a&-a).bit_length()-1==valuation(n,v),(n,q)
        print("Independent centralizer count, recurrence and valuation PASS q=",q,"n=0..40")
