from math import factorial
from random import Random
from functools import lru_cache


def vp(x,p):
    if not x:return float('inf')
    x=abs(x);v=0
    while x%p==0:x//=p;v+=1
    return v

def g(N,r,p):
    if not r:return 0 if not N else float('inf')
    total=0;Q=N
    while Q:
        Q=max(0,(Q+r+p-1)//p-r)
        total+=Q
    return total

def H(n,r):
    if not r:return 0
    j=0
    while r*(2**(j+1)-1)<=n:j+=1
    return j*r+(n-r*(2**j-1))//2**j

def general(n,r,p):
    if not r:return n
    return min(n-N+g(N,r,p) for N in range(r,n+1))

def symmin(n,r):return n-2*H(n//2,r//2)

def rank(A,p):
    A=[[x%p for x in row] for row in A];n=len(A);r=0
    for j in range(n):
        i=next((i for i in range(r,n) if A[i][j]),None)
        if i is None:continue
        A[i],A[r]=A[r],A[i]
        inv=pow(A[r][j],-1,p)
        for i in range(r+1,n):
            c=A[i][j]*inv%p
            if c:A[i]=[(a-c*b)%p for a,b in zip(A[i],A[r])]
        r+=1
    return r

def permanent(A):
    n=len(A);D=[0]*(1<<n);D[0]=1
    for S in range((1<<n)-1):
        if D[S]:
            for j in range(n):
                if not S>>j&1:D[S|1<<j]+=D[S]*A[S.bit_count()][j]
    return D[-1]

def blocks(sizes,p,k,sym=False):
    sizes=list(sizes);n=(2 if sym else 1)*sum(sizes)+k;A=[[0]*n for _ in range(n)];t=0
    for h in sizes:
        if sym:
            for i in range(t,t+h):
                for j in range(t+h,t+2*h):A[i][j]=A[j][i]=1
            t+=2*h
        else:
            for i in range(t,t+h):
                for j in range(t,t+h):A[i][j]=1
            t+=h
    for i in range(t,n):A[i][i]=p
    return A

def greedy(n,r):
    if not r:return []
    j=0
    while r*(2**(j+1)-1)<=n:j+=1
    q=(n-r*(2**j-1))//2**j
    return [2**(j+1)-1]*q+[2**j-1]*(r-q)

@lru_cache(None)
def brute_g(N,r,p):
    if not r:return 0 if not N else float('inf')
    return min(vp(factorial(i),p)+brute_g(N-i,r-1,p) for i in range(N+1))

def optimal_counts(N,r,p):
    if not r:return []
    if not N:return [0]*r
    Q=max(0,(N+r+p-1)//p-r);t=N-p*Q
    base=optimal_counts(Q,r,p);out=[]
    for q in base:
        v=min(p-1,t);t-=v;out.append(p*q+v)
    assert t==0
    return out

def positive_counts(N,r,p):
    a=optimal_counts(N,r,p)
    while 0 in a:
        i=a.index(0);j=next(j for j,x in enumerate(a) if x>1)
        a[i]=1;a[j]-=1
    return a

def main():
    cases=con=0
    for p in (2,3,5,7,11):
        for n in range(0,51):
            for r in range(1,n+1):
                assert g(n,r,p)==brute_g(n,r,p)
                cases+=1
                N=min(range(r,n+1),key=lambda N:n-N+g(N,r,p));a=positive_counts(N,r,p)
                assert sum(a)==N and len(a)==r and min(a)>0
                assert n-N+sum(vp(factorial(x),p) for x in a)==general(n,r,p)
                if p==2:assert general(n,r,p)==n-H(n,r)
                con+=1
    print('factorial minimum and construction',cases,con)
    cnt=scnt=0;rng=Random(231220)
    for p in (2,3,5,7):
        for n in range(1,10):
            for r in range(n+1):
                if r:
                    N=min(range(r,n+1),key=lambda N:n-N+g(N,r,p));a=positive_counts(N,r,p)
                else:N=0;a=[]
                A=blocks(a,p,n-N)
                assert rank(A,p)==r and vp(permanent(A),p)==general(n,r,p)
                for _ in range(5):
                    # Start at prescribed parity rank and use elementary row/column additions.
                    B=[row[:] for row in A]
                    if n>1:
                        for _ in range(3*n):
                            i,j=rng.sample(range(n),2);z=rng.randrange(p)
                            if rng.randrange(2):B[i]=[x+z*y for x,y in zip(B[i],B[j])]
                            else:
                                for row in B:row[i]+=z*row[j]
                    B=[[x%p+p*rng.randint(-2,2) for x in row] for row in B]
                    assert rank(B,p)==r and vp(permanent(B),p)>=general(n,r,p)
                    cnt+=1
                if p==2 and r%2==0:
                    a=greedy(n//2,r//2);B=blocks(a,2,n-2*sum(a),True)
                    assert rank(B,2)==r and vp(permanent(B),2)==symmin(n,r)
                    for _ in range(5):
                        C=[row[:] for row in B]
                        if n>1:
                            for _ in range(3*n):
                                i,j=rng.sample(range(n),2)
                                C[i]=[x+y for x,y in zip(C[i],C[j])]
                                for row in C:row[i]+=row[j]
                        for i in range(n):
                            for j in range(i,n):C[i][j]=C[j][i]=C[i][j]%2+2*rng.randint(-2,2)
                        assert rank(C,2)==r and vp(permanent(C),2)>=symmin(n,r)
                        scnt+=1
    print('PASS',cnt,'general matrix checks,',scnt,'alternating symmetric checks')
if __name__=='__main__':main()
