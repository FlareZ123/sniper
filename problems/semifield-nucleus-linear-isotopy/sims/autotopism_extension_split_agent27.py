from math import gcd
from itertools import combinations

def divisors(n):
    a=[]
    i=1
    while i*i<=n:
        if n%i==0:
            a.append(i)
            if i*i!=n:a.append(n//i)
        i+=1
    return sorted(a)

def det(A):
    n=len(A)
    if n==1:return A[0][0]
    return sum((-1)**i*A[0][i]*det([r[:i]+r[i+1:] for r in A[1:]]) for i in range(n))

def index(cols):
    ans=0
    for cc in combinations(cols,4):
        ans=gcd(ans,det([list(r) for r in zip(*cc)]))
    return ans

def check(p,k,m,t,d):
    s=p**k;v=s*s+s+1;Q=s**m-1
    o=next(j for j in range(1,3*k+1) if pow(p,j,d)==1)
    q=p**o; v0=gcd(v,q-1);g=gcd(m,v0);D0=Q*v;B=v//d
    expected=g*D0 if (v0//g)%d==0 else 0
    if m%3:
        W=s**(3*m)-1;D=W//Q
        r=next(r for r in range(0,3*m,3) if r%m==t)
        S=s**r
        a=gcd((q-1)*(S-1),D)
        count=a*Q if ((q-1)*B)%a==0 else 0
        if D<=100000:
            assert count==Q*sum((q-1)*(B+(S-1)*x)%D==0 for x in range(D))
    else:
        S=pow(s,t,Q);L=[[-1,-S],[S,-S-1]]; b=[-B,-B]
        M=[[sum(L[i][h]*L[h][j] for h in range(2)) for j in range(2)] for i in range(2)]+[[(q-1)*x for x in row] for row in L]
        z=[-sum(L[i][j]*b[j] for j in range(2)) for i in range(2)]+[-(q-1)*x for x in b]
        cols=[list(c) for c in zip(*M)]+[[Q*int(i==j) for i in range(4)] for j in range(4)]
        a=index(cols)
        assert a%Q**2==0
        count=a//Q if index(cols+[z])==a else 0
        if Q<=350:
            seen=set();n=0
            for y in range(Q):
                for z0 in range(Q):
                    u=(-B-y-S*z0)%Q; w=(-B+S*y-(S+1)*z0)%Q
                    if (-u-S*w)%Q==0 and (S*u-(S+1)*w)%Q==0 and (q-1)*u%Q==0 and (q-1)*w%Q==0:
                        seen.add((u,w));n+=1
            assert count==Q*n
            assert len(seen)==(g if expected else 0)
    assert count==expected,(p,k,m,t,d,count,expected)
    return bool(count)

if __name__=='__main__':
    n=split=0
    for p,k in [(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(7,1),(7,2),(11,1),(13,1),(17,1),(19,1),(23,1),(31,1)]:
        s=p**k
        for m in [3,5,7,9,11,13,15,19,21,27,57,91]:
            for t in sorted({1, m-1, next(t for t in range(2,m) if gcd(t,m)==1)}):
                for d in divisors(s*s+s+1)[1:]:
                    split+=check(p,k,m,t,d);n+=1
    print(f'{n} parameter cases: {split} split, {n-split} nonsplit; congruence counts agree')
    for p,k,m,d in [(3,1,3,13),(7,1,3,3),(7,1,3,57),(3,2,3,91),(3,2,7,91),(3,1,13,13)]:
        print(p,k,m,d,check(p,k,m,1,d))
