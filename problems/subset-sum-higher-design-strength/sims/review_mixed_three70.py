from math import comb
from functools import lru_cache


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

@lru_cache(None)
def divisors(n):
    return tuple(i for i in range(1,n+1) if n%i==0)

@lru_cache(None)
def factor(n):
    out=[]
    p=2
    while p*p<=n:
        a=0
        while n%p==0:
            a+=1;n//=p
        if a:out.append((p,a))
        p+=1
    if n>1:out.append((n,1))
    return tuple(out)

@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((i,)+r for i in range(lo,n+1) for r in partitions(n-i,i))

from itertools import product

def group_types(n):
    return tuple(tuple(q for fs in a for q in fs) for a in product(*[tuple(tuple(p**j for j in v) for v in partitions(b)) for p,b in factor(n)]))

@lru_cache(None)
def CQ(n,Q,D):
    if D<0:return 0
    m=n//Q
    return D+1 if m==1 else min(Q,D+1)*C(m-2,D//Q)

@lru_cache(None)
def max_cmp(n,E,k):
    from math import gcd
    return sum(CQ(n,E,k-i) for i in range(1,min(E-1,k)+1) if gcd(i,E)==1)

@lru_cache(None)
def mu(n):
    fs=factor(n)
    return 0 if any(a>1 for p,a in fs) else (-1)**len(fs)

from math import gcd,prod,lcm
@lru_cache(None)
def rootcount(factors,d):return prod(gcd(x,d) for x in factors)
@lru_cache(None)
def exactord(factors,d):return sum(mu(d//t)*rootcount(factors,t) for t in divisors(d))

def signals(h,k):
    s,r=divmod(k,3);A,B,D=C(h-3,s),C(h-3,s-1),C(h-3,s-2)
    L=(5*B-D,abs(A-5*B),3*abs(A-B))[r]
    M=(B+D,A+B,A+B)[r]
    P=C(h-2,s-1 if r==0 else s)
    return L,M,P

def fail(h,k,J,K):
    L,M,P=signals(h,k)
    return (L<=J+2*K,3*M*M<=4*J*J,P<=J+2*K)

def coarse(n,k):
    qs=[Q for Q in divisors(n) if Q>=9 and Q%3==0]
    E=[Q for Q in divisors(n) if Q>=15 and Q%3==0 and len(factor(Q))>=2]
    # The exponent of a finite abelian group has exactly the prime support of its order.
    supp={p for p,a in factor(n)}
    E=[Q for Q in E if {p for p,a in factor(Q)}==supp]
    return ((n-1)*max((CQ(n,Q,k-Q//3) for Q in qs),default=0),max(max_cmp(n,e,k) for e in E))

def fine(n,k,fs):
    E=lcm(*fs);A=tuple(f for f in fs if f%3==0);B=tuple(f for f in fs if f%3!=0)
    J=0
    for Q in divisors(E):
        if Q<9 or Q%3:continue
        g=Q
        while g%3==0:g//=3
        pp=Q//g
        # Number of roots in 3-primary factor of specified order is at most
        # kernel size, foreign exact-order factor counts independently.
        t=rootcount(A,pp//3)*exactord(B,g)
        J+=t*(CQ(n,Q,k-Q//3)+CQ(n,Q,k-2*Q//3))
    return J,max_cmp(n,E,k)

def sieve():
    orders=coarse_bad=0;bad=[];flags=[0,0,0]
    for h in range(5,2048,2):
        if len(factor(3*h))<2:continue
        n=3*h
        for k in range(6,(n-3)//2+1):
            if h>=192 and k//3>=9:continue
            orders+=1
            J,K=coarse(n,k)
            if not any(fail(h,k,J,K)):continue
            coarse_bad+=1
            for fs in group_types(n):
                f=fail(h,k,*fine(n,k,fs))
                if any(f):
                    bad.append((fs,k,f));flags=[u+v for u,v in zip(flags,f)]
    print('sieve:',orders,coarse_bad,len(bad),flags,flush=True)
    return bad

if __name__=='__main__':
    bad=sieve()
    for a in bad:print(a)

def direction_reps(fs):
    # Units of each cyclic coordinate normalize b_i to 0 or p^j;
    # coordinate permutations order the valuations among equal cyclic orders.
    from itertools import combinations_with_replacement
    from collections import Counter
    vals=[]
    for q,r in Counter(fs).items():
        p,e=factor(q)[0]
        vals.append(tuple(combinations_with_replacement((0,)+tuple(p**j for j in range(e)),r)))
    for aa in product(*vals):
        b=tuple(x for a in aa for x in a)
        if any(b):yield b


def literal(bad):
    import numpy as np
    from collections import defaultdict
    P=1000000007
    sizes=defaultdict(list)
    for fs,k,flags in bad:sizes[fs].append(k)
    profiles=direction_count=contrasts=0
    for fs,ks in sizes.items():
        shape=fs;zero=(0,)*len(fs);axes=tuple(range(len(fs)))
        pts=list(product(*(range(q) for q in fs)))
        rank3=sum(q%3==0 for q in fs)
        for b in direction_reps(fs):
            direction_count+=1
            ground=[v for v in pts if v!=zero and v!=b]
            B=np.zeros((max(ks)+1,)+shape,dtype=np.int64);B[(0,)+zero]=1
            # Literal multiplication by (1 + t X^v) in the group ring.
            for i,v in enumerate(ground,1):
                j=min(i,max(ks))
                B[1:j+1]=(B[1:j+1]+np.roll(B[:j],v,axis=tuple(a+1 for a in axes)))%P
            for k in ks:
                live=np.ones(shape,dtype=bool)
                if rank3==1 and k%3==2:
                    j=next(i for i,q in enumerate(fs) if q%3==0)
                    if b[j]%3:
                        # Shifted target t: 2t+b=0 mod 3 is the only possible resonance.
                        rr=np.arange(fs[j]);ok=(2*rr+b[j])%3!=0
                        sh=[1]*len(fs);sh[j]=fs[j]
                        live &= ok.reshape(sh)
                profiles+=int(live.sum())
                first=None
                for y in ground:
                    R=np.zeros(shape,dtype=np.int64)
                    for i in range(1,k+1):
                        w=tuple((i*a)%q for a,q in zip(y,fs))
                        R=(R+(-1)**(i-1)*np.roll(B[k-i],w,axis=axes))%P
                    contrasts+=1
                    if first is None:first=R
                    else:live &= R==first
                    if not live.any():break
                assert not live.any(),(fs,b,k,np.argwhere(live))
    print('literal modular DP:',profiles,'profiles;',direction_count,'directions;',contrasts,'forced vectors',flush=True)

if __name__=='__main__':
    literal(bad)
