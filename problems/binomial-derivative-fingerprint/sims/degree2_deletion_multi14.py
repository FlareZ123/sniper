"""Exact degree-gap-two fingerprint census for m>=M/R after the analytic deletion bound.
Integer-certified signs; floating proposals are not certificates. See manuscript for cutoff.
"""
from math import isqrt,prod,lcm,comb,log,floor
from array import array
import sys
R=int(sys.argv[1]) if len(sys.argv)>1 else 4
assert R in (4,5,6)

S=1<<40
J=16
LIMIT=1<<{4:16,5:17,6:20}[R]
TABLE=1<<16

def log_series_lo(p,q):
    # p/q in [0,1/3], truncate log((1+t)/(1-t)) from below.
    assert 0<=3*p<=q
    a=p;b=q;u=p*p;v=q*q;z=0
    for j in range(J):
        z+=(2*S*a)//(b*(2*j+1))
        a*=u;b*=v
    return z

LOG2=log_series_lo(1,3)
# Tail is < 2*(1/3)^(2J+1)/(1-1/9); < 1/S for J=16.
assert 18*S<8*3**(2*J+1)
ERR=J+1

def log_lo_exact(n):
    assert n>=1
    e=n.bit_length()-1;d=1<<e
    return e*LOG2+log_series_lo(n-d,n+d)

def log_hi_exact(n):
    return log_lo_exact(n)+n.bit_length()*ERR

LOGS=[0]+[log_lo_exact(n) for n in range(1,TABLE+2)]
FACT=[0]*(TABLE+2)
for i in range(1,len(FACT)):FACT[i]=FACT[i-1]+LOGS[i]+i.bit_length()*ERR

def log_lo(n):
    assert n>=1
    e=max(0,n.bit_length()-16)
    return e*LOG2+LOGS[n>>e]

def log_hi(n):
    e=max(0,n.bit_length()-16)
    q=(n+(1<<e)-1)>>e
    return e*(LOG2+ERR)+LOGS[q]+q.bit_length()*ERR

def factorial_hi(n):
    if n<len(FACT):return FACT[n]
    # sum log(k) <= integral_1^(n+1) log(x) dx.
    return (n+1)*log_hi(n+1)-n*S

P=bytearray(b'\x01')*(2*LIMIT+2)
P[:2]=b'\x00\x00'
for p in range(2,isqrt(len(P)-1)+1):
    if P[p]:P[p*p::p]=b'\x00'*(((len(P)-1-p*p)//p)+1)
PI=array("I",[0])*len(P)
for i,p in enumerate(P):PI[i]=(PI[i-1] if i else 0)+p

def lowerB(m,M):
    z=(6*M)//7+M+1
    if m>=2:z=max(z,(3*M)//2+M+1,(m*M)//2+M-m+2)
    z=max(z,(5*m*M)//7-m+2)
    return z

def eligible(m,M):
    # Small primes plus primes dividing at least one difference of disjoint blocks.
    lo=M-m+1;hi=M+m+1
    intervals=[]
    for j in range(1,hi//(m+2)+1):
        a=max(m+2,(lo+j-1)//j);b=hi//j
        if a<=b:intervals.append((a,b))
    intervals.sort();count=PI[m+1];end=m+1
    for a,b in intervals:
        a=max(a,end+1)
        if a<=b:count+=PI[b]-PI[a-1];end=b
    return count

def excludes(M,u,v):
    t=u-PI[M+u+1]
    if u>=max(6,2*R-4) and M<=R*u:t=max(t,u-2-eligible(v,M))
    if t<=0:return False
    b=lowerB(u,M)
    # Concavity: log product of t consecutive integers >= t/2*(log first+log last).
    return t*(log_lo(b)+log_lo(b+t-1))>2*factorial_hi(v+1)

def F(m,M,b):return prod(range(b+M,b+M+m+2))-prod(range(b,b+m))*(2*b+m+M)*(2*b+m+M+1)

# Power sums, precomputed only through the analytic finite cutoff.
# For a large pair, the alternating log series gives a constant-cost exact sign test.
D=9
L=lcm(*range(1,D+1));L8=lcm(*range(1,D))
SUMS=[[0] for _ in range(D+1)]
def ensure_sums(n):
    for j in range(1,D+1):
        a=SUMS[j]
        while len(a)<=n:a.append(a[-1]+(len(a)-1)**j)

def coefficients(m,M):
    ensure_sums(M+m)
    return [(1<<j)*(SUMS[j][M+m]-SUMS[j][M]-SUMS[j][m])+((1<<j)-1)*((M+m)**j+(M+m+1)**j) for j in range(1,D+1)]

def signed_polynomial(C,b,J):
    l=L if J==9 else L8;w=2*b;p=0
    for j in range(1,J+1):
        p=p*w+((-1)**(j+1))*(l//j)*C[j-1]
    return p,l*w**J

FAST=0;SLOW=0

def sign(m,M,b,C=None):
    global FAST,SLOW
    if C is not None:
        # Even truncation <= exact sum of log-ratios + 2 log(2), odd >= it.
        p,d=signed_polynomial(C,b,8)
        if p*S>2*(LOG2+ERR)*d:FAST+=1;return 1
        p,d=signed_polynomial(C,b,9)
        if p*S<2*LOG2*d:FAST+=1;return -1
    SLOW+=1
    f=F(m,M,b);return (f>0)-(f<0)

def root(m,M):
    lo=1;hi=m*M if M>=10 else 4*m*M
    C=coefficients(m,M) if m>=32 else None
    if C is not None:
        # A floating proposal only. Every decision is made by certified signs.
        z=C[0]/(4*log(2))
        for _ in range(5):
            v=0.;der=0.
            for j,c in enumerate(C,1):
                term=((-1)**(j+1))*c/(j*(2*z)**j)
                v+=term;der-=j*term/z
            z-=(v-2*log(2))/der
        b=max(1,min(hi-1,floor(z)))
        f=sign(m,M,b,C);g=sign(m,M,b+1,C)
        if f==0:return b
        if g==0:return b+1
        if f>0 and g<0:return None
        if f<0:hi=b
        elif g>0:lo=b+1
    a=sign(m,M,lo,C)
    if a<=0:return lo if a==0 else None
    assert sign(m,M,hi,C)<0,(m,M,hi)
    while hi-lo>1:
        mid=(lo+hi)//2
        if sign(m,M,mid,C)>0:lo=mid
        else:hi=mid
    return hi if sign(m,M,hi,C)==0 else None

def census(limit=LIMIT):
    assert 10<limit<=LIMIT
    tested=0;blocks=0;hits=[];maxM=0;maxm=0;excluded=0
    for M in range(1,limit):
        stack=[((M+R-1)//R,M)]
        while stack:
            u,v=stack.pop();blocks+=1
            if M>=10 and excludes(M,u,v):
                excluded+=v-u+1;continue
            if u<v:
                c=(u+v)//2;stack.append((u,c));stack.append((c+1,v));continue
            tested+=1;maxM=M;maxm=max(maxm,u)
            b=root(u,M)
            if b is not None:hits.append((u,M,b))
        if M%8192==0:print('M',M,'tested',tested,'excluded',excluded,'blocks',blocks,'max',maxm,maxM,'fast',FAST,'slow',SLOW,'hits',hits,flush=True)
    assert tested+excluded==sum(M-(M+R-1)//R+1 for M in range(1,limit))
    print('FINAL','ratio',R,'limit',limit,'tested',tested,'excluded',excluded,'blocks',blocks,'max',maxm,maxM,'fast',FAST,'slow',SLOW,'hits',hits,flush=True)
    return hits

if __name__=='__main__':census()
