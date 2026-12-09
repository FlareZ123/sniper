"""Exact cooling via head-pivot and arm packing; independent graph oracle."""
from functools import lru_cache
from itertools import combinations_with_replacement

def pivot_cases(times):
    for hp in range(-1, 2 * max(times) + 2, 2):
        left=sorted(((hp-2*t+1)//2 for t in times if 2*t<hp),reverse=True)
        right=sorted(((2*t-hp+1)//2 for t in times if 2*t>hp),reverse=True)
        yield left,right,2
    for p in set(times):
        rest=list(times);rest.remove(p)
        left=sorted((p-t+1 for t in rest if t<=p),reverse=True)
        right=sorted((t-p+1 for t in rest if t>p),reverse=True)
        yield left,right,3
        if p in rest:yield left[:-1],right+[1],3

def cost(x,y,a,b,offset):
    if a and b:return x+y+min(x,y)+a+b-offset
    if a:return x+a-1
    if b:return y+b-1
    return 0

def packing(L,times):
    L=tuple(sorted(L,reverse=True));m=len(L)
    for left,right,offset in pivot_cases(times):
        l,r=len(left),len(right)
        @lru_cache(None)
        def search(mask,i,j):
            if i==l and j==r:return True
            x=left[i] if i<l else 0;y=right[j] if j<r else 0
            for k,lim in enumerate(L):
                if mask>>k&1:continue
                if k and L[k]==L[k-1] and not(mask>>(k-1)&1):continue
                for a in range(min(l-i,max(0,lim-x+1)),-1,-1):
                    for b in range(min(r-j,max(0,lim-y+1)),-1,-1):
                        if not(a or b):continue
                        if cost(x,y,a,b,offset)<=lim and search(mask|1<<k,i+a,j+b):return True
            return False
        if search(0,0,0):return True
    return False

def packing_time(L,times):
    L=tuple(sorted(L,reverse=True))
    for left,right,offset in pivot_cases(times):
        x=left+right;l=len(left);m=len(x);lm=(1<<l)-1
        req=[0]*(1<<m)
        for s in range(1,1<<m):
            a=s&lm;b=s^a
            xa=left[(a&-a).bit_length()-1] if a else 0
            yb=right[(b&-b).bit_length()-1-l] if b else 0
            req[s]=cost(xa,yb,a.bit_count(),b.bit_count(),offset)
        @lru_cache(None)
        def search(i,s):
            if not s:return True
            if i==len(L):return False
            a=s
            while True:
                if req[a]<=L[i] and search(i+1,s^a):return True
                if not a:break
                a=(a-1)&s
            return False
        if search(0,(1<<m)-1):return True
    return False

def cooling(L,solver=packing):
    lo,hi=0,sum(sorted(L)[-2:])
    while lo<hi:
        t=(lo+hi+1)//2
        if solver(L,tuple(range(t))):lo=t
        else:hi=t-1
    M=lo
    if M<1:return 1,0
    return M+int(solver(L,tuple(range(M))+(M-1,))),M

def oracle(L):
    n=1+sum(L);A=[1<<i for i in range(n)];v=1
    for l in L:
        u=0
        for _ in range(l):
            A[u]|=1<<v;A[v]|=1<<u;u=v;v+=1
    full=(1<<n)-1
    @lru_cache(None)
    def dp(S):
        if S==full:return 0,0
        p=S;a=S
        while a:
            bit=a&-a;a-=bit;p|=A[bit.bit_length()-1]
        if p==full:return 1,0
        left=full^p;best=0;man=0
        while left:
            bit=left&-left;left-=bit;c,e=dp(p|bit);best=max(best,1+c);man=max(man,1+e)
        return best,man
    return (*dp(0),dp.cache_info().currsize)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--max-vertices',type=int,default=19);p.add_argument('--max-arms',type=int,default=7)
    a=p.parse_args();tested=states=0
    for m in range(2,a.max_arms+1):
        for L in combinations_with_replacement(range(1,a.max_vertices-m+1),m):
            if 1+sum(L)>a.max_vertices:continue
            exp,man,s=oracle(L);actual=cooling(L);alt=cooling(L,packing_time)
            assert actual==alt==(exp,man),(L,actual,alt,exp,man)
            if len(set(L))==1:
                u=L[0];bound=2*(u+1)*(1-2**(-m/2))
                assert man<=bound+1e-8
                if m%2==0:assert man>=2*((u+1)*(2**(m//2)-1)//2**(m//2))
            tested+=1;states+=s
        print(m,tested,states,flush=True)
    print('PASS',tested,states)
