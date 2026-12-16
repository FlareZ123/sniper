"""Independent exact ideal-chain certificate and Ferrers padding limits."""
from fractions import Fraction as F
from math import comb, factorial, lcm

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def strict_linear(L,n):
    """Strict chains of ideals from empty to full, independent of rook DP."""
    m=len(L);N=m+n
    d=[[0]*(n+1) for _ in range(m+1)];d[0][0]=1
    ans=F(0);counts=[]
    for k in range(1,N+1):
        s=[[0]*(n+1) for _ in range(m+1)]
        e=[[0]*(n+1) for _ in range(m+1)]
        for i in range(m+1):
            for j in range(n+1):
                s[i][j]=d[i][j]+(s[i-1][j] if i else 0)+(s[i][j-1] if j else 0)-(s[i-1][j-1] if i and j else 0)
                if i==0 or j>=L[i-1]:e[i][j]=s[i][j]-d[i][j]
        d=e;counts.append(d[m][n]);ans+=F((-1)**(k-1)*d[m][n],k)
    return ans

def add(a,b,sgn=1):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=sgn*v
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def rect(a,b):
    c=[0]*(a+b-1);z=(a+b-1)*C(a+b-2,a-1)
    for k in range(b):c[a+k-1]=z*(-1)**k*C(b-1,k)
    return c

def corners(h):return [(i+1,b) for i,b in enumerate(h) if i+1==len(h) or h[i+1]<b]

def limit(h):
    cs=corners(h);p=[0]
    for a,b in cs:p=add(p,rect(a,b))
    for (a,b),(_,c) in zip(cs,cs[1:]):p=add(p,rect(a,c),-1)
    return p

def biclique_limit(h):
    p=[0]
    for r in range(1,len(h)+1):
        for c in range(1,h[0]+1):
            z=sum(C(i-1,r-1)*C(h[i-1],c) for i in range(r,len(h)+1))
            z*=(-1)**(r+c)*(r+c-1)*C(r+c-2,r-1)
            q=[0]*(r+c-1)
            for k in range(r):q[c+k-1]=z*(-1)**k*C(r-1,k)
            p=add(p,q)
    return p

def parts(n,m=None):
    if n==0:yield ();return
    for k in range(min(n,n if m is None else m),0,-1):
        for p in parts(n-k,k):yield (k,)+p

def ev(p,t):return sum(v*t**k for k,v in enumerate(p))

def bernstein(p,l,u):
    d=len(p)-1
    q=[sum(F(p[k])*C(k,i)*l**(k-i)*(u-l)**i for k in range(i,d+1)) for i in range(d+1)]
    return [sum(q[k]*F(C(i,k),C(d,k)) for k in range(i+1)) for i in range(d+1)]

def census_count(maxN,g,right):
    total=0
    for n in range(1,maxN):
        for m in range(1,min(n,maxN-n)+1):
            if not right:total+=C(m,g)*C(n,g);continue
            for c in range(1,m+1):
                for r in range(1,n+1):
                    total+=sum(C(c,k)*C(m-c,g-k)*sum(C(n-r,j)*C(r,g-j) for j in range(k,g+1)) for k in range(g+1))
    return total

if __name__=='__main__':
    cases=[([0]*23+[1]*4+[7],33,F(-233,872541560)),([0]*9+[4]*12+[5],21,F(-2098,3179576907)),([0]*46+[1]*3+[5],54,F(-716,5690180925))]
    for L,n,want in cases:
        got=strict_linear(L,n);assert got==want,(len(L),n,got,want)
        print('independent strict ideal-chain coefficient',len(L),n,got)
    bad={(6,1,1),(5,1,1,1),(4,1,1,1,1),(3,1,1,1,1,1)}
    good=0;negative=0
    for k in range(1,9):
        for h in parts(k):
            p=limit(h);assert p==biclique_limit(h),(h,p,biclique_limit(h))
            if h in bad:
                assert k==8 and ev(p,F(1,2))<0;negative+=1
                print('negative balanced limit',h,ev(p,F(1,2)))
            else:
                assert min(bernstein(p,F(0),F(1,2)))>=0,(h,p)
                assert min(bernstein(p,F(1,2),F(1)))>=0,(h,p)
                good+=1
    assert negative==4 and good==62
    print('Bernstein positivity certificates:',good,'negative witnesses:',negative)
    for g,right,want in [(0,0,441),(1,0,69531),(2,0,3631243),(3,0,91602610),(4,0,1288855766),(1,1,12004762),(2,1,671460856)]:
        got=census_count(42,g,right);assert got==want,(g,right,got,want)
        print('exact board count',g,right,got)
    print('max LCM',max(lcm(*(comb(d-1,s) for s in range(d//2+1))) for d in range(2,44)))
