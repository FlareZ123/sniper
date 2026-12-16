"""Independent exact small-profile unit-slack hypergraph diagnostic.

Enumerates positive integer weight partitions and literal incidence patterns.
The proof, not this finite range, establishes the all-size result.
"""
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
    ordinary=[]
    exceptional=[]
    for mask in range(1,1<<s):
        P=tuple(j for j in range(s) if (mask>>j)&1)
        z=sum(w[j] for j in P)
        if z==f: ordinary.append(P)
        elif z==f+1: exceptional.append(P)
    if not exceptional or not ordinary:
        return False
    containing=[[P for P in ordinary if j in P] for j in range(s)]
    @lru_cache(None)
    def dfs(n,c):
        if n==0:
            return all(x==0 for x in c)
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
    for P in exceptional:
        c=tuple(k-(j in P) for j in range(s))
        if dfs(b-1,c):
            return True
    return False


def prediction(k,r,q,f):
    if f==1:
        return q+1
    if (k==2 and r==1 and f%2==1) or (k==2*r+1 and f==2):
        return q+2
    return None


def main():
    cases=0; partitions=0
    for k in range(2,9):
        for q in (1,2):
            for r in range(1,k):
                if gcd(k,r)!=1: continue
                b=q*k+r
                f0=next(f for f in range(1,k) if (r*f+1)%k==0)
                for f in (f0,f0+k,f0+2*k):
                    h=(b*f+1)//k
                    actual=None
                    for s in range(q+1,q+3):
                        for w in weights(h,s,f):
                            partitions+=1
                            if feasible(b,k,f,w):
                                actual=s; break
                        if actual is not None: break
                    assert actual==prediction(k,r,q,f), (b,k,f,actual,prediction(k,r,q,f))
                    cases+=1
    print(f'PASS {cases} unit-slack profiles, {partitions} exact weight partitions; support checked through q+2')


if __name__=='__main__': main()
