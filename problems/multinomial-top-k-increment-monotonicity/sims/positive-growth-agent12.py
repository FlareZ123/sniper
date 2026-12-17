#!/usr/bin/env python3
"""Finite exact replay for the positive-growth lemma and k=2,r=0 corollary."""
from math import factorial, prod

def compositions(t,n):
    if n==1:
        yield (t,)
    else:
        for i in range(t+1):
            for tail in compositions(t-i,n-1):
                yield (i,)+tail

def top(v,k):
    return sum(sorted(v,reverse=True)[:k])

def run(n,max_t=13,max_r=3):
    rates=[(1,)*n, (n,)+(1,)*(n-1), (2*n,)+(1,)*(n-1),
           (3,)+(2,)*(n-1), tuple(range(1,n+1)),
           (n+1,n)+(1,)*(n-2), (1,2)+(4,)*(n-2)]
    rates=list(dict.fromkeys(rates))
    fac=[factorial(i) for i in range(max_t+1)]
    powers=[[[w**j for j in range(max_t+1)] for w in ws] for ws in rates]
    prev=None
    count=literal_checks=growth_checks=ratio_checks=0
    for t in range(max_t+1):
        A={(i,k,r):0 for i in range(len(rates)) for k in range(2,n+1) for r in range(max_r+1)}
        for x in compositions(t,n):
            count+=1
            mult=fac[t]//prod(fac[j] for j in x)
            sx=sorted(x,reverse=True)
            masses=[mult*prod(pow_i[j][u] for j,u in enumerate(x)) for pow_i in powers]
            for k in range(2,n+1):
                z=sx[k-1]
                elig=tuple(j for j in range(n) if x[j]>=z)
                for r in range(max_r+1):
                    v=top((r+1,)+x,k)
                    hit=[]
                    for j in range(n):
                        y=list(x);y[j]+=1
                        delta=top((r,)+tuple(y),k)-v
                        if delta==1:hit.append(j)
                    assert tuple(hit)==(elig if z>=r+1 else ()),(n,t,k,r,x,hit)
                    literal_checks+=n
                    if not hit:continue
                    for i,ws in enumerate(rates):
                        A[i,k,r]+=masses[i]*sum(ws[j] for j in hit)
        if prev is not None:
            for (i,k,r),v in A.items():
                assert v>=max(rates[i])*prev[i,k,r],(n,t,rates[i],k,r)
                growth_checks+=1
            for i,ws in enumerate(rates):
                D=sum(w**t for w in ws) if t else 1
                D0=sum(w**(t-1) for w in ws) if t>1 else 1
                assert A[i,2,0]*D0>=prev[i,2,0]*D,(n,t,ws)
                ratio_checks+=1
        prev=A
    print(f'n={n}: {count} count profiles, {literal_checks} literal comparisons, {growth_checks} growth inequalities, {ratio_checks} zero-threshold ratios',flush=True)
    return count,literal_checks,growth_checks,ratio_checks

if __name__=='__main__':
    totals=tuple(map(sum,zip(*(run(n) for n in range(2,7)))))
    print('PASS total',totals)
