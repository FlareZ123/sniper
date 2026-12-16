"""Exact order-five layer sieve and literal finite-remainder certificate."""
from math import lcm,prod
from functools import lru_cache
from review_mixed_three70 import C,factor,group_types,rootcount,exactord,CQ,max_cmp,literal

@lru_cache(None)
def divisors(n):
    d=[1]
    for p,a in factor(n):d=[x*p**j for x in d for j in range(a+1)]
    return tuple(sorted(d))

def coarse(n,k):
    qs=[Q for Q in divisors(n) if Q>=25 and Q%5==0]
    supp={p for p,a in factor(n)}
    E=[Q for Q in divisors(n) if {p for p,a in factor(Q)}==supp]
    return (n-1)*max((CQ(n,Q,k-Q//5) for Q in qs),default=0)+2*max(max_cmp(n,e,k) for e in E)

def fine(n,k,fs):
    E=lcm(*fs);A=tuple(f for f in fs if f%5==0);B=tuple(f for f in fs if f%5!=0)
    J=0
    for Q in divisors(E):
        if Q<25 or Q%5:continue
        g=Q
        while g%5==0:g//=5
        t=rootcount(A,Q//g//5)*exactord(B,g)
        J+=t*sum(CQ(n,Q,k-i*Q//5) for i in range(1,5))
    return J+2*max_cmp(n,E,k)

def var(v):return 5*sum(x*x for x in v)-sum(v)**2

def vecB1(h,k):
    s,r=divmod(k,5);A,B,D=C(h-3,s),C(h-3,s-1),C(h-3,s-2)
    return [(5*B,4*B-D,3*B-2*D,2*B-3*D),(A-4*B,-5*B,-4*B+D,-3*B+2*D),(-2*A+3*B,-A+4*B,5*B,4*B-D),(3*A-2*B,2*A-3*B,A-4*B,-5*B),(-4*A+B,-3*A+2*B,-2*A+3*B,-A+4*B)][r]

@lru_cache(None)
def geom(r,T):
    a=[0]*5;b=[0]*5
    for i in range(1,5):
        j=(r-i)%5
        if j==4:continue
        v=pow(i,-1,5);ar=a if i<=r else b
        for c in range(j+1):ar[(v*(T-c))%5]+=1
    return a,b

def vecBprim(h,k,T):
    s,r=divmod(k,5);A,B=C(h-2,s),C(h-2,s-1);a,b=geom(r,T)
    return tuple(A*x-B*y for x,y in zip(a,b))

def fails(h,k,err):
    v=vecB1(h,k);S=sum(v);f=[]
    if abs(S)<=err:f.append('scalar')
    if var((0,)+v)<=4*err*err:f.append('B1')
    if any(var(vecBprim(h,k,T))<=4*err*err for T in range(5) if not(k%5==4 and T==2)):f.append('Bprim')
    return tuple(f)

def sieve():
    cnt=bad=0; rem=[];scalar0=[]
    for h in range(7,2048,2):
        if h%3==0 or len(factor(h*5))<2:continue
        n=5*h
        for k in range(6,min((n-3)//2,39 if h>=192 else n)+1):
            cnt+=1
            if sum(vecB1(h,k))==0:scalar0.append((h,k))
            if not fails(h,k,coarse(n,k)):continue
            bad+=1
            for fs in group_types(n):
                f=fails(h,k,fine(n,k,fs))
                if f:rem.append((fs,k,f))
    print(cnt,bad,len(rem),'scalar0',scalar0,flush=True)
    return rem

if __name__=='__main__':
    rem=sieve()
    print('max group order',max(prod(fs) for fs,k,f in rem));print('groups',len({fs for fs,k,f in rem}))
    literal(rem)
