"""Exact certificate for the finite arithmetic steps in the two-pair exclusion.
No floating point, external packages, or polynomial factorization.
"""
from math import gcd
from collections import Counter


def mul(a,b):
    m=len(a); c=[0]*m
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[(i+j)%m]+=x*y
    return c


def ramanujan(m,t):
    # Sum exp(2*pi*i*k*t/m) over k coprime to m, via Mobius inversion.
    def mu(n):
        s=1; p=2
        while p*p<=n:
            if n%p==0:
                n//=p; s=-s
                if n%p==0:return 0
            p+=1
        return -s if n>1 else s
    return sum(d*mu(m//d) for d in range(1,m+1) if m%d==0 and t%d==0)


def house_check():
    expected={(6,1,1),(6,1,5),(6,5,1),(6,5,5)}
    survivors=set(); stages=Counter(); trials=0
    for m in (6,10,14,15,30):
        traces=[ramanujan(m,t) for t in range(m)]
        phi=traces[0]
        for a in range(1,m):
            for b in range(1,m):
                if gcd(gcd(a,b),m)!=1 or 2*(a-b)%m==0 and a!=b:continue
                trials+=1
                q=[0]*m;q[0]=2;q[a]-=1;q[b]-=1
                h=mul(q,[q[-i%m] for i in range(m)])
                p=[1]+[0]*(m-1)
                for k in range(1,21):
                    p=mul(p,h)
                    if sum(x*y for x,y in zip(p,traces))>phi*4**k:
                        stages[k]+=1; break
                else:survivors.add((m,a,b))
    assert survivors==expected,(survivors-expected,expected-survivors)
    print('house: trials',trials,'exclusions by moment',sorted(stages.items()),'survivors',sorted(survivors))


def exact_root_count(a,c,b):
    L=b+a+c; n=2*L
    # phi(d)>=sqrt(d/2), so d<=2*n*n. Count exact phases at primitive d.
    total=0; mults=[]
    for d in range(1,2*n*n+1):
        A,C,W=a%d,c%d,L%d
        if A==0 or C==0:
            if A==0 and (W==C or (W+C)%d==0) or C==0 and (W==A or (W+A)%d==0):
                # Double exactly when the other phase is real.
                mult=2 if 2*A%d==0 and 2*C%d==0 else 1
            else:continue
        elif 2*(A-C)%d==0 and A!=C and 2*W%d==0 and W!=0:mult=1
        elif d%6==0 and A in (d//6,5*d//6) and C in (d//6,5*d//6):
            if A==C and W==d//2 or (A+C)%d==0 and W in (d//6,5*d//6):mult=1
            else:continue
        else:continue
        phi=sum(gcd(k,d)==1 for k in range(1,d+1))
        if phi<=n:
            total+=phi*mult;mults.append((d,mult))
    return total,mults


def small_check():
    trials=0; gap=10**9; closest=None
    for a in range(1,4):
        for b in range(1,5-a):
            for c in range(a+1,(4*a+b+4)//2+1):
                if gcd(gcd(a,b),c)!=1:continue
                count,ds=exact_root_count(a,c,b); n=2*(a+b+c)
                assert count<n,(a,b,c,n,count,ds)
                if n-count<gap:gap=n-count;closest=(a,b,c,n,count,ds)
                trials+=1
    print('small cases:',trials,'minimum deficit:',gap,'first closest',closest)


if __name__=='__main__':
    house_check();small_check()
