"""Lazy strict-partition/hook-tail exact maximum scan for one-branch candidates."""
from functools import lru_cache
from math import factorial, prod

@lru_cache(None)
def path(d):
    m=d*(d+1)//2
    return factorial(m)//prod(a+b-1 for a in range(1,d+1) for b in range(a,d+1))

def upper(d,j,k):
    m=d*(d+1)//2
    return factorial(m+j*k)*path(d)//(factorial(m)*factorial(j)**k)

def count(d,j,k):
    assert 1<=j<=d and k>=0
    if k==0:return path(d)
    p=j-1; full=(1<<d)-1
    N=d*(d+1)//2+j*k
    fact=[factorial(i) for i in range(N+1)]
    @lru_cache(None)
    def data(mask):
        a=0;s=mask
        for r in range(1,p+1):
            v=s.bit_length()
            if not v or r+v-1<p:break
            a+=1;s^=1<<(v-1)
        if a==p:a=j
        trans=[]
        if not mask&1:trans.append(mask|1)
        moves=mask&~(mask>>1)&(full>>1)
        while moves:
            bit=moves&-moves;moves^=bit;trans.append(mask^(3*bit))
        return a,trans
    @lru_cache(None)
    def tail(mask):
        rem=[a for a in range(d,0,-1) if not mask>>(a-1)&1]
        m=sum(rem);num=fact[m];den=1
        for i,a in enumerate(rem):
            den*=fact[a]
            for b in rem[i+1:]:num*=a-b;den*=a+b
        assert num%den==0
        return m,num//den
    @lru_cache(None)
    def dp(mask,counts):
        a,trans=data(mask)
        if a==j or counts[-1]==k:
            m,e=tail(mask);r=sum(c*(j-i) for i,c in enumerate(counts))
            den=fact[m]
            for i,c in enumerate(counts):den*=fact[j-i]**c
            num=fact[m+r]*e
            assert num%den==0
            return num//den
        ans=sum(dp(nm,counts) for nm in trans)
        for i in range(a):
            if counts[i]:
                c=list(counts);c[i]-=1;c[i+1]+=1
                ans+=counts[i]*dp(mask,tuple(c))
        return ans
    ans=dp(0,(k,)+(0,)*j)
    return ans

def scan(n):
    best=0; winners=[]; exact=excluded=0
    candidates=[]
    for d in range(1,n):
        k=n-d-1
        for j in (range(1,d+1) if k else (d,)):
            candidates.append((upper(d,j,k),d,j,k))
    for ub,d,j,k in sorted(candidates,reverse=True):
        if ub<best:
            excluded+=1;continue
        e=count(d,j,k);exact+=1
        if e>best:best,winners=e,[(d,j,k)]
        elif e==best:winners.append((d,j,k))
    return best,winners,exact,excluded

if __name__=='__main__':
    import sys,time
    from caterpillar import count as naive
    for d in range(1,7):
        for j in range(1,d+1):
            for k in range(4):
                p=(1,)*(j-1)+(k+1,)+(1,)*(d-j)
                assert count(d,j,k)==naive(p),(d,j,k)
    print('crosscheck passed',flush=True)
    start=int(sys.argv[1]) if len(sys.argv)>1 else 13
    stop=int(sys.argv[2]) if len(sys.argv)>2 else start
    for n in range(start,stop+1):
        t=time.monotonic(); b,w,a,c=scan(n)
        print(n,b,w,'exact',a,'excluded',c,'sec',round(time.monotonic()-t,3),flush=True)
