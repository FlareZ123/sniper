"""Leading-coefficient and low-input valuation checks using pinned block generators."""
from collections import Counter
from itertools import product
import check_scalar_carry_chains8 as base

def vp(x,p):
    n=0
    assert x>0
    while x%p==0:x//=p;n+=1
    return n

def ev(coeff,x):
    ans=0
    for a in reversed(coeff): ans=ans*x+a
    return ans

def check(p,d,T,M,c,N,z,outputs):
    q=len(T[0]); n=2**d; roots=[]
    for a in range(2):
        rt=[]
        for w in product(range(p),repeat=q):
            t=[sum(x*y for x,y in zip(row,w))%p for row in T]
            plus=[(c[i]*a+sum(x*y for x,y in zip(M[i],w)))%p for i in range(d)]
            minus=[(z[i]*a+sum(x*y for x,y in zip(N[i],w)))%p for i in range(d)]
            if all(not(plus[i] if t[i] else minus[i]) for i in range(d)):
                rt.append((w,sum((1<<i) for i,x in enumerate(t) if x)))
        roots.append(rt)
    B,A=map(lambda a:base.coeffs(a,n),roots)
    F=base.polydiff(A,B);K=next(i for i,x in enumerate(F) if x)
    a=F[K];m=base.rank(M,p,q)
    assert 2-p<=a<=p and a!=0
    assert K<=2**d and (m==d or K<2**(m+1))
    delta=int(a==p)
    stats=Counter(blocks=1,critical_leading=delta)
    for u in (1,2,3,d+1,2*d+2):
        v=vp(ev(F,p**u),p)
        stats['valuations']+=1
        if u>1 or a!=p:
            assert v==u*K+delta,(p,d,M,c,N,z,K,a,u,v)
            stats['exact_noncritical']+=1
        else:
            stats['unit_critical']+=1
            stats['unit_critical_excess_gt1']+=int(v>K+1)
            stats['unit_critical_excess_gt_rank_ceiling']+=int(v>2**(m+1))
    return stats

def forward(p,d,M,c,outputs):
    return check(p,d,[[int(i==j) for j in range(d)] for i in range(d)],M,c,[[0]*d for i in range(d)],[0]*d,outputs)

if __name__=='__main__':
    base.check=forward
    base.check_general=check
    base.main()
    base.general_main()
