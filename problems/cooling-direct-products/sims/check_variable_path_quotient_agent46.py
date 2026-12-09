"""Independent quotient-state cooling solver for complete/independent path fibers."""
from functools import lru_cache
from itertools import product
import random
H=(1,2,2,3)
D=(0,0,1,2)

def solve(cats):
    n=len(cats); cap=tuple(H[c] for c in cats); complete=tuple(c<=1 for c in cats)
    @lru_cache(None)
    def dp(s):
        if s==cap:return 0,0
        p=tuple(cap[i] if ((i and s[i-1]) or (i+1<n and s[i+1]) or (complete[i] and s[i])) else s[i] for i in range(n))
        if p==cap:return 1,0
        c=m=0
        for i in range(n):
            if p[i]<cap[i]:
                cc,mm=dp(p[:i]+(p[i]+1,)+p[i+1:]);c=max(c,cc+1);m=max(m,mm+1)
        return c,m
    ans=dp((0,)*n);return *ans,dp.cache_info().currsize

def predicted(cats):
    n=len(cats);h=[H[c] for c in cats];d=[D[c] for c in cats];s=[int(x>0) for x in d]
    if n==2 and max(d)==0:return 2,1
    if n<=3:return 2+int(max(d[i]+sum(h[j] for j in range(n) if abs(j-i)>1) for i in range(n))>=2),2
    e=(max(j-i+s[i]+s[j] for i in range(n) for j in range(i+1,n))+2)//2
    if e==2:return 3,2
    terminal=any(abs(j-i)+s[i]>=2*e-1 or any(a+b<=e and abs(j-i)>=2*e-a-b for a in range(1,2+s[i]) for b in range(1,3) if (b==1 and h[j]>=2) or (b==2 and d[j]>=2)) for i in range(n) for j in range(n) if i!=j)
    return e+int(terminal),e

def run():
    count=states=0
    def check(cats):
        nonlocal count,states
        c,m,t=solve(cats);assert (c,m)==predicted(cats),(cats,(c,m),predicted(cats));states+=t;count+=1
    for n in range(2,8):
        for cats in product(range(4),repeat=n):
            if cats<=cats[::-1]:check(cats)
        print(n,count,states,flush=True)
    rng=random.Random(24326)
    for _ in range(3000):
        n=rng.randrange(8,15);check(tuple(rng.randrange(4) for _ in range(n)))
    print('PASS',count,states,flush=True)
    for a in range(1,4):
        for b in range(a,4):
            x=(0,0,2,3)[a];y=(0,0,2,3)[b]
            for n in range(2,50):
                u=predicted(tuple(x if i%2==0 else y for i in range(n)));v=predicted(tuple(y if i%2==0 else x for i in range(n)))
                c=u[1]+v[1]+int(u[0]>u[1] or v[0]>v[1]);want=n+1 if a==b==1 else 4+int(b>=3) if n==2 else 5 if n==3 else n+2+int(b>=3) if a==1 else n+3 if n%2==0 else n+3+int(b>=3)
                assert c==want,(a,b,n,c,want)
    print('all alternating fiber types through n=49 PASS')
if __name__=='__main__':run()
