from itertools import combinations
from math import factorial, prod
from random import Random

def rank2(A):
    a=[sum((x&1)<<j for j,x in enumerate(row)) for row in A]
    r=0
    for j in range(len(A)):
        k=next((k for k in range(r,len(a)) if a[k]>>j&1),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        for k in range(r+1,len(a)):
            if a[k]>>j&1:a[k]^=a[r]
        r+=1
    return r

def permanent(A):
    n=len(A); dp=[0]*(1<<n); dp[0]=1
    for S in range((1<<n)-1):
        if not dp[S]:continue
        i=S.bit_count()
        for j in range(n):
            if not S>>j&1:dp[S|1<<j]+=dp[S]*A[i][j]
    return dp[-1]

def val(x):
    return (abs(x)&-abs(x)).bit_length()-1 if x else float('inf')

def symp(types,r):
    return [[sum(((a>>j&1)*(b>>(j^1)&1)) for j in range(r))%2 for b in types] for a in types]

def mp(a,b,c):
    t=[0]*a+[1]*b+[2]*c
    return [[int(x!=y) for y in t] for x in t]

def flow(a,b,c):
    p=0
    for x in range(a+1):
        z=x+c-b;y=a-z
        f=(x,a-x,y,b-y,z,c-z)
        if min(f)>=0:p+=(factorial(a)*factorial(b)*factorial(c))**2//prod(factorial(i) for i in f)
    return p

def lower(n,r):
    a,s=divmod(n-r,4)
    return 2*a+s

def rankbound(n,r):
    return max(0,max(((2**j-1)*n-((j-1)*2**j+1)*r+2**j-1)//2**j for j in range(1,max(2,n.bit_length()+2))))

def leading_four(U,r):
    n=len(U);d=n-r
    assert d%4==0
    a=d//4
    # Coefficient in F2[x] using only exponents <=3.
    D={(0,)*r}
    for row in U:
        E=set()
        for e in D:
            for i,v in enumerate(row):
                if v and e[i]<3:
                    f=e[:i]+(e[i]+1,)+e[i+1:]
                    if f in E:E.remove(f)
                    else:E.add(f)
        D=E
    return sum(all(e[2*i]==e[2*i+1] and e[2*i] in (1,3) for i in range(r//2)) and e.count(3)==2*a for e in D)%2

def main():
    for sizes,want in [((1,1,1),2),((1,1,2),4),((1,2,3),36),((1,3,3),216)]:
        A=mp(*sizes); assert rank2(A)==2 and permanent(A)==flow(*sizes)==want
    for n in (5,8,9):
        values=[]
        for a in range(n//3+1):
            for b in range(a,(n-a)//2+1):
                c=n-a-b
                if c>n//2:continue
                A=mp(a,b,c); p=permanent(A); assert p==flow(a,b,c) and rank2(A)==2
                values.append((a,b,c,p,val(p)))
        print(n,values)
        assert min(t[-1] for t in values)>lower(n,2)
    types=[15,6,6,13,11,8,10,7,6,14,7,3,13,9,7]
    A=symp(types,4);p=permanent(A)
    assert rank2(A)==4 and val(p)==7
    print('15-vertex witness',p, 'rank',rank2(A),'v2',val(p))
    rng=Random(231217);cnt=lead=one=0
    for n in range(1,11):
        for r in range(0,n+1,2):
            for trial in range(30):
                types=[1<<i for i in range(r)]+[rng.randrange(1<<r) for _ in range(n-r)]
                rng.shuffle(types);A=symp(types,r)
                B=[[x for x in row] for row in A]
                for i in range(n):
                    for j in range(i,n):
                        B[i][j]=B[j][i]=A[i][j]+2*rng.randint(-2,2)
                assert rank2(B)==r
                p=permanent(B);l=lower(n,r)
                assert val(p)>=max(l,rankbound(n,r))
                if r<2*((n-r)//4): assert val(p)>l
                cnt+=1
                if (n-r)%4==0:
                    U=[[(t>>j)&1 for j in range(r)] for t in types]
                    assert (p//(1<<l))%2==leading_four(U,r);lead+=1
                elif (n-r)%4==1:
                    U=[[(t>>j)&1 for j in range(r)] for t in types]
                    c=[B[i][i]//2-sum(U[i][j]*U[i][j+1] for j in range(0,r,2)) for i in range(n)]
                    assert (p//(1<<l))%2==sum(c[i]*leading_four(U[:i]+U[i+1:],r) for i in range(n))%2;one+=1
    print('PASS',cnt,'rank/valuation checks,',lead,'parity-only leading checks,',one,'half-diagonal leading checks')
if __name__=='__main__':main()
