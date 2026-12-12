#!/usr/bin/env python3
"""Independent exact small-dimension (2<=n<=11) k=6 proof.
Exhaust all clipped capacity profiles, compare two numerator formulas, then
count distinct negative roots by an integer Sturm sequence. Standard library only.
"""
from math import comb,gcd
from functools import reduce
from itertools import product


def profiles(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for p in profiles(n-a,k-1):yield (a,)+p


def trim(p):
    while p and not p[-1]:p.pop()
    return p


def primitive(p):
    trim(p)
    if p:
        g=reduce(gcd,p,0)
        if g>1:p=[x//g for x in p]
    return p


def pos_rem(A,B):
    """Positive rational multiple of the ordinary remainder A mod B."""
    R=A[:]; b=B[-1]; s=1 if b>0 else -1
    while len(R)>=len(B):
        c=R[-1]*s; offset=len(R)-len(B)
        R=[x*abs(b) for x in R]
        for i,v in enumerate(B):R[offset+i]-=c*v
        R=primitive(R)
    return R


def variations(signs):
    q=[s for s in signs if s]
    return sum(a*b<0 for a,b in zip(q,q[1:]))


def negative_roots(p):
    if len(p)==1:return 0
    seq=[primitive(p[:]),primitive([i*c for i,c in enumerate(p) if i])]
    while True:
        r=pos_rem(seq[-2],seq[-1])
        if not r:break
        seq.append([-x for x in r])
    a=variations([(1 if q[-1]>0 else -1)*(-1)**(len(q)-1) for q in seq])
    b=variations([q[0] for q in seq])
    return a-b


def mul_uniform(c,a,cap=None):
    if cap is None:cap=len(c)+a-2
    q=[];running=0
    for i in range(min(len(c)+a-1,cap+1)):
        if i<len(c):running+=c[i]
        if 0<=i-a<len(c):running-=c[i-a]
        q.append(running)
    return q


def section(a,j,n):
    c=[1]
    for _ in range(n):c=mul_uniform(c,a)
    return ([0]*j+c)[::a]


def count_compositions(c,m):
    if m==0:return 1
    d=6*m;p=[1]
    for a in c:p=mul_uniform(p,a*m+1,d)
    return p[d] if d<len(p) else 0


def main():
    types=[m for m in product(*(range(1+5//i) for i in range(1,6))) if sum(i*x for i,x in enumerate(m,1))<6]
    total=0
    for n in range(2,12):
        sections={}
        for m in types:
            j=sum(m);a=6-sum(i*x for i,x in enumerate(m,1))
            sections[a,j]=section(a,j,n)
        seen=0
        for profile in profiles(n,6):
            if sum(i*x for i,x in enumerate(profile,1))<=6:continue
            c=[i for i,x in enumerate(profile,1) for _ in range(x)]
            H=[0]*n
            for m in types:
                if any(x>y for x,y in zip(m,profile)):continue
                j=sum(m); a=6-sum(i*x for i,x in enumerate(m,1))
                mult=(-1)**j
                for x,y in zip(m,profile):mult*=comb(y,x)
                for i,v in enumerate(sections[a,j]):H[i]+=mult*v
            # Independently count literal bounded compositions, then use finite differences.
            L=[count_compositions(c,m) for m in range(n+1)]
            H2=[sum((-1)**i*comb(n,i)*L[k-i] for i in range(k+1)) for k in range(n+1)]
            assert trim(H[:])==trim(H2),(n,profile,H,H2)
            H=trim(H)
            assert H and H[0]==1 and all(v>=0 for v in H)
            assert negative_roots(H)==len(H)-1,(n,profile,H)
            seen+=1
        print(f'n={n}: {seen} profiles PASS',flush=True)
        total+=seen
    print(f'PASS: {total} exact profile comparisons and Sturm counts')

if __name__=='__main__':main()
