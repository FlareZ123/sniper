from functools import lru_cache

@lru_cache(None)
def partitions(e,a,b):
    if a==0:return ((),) if e==0 else ()
    return tuple((x,)+p for x in range(max(1,(e+a-1)//a),min(b,e-a+1)+1)
                 for p in partitions(e-x,a-1,x))

@lru_cache(None)
def major(a,b,e):
    if not a+b-1<=e<=a*b:return None
    best=-1
    for x in partitions(e,a,b):
        f=[min(sum(min(k,t) for t in x),e-b+k) for k in range(b+1)]
        y=[f[k+1]-f[k] for k in range(b)]
        assert f[0]==0 and y[0]==a and sum(y)==e
        assert all(y[i]>=y[i+1]>=1 for i in range(b-1))
        best=max(best,sum(t*t for t in x)+sum(t*t for t in y))
    return best

@lru_cache(None)
def q(a,b,e):
    if e<0 or e>a*b:return -10**9
    if not a or not b:return 0
    return max(q(a,b-1,e),b*(b+1)+2*(e-b)+q(a-1,b,e-b))

def original(a,b,e):
    z=e-a-b+1
    return a*a+b*b+a+b-2+4*z+q(a-1,b-1,z)

@lru_cache(None)
def pack(m,n,r):
    t=m-2
    types=[]
    for a in range(1,m):
        for b in range(1,m-a):
            es=[e for e in range(a+b-1,min(a*b,t)+1)
                if (m+n)*e-original(a,b,e)<r]
            if es:types.append((a,b,max(es)))
    dp=[[0]*(n+1) for _ in range(m+1)]
    for i in range(1,m+1):
        for j in range(1,n+1):
            dp[i][j]=max(dp[i-1][j],dp[i][j-1],
                         max((dp[i-a][j-b]+e for a,b,e in types
                              if a<=i and b<=j),default=0))
    return dp[m][n]

def sn(m,n):
    lo,hi=m+n-2,(m-1)*n
    while lo<hi:
        r=(lo+hi+1)//2
        if r+pack(m,n,r)<=m*n:lo=r
        else:hi=r-1
    return lo

def closed(m,n):
    t=m-2;h=t//2;b=t-h;L=2*h*(b-1)
    U=max(min((m-j)*t,n+j*h) for j in range(m))
    if 2*n>=m*t and (n>=(m-1)*t or 2*n>=U+t+L):
        return min((m-1)*n,m*n-U)
    return None

def brute(m,n):
    N=m*n;d=m+n-2;g=(m-1)*n;t=m-2
    adj=[sum(1<<j for j in range(N) if i!=j and
             (i//n==j//n or i%n==j%n)) for i in range(N)]
    cuts=[0]*(1<<N);minbad={}
    for S in range(1,1<<N):
        v=S&-S;R=S^v
        cuts[S]=cuts[R]+d-2*(R&adj[v.bit_length()-1]).bit_count()
        s=S.bit_count()
        if m-1<=s<=N//2:assert cuts[S]>=g
        if s<=N//2 and cuts[S]<g:
            T=S
            while T:
                minbad[T]=min(minbad.get(T,g),cuts[S]);T=(T-1)&S
    cap=[0]*(1<<N);by_cut=[0]*(g+1)
    for S in range(1,1<<N):
        C=front=S&-S
        while front:
            v=front&-front;front^=v
            new=adj[v.bit_length()-1]&S&~C
            C|=new;front|=new
        x=minbad.get(C,g)
        if C.bit_count()<=t:assert x==min(cuts[C],g)
        cap[S]=max(x,cap[S^C]);by_cut[cap[S]]=max(by_cut[cap[S]],S.bit_count())
    z=0;result=[]
    for r in range(1,g+1):
        z=max(z,by_cut[r-1])
        if r>=d:
            assert z==pack(m,n,r),(m,n,r,z,pack(m,n,r))
            result.append((r,z))
    return len(result),max(r for r,p in result if r+p<=N)

if __name__=='__main__':
    count=0
    for e in range(1,31):
        for a in range(1,e+1):
            for b in range(1,e-a+2):
                if e<=a*b:
                    assert major(a,b,e)==original(a,b,e),(a,b,e)
                    count+=1
    print('majorization vs original',count)
    count=0
    for m in range(4,13):
        for n in range(m,m*(m-2)+2):
            v=closed(m,n)
            if v is not None:
                assert v==sn(m,n),(m,n,v,sn(m,n))
                count+=1
    print('closed formula comparisons',count)
    count=0
    for m,n in [(2,n) for n in range(2,7)]+[(3,n) for n in range(3,7)]+[(4,4),(4,5)]:
        k,v=brute(m,n);count+=k
        print('direct all-subset enumeration',m,n,k,v)
    print('direct threshold comparisons',count)
