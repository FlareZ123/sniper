from math import comb, factorial, prod
from collections import Counter
from fractions import Fraction

def polynomial_part(r,s):
    n=r+s+1; N=n+1; B=comb(r+s,s); d=(s+1)*(s+2)
    u=Fraction(s,r+1)+Fraction(r,s+1)
    D1=B*(r+s-u); M1=B*(1+u-Fraction(r*s,r+s))
    A=[r*s*comb(r-1,j)*comb(s-1,j) for j in range(min(r,s))]
    D=N*(D1+n*B*(Fraction(1,d)-Fraction(1,2)))
    E=N*(D1+M1+n*B*(Fraction(s-1,d)-Fraction(1,2)))
    F=N*(M1+sum(A)-n*B*Fraction(s,d))
    assert all(x.denominator==1 for x in (D,E,F))
    return [int(D),int(E),int(F)], [N*(1-j)*a for j,a in enumerate(A)]

def residue_words(j,R,K):
    out=Counter()
    if not R: return out
    if j==0:
        q,rem=divmod(R,K**3); x,rem=divmod(rem,K**2); y,z=divmod(rem,K)
        if q: out[(K,K,K)]+=q
        if x: out[(K,K,x)]+=1
        if y: out[(K,y,1)]+=1
        if z: out[(z,1,1)]+=1
    else:
        q,rem=divmod(-R,j**3); x,rem=divmod(rem,j**2); y,z=divmod(rem,j)
        if q: out[(0,0,0)]+=q
        if x: out[(0,0,j-x)]+=1
        if y: out[(0,j-y,j-1)]+=1
        if z: out[(j-z,j-1,j-1)]+=1
    assert sum(c*(a-j)*(b-j)*(d-j) for (a,b,d),c in out.items())==R
    assert all(v>=0 and all(0<=i<=K for i in w) for w,v in out.items())
    return out

def transport(r,s):
    K=max(r,s,3)-1; P,rs=polynomial_part(r,s)
    words=[]
    for j,R in enumerate(rs):
        w=residue_words(j,R,K); words.append(w)
        for (a,b,c),v in w.items():
            A=a+b+c; B=a*b+a*c+b*c
            P[0]-=v; P[1]-=v*(A-j); P[2]-=v*(B-j*A+j*j)
    return P,words

def quadratic(A,L,C,K):
    if C<0: return None
    z,rem=divmod(C,K*K); p,r=divmod(rem,K)
    w=Counter()
    if z: w[(K,K)]+=z
    if p: w[(p,K)]+=1
    if r: w[(1,r)]+=1
    W=sum(w.values()); L0=sum((a+b)*v for (a,b),v in w.items())
    if not 0<=L-L0<=K*(A-W): return None
    q,b=divmod(L-L0,K)
    if q: w[(0,K)]+=q
    if b: w[(0,b)]+=1
    if A-W-q-(b>0): w[(0,0)]+=A-W-q-(b>0)
    assert all(v>=0 and all(0<=i<=K for i in word) for word,v in w.items())
    assert sum(w.values())==A and sum(v*(a+b) for (a,b),v in w.items())==L and sum(v*a*b for (a,b),v in w.items())==C
    return w

def det_bareiss(a):
    a=[row[:] for row in a]; n=len(a); d=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]; assert x%d==0; a[i][j]=x//d
        for i in range(k+1,n):a[i][k]=0
        d=p
    return sign*a[-1][-1]

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def omega_det(r,s,t):
    la=[r+1,3]+[1]*(s-1);mu=[1]+[0]*s
    return det_bareiss([[choose(t-1+l-m,l-m-i+j) for j,m in enumerate(mu)] for i,l in enumerate(la)])

def eval_words(r,s,t):
    p,ww=transport(r,s);K=max(r,s,3)-1; q=quadratic(*p,K); assert q is not None
    a=max(r,s);b=min(r,s)
    R=lambda n:prod(t+i for i in range(n))
    result=R(b)*sum(v*(t+i)*(t+j) for (i,j),v in q.items())
    for j,w in enumerate(ww):
        sub=prod(t+i for i in range(b) if i!=j)
        result+=sub*sum(v*(t+i)*(t+k)*(t+l) for (i,k,l),v in w.items())
    return R(a)*result

def main():
    count=0
    for r in range(2,64):
        for s in range(1,64):
            p,w=transport(r,s);K=max(r,s,3)-1
            assert quadratic(*p,K) is not None,(r,s,p)
            count+=1
    assert count==3906
    print('Exact finite parameter pairs:',count)
    checks=0;shapes=0
    for r in range(2,13):
        for s in range(1,13):
            N=r+s+2;shapes+=1
            for t in range(1,N+2):
                assert eval_words(r,s,t)==factorial(N)*omega_det(r,s,t),(r,s,t)
                checks+=1
    assert shapes==132 and checks==2178
    print('Independent Kreweras full-polynomial checks:',shapes,'shapes,',checks,'evaluations')
    for r,s in [(64,1),(64,2),(2,64),(64,3),(3,64),(64,64),(120,80),(1000,1),(1001,2),(2,1000),(1000,1000)]:
        p,w=transport(r,s);assert quadratic(*p,max(r,s,3)-1) is not None
    print('11 large exact constructor checks')
if __name__=='__main__':main()
