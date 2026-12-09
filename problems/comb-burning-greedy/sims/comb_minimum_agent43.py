"""Independent exact minimum-order search and greedy formula replay."""
from itertools import permutations
from functools import lru_cache

def greedy(n,T):
    assert T>=n
    outcomes=[]
    for s in range(n):
        caps=[T-abs(i-s) for i in range(n)]
        for r in range(T-2,-1,-1):
            caps[caps.index(min(caps))]+=2*r+1
        outcomes.append(min(caps))
    return max(outcomes)

def formula(n,T,s=None):
    """Best starting position if s is None, otherwise exact fixed-start capacity."""
    q,r=divmod(T-1,n)
    e=sorted(abs(i-s) for i in range(n)) if s is not None else None
    if q%2==0:
        d=e[n-r-1] if e is not None else (n-r)//2
        return T+((T-1)**2-r*r)//n-d
    if not r:return T+((T-1)**2-n*n)//n+1
    d=e[r-1] if e is not None else r//2
    return T+((T-1)**2-(n+r)**2)//n+4*r-d

def possible(n,m,T):
    assert m>T>=n
    full=(1<<(n*m))-1
    def interval(i,l,h):
        l=max(l,0);h=min(h,m-1)
        return ((1<<(h-l+1))-1)<<(i*m+l) if h>=l else 0
    def mask(r,i,d):
        ans=interval(i,d-r,d+r)
        for j in range(n):
            if i!=j: ans|=interval(j,0,r-d-abs(i-j))
        return ans
    balls=[tuple(set(mask(r,i,d) for i in range(n) for d in range(m))) for r in range(T)]
    leaf=[[mask(r,i,m-1-r) for r in range(T)] for i in range(n)]
    fullr=(1<<T)-1
    @lru_cache(None)
    def dfs(missing,rs):
        if not missing:return True
        if not rs:return False
        avail=[r for r in range(T) if rs>>r&1]
        if sum(max((b&missing).bit_count() for b in balls[r]) for r in avail)<missing.bit_count():return False
        bits=missing; best=None
        while bits:
            bit=bits&-bits; bits-=bit
            options=list(set((r,b&missing) for r in avail for b in balls[r] if b&bit))
            if best is None or len(options)<len(best):best=options
            if not best:return False
        for r,b in sorted(best,key=lambda x:-x[1].bit_count()):
            if dfs(missing&~b,rs^(1<<r)):return True
        return False
    cnt=0
    for a in permutations(range(T),n):
        if a>a[::-1]:continue
        covered=0;rs=fullr
        for i,r in enumerate(a):covered|=leaf[i][r];rs^=1<<r
        cnt+=1
        if dfs(full^covered,rs):return True,cnt,dfs.cache_info().currsize,a
    return False,cnt,dfs.cache_info().currsize,None

def main():
    for n in range(2,10):
        assert greedy(n,10)>=95//n
    for n in range(2,10):
        for T in range(n,10):
            assert formula(n,T)==greedy(n,T)>=T
    for T in range(2,11):assert greedy(2,T)==T*T//2
    cases=[]
    assignments=0
    for n in range(3,10):
        for T in range(n,10):
            g=greedy(n,T)
            u=T*T+(n-2)*T+1
            if (n==3 and T>=4) or (n==4 and T>=7):u-=n*n//4
            ub=min(95//n,u//n)
            if ub<=g or g+1<n:continue
            m=g+1
            assert m>T,(n,m,T)
            ans=possible(n,m,T)
            print(n,m,T,ans,flush=True)
            assert not ans[0]
            assignments+=ans[1]
            cases.append((n,m,T))
    assert len(cases)==18, cases
    assert assignments==424407,assignments
    comparisons=0
    for n in range(2,31):
        for T in range(n,n+4*n):
            for s in range(n):
                caps=[T-abs(i-s) for i in range(n)]
                for r in range(T-2,-1,-1):caps[caps.index(min(caps))]+=2*r+1
                assert min(caps)==formula(n,T,s)
                assert formula(n,T)>=min(caps)
                comparisons+=1
            assert formula(n,T)==formula(n,T,(n-1)//2)
    for n in range(2,101):
        D=n*n//4
        base=32*n*n+1
        gaps=[]
        for T in range(base,base+2*n):
            M=T+((T-1)**2-D)//n
            gaps.append(M-formula(n,T))
        assert max(gaps)==n-1-(D+n-1)//n
        assert min(gaps)>=0
    print('Exact exclusions:',len(cases),'reflected assignments:',assignments,
          'fixed-start formula comparisons:',comparisons,flush=True)

if __name__=='__main__':main()
