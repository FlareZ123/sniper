from functools import lru_cache
from itertools import combinations

def cooling(n,cyclic,h,edges):
    E={tuple(sorted(e)) for e in edges}; N=[]
    for i in range(n):
        for a in range(h):
            mask=0
            for j in range(n):
                for b in range(h):
                    if (i==j and (a==b or tuple(sorted((a,b))) in E)) or (i!=j and (abs(i-j)==1 or (cyclic and abs(i-j)==n-1))):
                        mask |= 1<<(j*h+b)
            N.append(mask)
    full=(1<<(n*h))-1
    @lru_cache(None)
    def dp(S):
        if S==full:return 0
        p=S; a=S
        while a:
            bit=a&-a;a-=bit;p|=N[bit.bit_length()-1]
        if p==full:return 1
        left=full^p;best=0
        while left:
            bit=left&-left;left-=bit;best=max(best,dp(p|bit))
        return 1+best
    return dp(0),dp.cache_info().currsize

def formula(n,cyclic,h,edges):
    D=max((h-1-sum(a in e for e in edges) for a in range(h)),default=0)
    if h==1:return (n+4)//3 if cyclic else (n+2)//2
    if D==0:return (n+2)//3+1 if cyclic else (n+1)//2+1
    if (cyclic and n==3) or (not cyclic and n==2):return 2+(D>=2)
    if (cyclic and n in (4,5)) or (not cyclic and n==3):return 3
    if cyclic:
        e=(n+4)//3
        return e+(n%3!=2 or D>=2)
    e=(n+3)//2
    return e+(n%2==0 or D>=2)

if __name__=='__main__':
    checks=0;states=0
    for cyclic in (False,True):
        for n in range(3 if cyclic else 2,12):
            for h in range(1,5):
                pairs=list(combinations(range(h),2))
                for m in range(1<<len(pairs)):
                    edges=[e for i,e in enumerate(pairs) if m>>i&1]
                    v,s=cooling(n,cyclic,h,edges); w=formula(n,cyclic,h,edges)
                    assert v==w,(n,cyclic,h,edges,v,w)
                    checks+=1;states+=s
            print('cycle' if cyclic else 'path',n,checks,states,flush=True)
    print('PASS',checks,states)
