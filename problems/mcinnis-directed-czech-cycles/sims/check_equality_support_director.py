from functools import lru_cache
from math import gcd

def weights(total, count, bound, lo=1):
    if count == 0:
        if total == 0:
            yield ()
        return
    for w in range(lo, min(bound, total // count)+1):
        if total-w <= (count-1)*bound:
            for tail in weights(total-w, count-1, bound, w):
                yield (w,)+tail

def feasible(b,k,f,w):
    s=len(w)
    patterns=[tuple(j for j in range(s) if (mask>>j)&1)
              for mask in range(1,1<<s)
              if sum(w[j] for j in range(s) if (mask>>j)&1)==f]
    containing=[[P for P in patterns if j in P] for j in range(s)]
    @lru_cache(None)
    def dfs(n,c):
        if n==0: return all(x==0 for x in c)
        if not any(c) or max(c)>n or sum(x*y for x,y in zip(c,w))!=n*f:
            return False
        j=max(range(s),key=lambda j:c[j])
        forced={i for i in range(s) if c[i]==n}
        for P in containing[j]:
            if not forced.issubset(P) or any(c[i]==0 for i in P): continue
            z=list(c)
            for i in P: z[i]-=1
            if dfs(n-1,tuple(z)): return True
        return False
    return dfs(b,(k,)*s)

def prediction(b,k):
    q,r=divmod(b,k)
    if r==0: return q
    if 2*r==k: return q+2
    if 3*r==k or 3*r==2*k or (q>=2 and 4*r==k): return q+3
    return None

def main():
    cases=0; partitions=0
    for k in range(2,8):
        for b in range(k+1,3*k+1):
            q,r=divmod(b,k)
            for scale in (1,2,3):
                f=scale*k//gcd(b,k); h=b*f//k
                actual=None
                for s in range((b+k-1)//k,q+4):
                    for w in weights(h,s,f):
                        partitions+=1
                        if feasible(b,k,f,w):
                            actual=s; break
                    if actual is not None: break
                assert actual==prediction(b,k), (b,k,f,actual,prediction(b,k))
                cases+=1
    print(f'PASS {cases} equality profiles, {partitions} exact weight partitions; minimum support checked through floor(b/k)+3')
if __name__=='__main__': main()
