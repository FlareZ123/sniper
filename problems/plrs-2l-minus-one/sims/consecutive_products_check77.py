#!/usr/bin/env python3
"""Independent exact DP checks of consecutive-generator obstruction/witness theorems."""
from math import gcd
from argparse import ArgumentParser

def denumerant_diff(a, k, hs, n):
    p = [0]*(n+1)
    p[0] = 1
    for h in hs:
        for j in range(n, h-1, -1):
            p[j] -= p[j-h]
    for h in range(a, a+k):
        for j in range(h, n+1):
            p[j] += p[j-h]
    return p

def Q(a,b,n):
    if n < 0: return 0
    d=gcd(a,b)
    if n%d: return 0
    a,b,n=a//d,b//d,n//d
    y=next(j for j in range(a) if (b*j-n)%a==0)
    return max(0,1+(n-b*y)//(a*b))

def E4(a,n):
    return Q(3,a,n)-Q(1,a+1,n-1)+Q(1,a+2,n-3)-Q(3,a+3,n-6)

def E5(a,n):
    return (Q(4,a,n)-Q(1,a+1,n-1)+sum(Q(2,a+2,n-j) for j in (3,4,5))
            -Q(1,a+3,n-6)+Q(4,a+4,n-10))

def t_block(k,hs,t):
    # Independent DP by multiplicity and offset, not rational partial fractions.
    degree=(k-1)*t+sum(hs)
    P=[[0]*(degree+1) for _ in range(t+1)];P[0][0]=1
    for j in range(k):
        for m in range(1,t+1):
            for i in range(j,degree+1):P[m][i]+=P[m-1][i-j]
    a=P[t]
    for h in hs:
        for i in range(degree,h-1,-1):a[i]-=a[i-h]
    return a

def check_four(a):
    if a%3:
        star=a*(a+1)*(3*a+9+(a%2==0))//2
        E=denumerant_diff(a,4,(1,2),star)
        assert min(E)>=-1 and max(E[:-1])<=1 and E[-1]==2
        assert all(E4(a,s)==v for s,v in enumerate(E))
        if a>=7:
            S=4*a+2
            assert E[S+1]==1 and E[1]==-1
            assert max(E[s]-(E[s-S] if s>=S else 0) for s in range(S+1))<=1
        return len(E)
    n=a*a//3;E=denumerant_diff(a,4,(1,2),n)
    assert E[n]==2
    return len(E)

def check_five(a):
    n=3*a*a+9*a+7 if a%4==2 else a*(a//3)
    E=denumerant_diff(a,5,(1,2,3),n)
    assert E[n]==(-2 if a%4==2 else 2)
    assert all(E5(a,s)==v for s,v in enumerate(E))
    return len(E)

def check_q2(a,k):
    hs=tuple(range(2,k));n=(k+1)*(a+1);S=k*a
    E=denumerant_diff(a,k,hs,n)
    assert E[n]-E[n-S]==2
    return len(E)

def check_three(a):
    n=2*a*(a+1)
    E=denumerant_diff(a,3,(2,),n)
    assert min(E)>=-1 and E[n]==2
    return len(E)

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--max-a',type=int,default=30);args=ap.parse_args()
    count=pos=0
    for a in range(4,args.max_a+1):
        pos+=check_four(a)+check_three(a);count+=2
    for a in range(15,100):
        pos+=check_five(a)+check_q2(a,3)+check_q2(a,4);count+=3
    assert t_block(4,(1,3),2)[5]==-2
    assert t_block(5,(1,2,4),3)[7]==-2
    for k in range(5,20):
        a=t_block(k,tuple(range(2,k)),k-1)
        assert a[3*k+2]>=2
    print(f'PASS {count} generator cases, {pos} exact denumerant positions, 17 local block witnesses')
