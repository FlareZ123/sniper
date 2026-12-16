from math import gcd,isqrt

def floor_sum(n,m,a,b):
    z=0
    while True:
        q,a=divmod(a,m);z+=q*n*(n-1)//2
        q,b=divmod(b,m);z+=q*n
        q,b=divmod(a*n+b,m)
        if q==0:return z
        n,m,a=q,a,m

def first_shifts(N,a,L):
    assert gcd(N,a)==1 and 2<=L<N
    u=pow(a,-1,N);K=L-1
    baseline=floor_sum(K,N,u,u)
    def below(T):
        return K-(floor_sum(K,N,u,u+N-T)-baseline)
    def kth(k):
        lo,hi=0,N-1
        while lo<hi:
            mid=(lo+hi)//2
            if below(mid+1)>=k:hi=mid
            else:lo=mid+1
        return lo
    return a*kth(1)%N,a*kth(K)%N

def predict(n,r,s):
    D=r+s;H=(n+1-D)//2;L=D-H;g=gcd(r,s)
    assert n%4==1 and 0<r<s and r%2==s%2==0 and s<=H<=D
    if g!=2:return None
    if L<2:return 3-L
    alpha,beta=first_shifts(D//2,r//2,L)
    mu=min(alpha,beta);h=L//2
    return 1+abs(mu-h)+abs(mu-(L-h))

def first_shifts_general(N,a,L):
    assert gcd(N,a)==1 and 2<=L<N
    alpha=beta=None
    for j in range(1,N):
        x=j*a%N
        if alpha is None and 0<x<L:alpha=x
        if beta is None and 0<N-x<L:beta=N-x
        if alpha is not None and beta is not None:return alpha,beta
    raise AssertionError('missing return')

def direct(n,r,s):
    m=(n-1)//2;t=(r+s)//2;p=list(range(m+1));M=0
    def rt(x):
        while p[x]!=x:p[x]=p[p[x]];x=p[x]
        return x
    def edge(i,j):
        nonlocal M
        if (i+(i>=t)-j-(j>=t))%2==0:
            p[rt(i)]=rt(j);M+=1
    for d in (r,s,r+s):
        for i in range(m-d+1):edge(i,i+d)
        for i in range(1,(d+1)//2):edge(i,d-i)
        for i in range(n-d-m,(n-d+1)//2):edge(i,n-d-i)
    assert M==m-1
    return len({rt(x) for x in range(m+1)})-1

def primal(n,r,s):
    m=(n-1)//2;t=(r+s)//2;half=s*pow(2,-1,n)%n
    def color(x):
        u=(x-half)%n;f=min(u,n-u)
        return (f+(f>=t))%2
    adj=[[] for _ in range(n)]
    for h in (0,r,r+s):
        for v in range(n):
            w=(h-v)%n
            if v>=w:continue
            x,y=(v,w) if h==0 else ((-v,-w) if h==r else (v-r,w-r))
            if color(x)!=color(y):adj[v].append(w);adj[w].append(v)
    assert all(len(e)==2 for e in adj)
    seen=set();cycles=0
    for v in range(n):
        if v in seen:continue
        cycles+=1;stack=[v];seen.add(v)
        while stack:
            for w in adj[stack.pop()]:
                if w not in seen:seen.add(w);stack.append(w)
    return cycles

if __name__=='__main__':
    cnt=bad=0;examples={}
    for r in range(2,70,2):
        for s in range(r+2,130,2):
            D=r+s
            for L in range(r+1):
                n=3*D-2*L-1
                if n%4!=1 or gcd(n,gcd(r,s))!=1:continue
                v=direct(n,r,s);q=predict(n,r,s)
                if q is None:assert v>1;bad+=1
                else:assert v==q,(n,r,s,L,q,v);cnt+=1
                if v==1 and L not in (2,r):examples.setdefault(L,(n,r,s))
    print('PASS',cnt,'exact cycle counts and',bad,'nonunit-gcd obstructions')
    for N in range(3,60):
        for a in range(1,N):
            if gcd(N,a)>1:continue
            for L in range(2,N):
                assert first_shifts(N,a,L)==first_shifts_general(N,a,L)
    print('PASS first-shift arithmetic against direct scan for all N<60')
    print('interior successes', sorted(examples.items())[:12])
    from random import Random
    rng=Random(37)
    primalcnt=0
    for _ in range(1000):
        r=2*rng.randrange(1,100);s=r+2*rng.randrange(1,100);D=r+s
        L=rng.randrange(r+1);n=3*D-2*L-1
        if n%4!=1 or gcd(n,gcd(r,s))!=1:continue
        assert direct(n,r,s)==primal(n,r,s)
        primalcnt+=1
    print('PASS independent primal diagnostics:',primalcnt,'connected parameter draws')
    p=1997;r=6;s=(p-5)//3
    assert p==r+3*s-1 and all(p%d for d in range(2,isqrt(p)+1))
    assert predict(p,r,s)==primal(p,r,s)==1
    b=(r+s)*pow(r,-1,p)%p
    inv=pow(b,-1,p);inv2=pow((1-b)%p,-1,p)
    orbit={b,p+1-b,inv,p+1-inv,inv2,p+1-inv2}
    assert orbit=={155,403,555,1443,1595,1843} and all(x%2 for x in orbit)
    print('PASS prime 1997 all-odd orbit, direct primal cycle')
