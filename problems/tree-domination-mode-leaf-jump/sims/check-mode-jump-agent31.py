from math import comb
from fractions import Fraction as F

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):z[i+j]+=a*b
    return z

def power(p,m):
    out=[1]
    for _ in range(m):out=mul(out,p)
    return out

def formulas(t,m):
    p=[comb(t+1,k)+(k==t-1)+(k==t) for k in range(t+2)]
    q=[comb(t+1,k)+(k==t) for k in range(t+2)]
    p=power(p,m);q=power(q,m);b=power([comb(t,k) for k in range(t+1)],m)
    n=(t+1)*m
    old=[0]*(n+2);new=[0]*(n+3)
    for k in range(n+1):
        old[k+1]+=p[k];old[k]+=q[k]
        new[k+1]+=p[k]+q[k];new[k+2]+=p[k]
    for k,v in enumerate(b):old[k]-=v
    return [0]*m+old,[0]*m+new

def brute(t,m,extra):
    n=1+m*(t+2)+extra; adj=[1<<i for i in range(n)]
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    for i in range(m):
        v=1+i*(t+2);w=v+1;edge(0,v);edge(v,w)
        for u in range(w+1,w+t+1):edge(w,u)
    if extra:edge(0,n-1)
    d=[0]*(n+1)
    for mask in range(1<<n):
        if all(mask&x for x in adj):d[mask.bit_count()]+=1
    return d

def unimodal(a):
    mx=max(a);i=a.index(mx)
    return all(a[k]<=a[k+1] for k in range(i)) and all(a[k]>=a[k+1] for k in range(i,len(a)-1))

def check():
    count=0
    for t in range(1,6):
        for m in range(1,4):
            if 1+m*(t+2)+1>20:continue
            for extra,a in enumerate(formulas(t,m)):
                assert brute(t,m,extra)==a,(t,m,extra)
                count+=1
    print('exact graph/formula comparisons',count)
    for n in range(3,257):
        p=[comb(n,k)+(k==n-1) for k in range(n+1)]
        assert all(p[k]**2>=p[k-1]*p[k+1] for k in range(1,n))
    print('254 binomial perturbation log-concavity checks')
    # The manuscript proves these bounds are uniform for t >= 128.
    t=128;m=1<<t;N=(t+1)*m;H=16*t*t;J=8*t
    assert F(4*H*H,N)<F(1,2)
    assert F(16*H*H,N)<F(1,18)
    assert F(H,N)<F(1,16)
    assert F(8*H*H,N)<F(1,2)
    E=F(60*H**3,N)+F(N*(N+1)+16*(t+1),1<<J)
    B=F(N*(N+1),1<<J) # majorizes N(N+1)2^(-m), since m>=J
    assert 3*E+B<F(1,100)
    assert F(N*(N+1),1<<(J-1))+B<F(1,100)
    assert 1<<J>N
    assert F(t-1,48)+F(1,2)-F(102,100)>2
    print('t=128 rational bounds pass; N =',N,'; graph order =',1+m*(t+2)+1)
    for t in range(2,7):
        m=1<<t;a,b=formulas(t,m)
        ma=[i for i,v in enumerate(a) if v==max(a)];mb=[i for i,v in enumerate(b) if v==max(b)]
        assert unimodal(a) and unimodal(b)
        print('small replay',t,m,ma,mb)
if __name__=='__main__':check()
