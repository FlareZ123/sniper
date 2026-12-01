#!/usr/bin/env python3
"""Exact replay of size-sensitive rank-six cutoff. Input: combined cost table."""
from fractions import Fraction as F
from math import comb
from collections import defaultdict
from itertools import combinations_with_replacement
import sys
from functools import lru_cache
D=1024; L=10**12; M=10**6
U=defaultdict(int); seen=set()
for line in open(sys.argv[1] if len(sys.argv)>1 else '/tmp/cost_4_64.txt'):
    n,h,d,c=map(int,line.split()); assert (n,h,d) not in seen and c>0
    seen.add((n,h,d)); U[n,h]=max(U[n,h],c)
assert seen=={(n,h,d) for n in range(4,26) for h in range(2,n+1) for d in range(h%2,h-1,2)} | {(n,h,d) for n in range(26,65) for h in range(5,n+1) for d in range(h%2,h-1,2)}
for n in range(4,65):
    assert all(U[n,h]>=U[n,h+1] for h in range(2 if n<=25 else 5,n))
def ceildiv(x,y):
    assert x>=0 and y>0
    return (x+y-1)//y
def unitlog(A,B):
    assert 0<B<=A<=2*B
    x,y=A-B,A+B; xx,yy=x*x,y*y; p,q=x,y; z=0
    for j in range(12):
        z+=ceildiv(2*L*p,(2*j+1)*q); p*=xx; q*=yy
    return z+ceildiv(2*L*p*yy,25*q*(yy-xx))
@lru_cache(None)
def logup(A,B):
    assert A>=B>0
    e=0
    while A>2*B: B*=2; e+=1
    return e*unitlog(2,1)+unitlog(A,B)
def Fmax(n,k,a,b):
    def v(z): return (k-k*k)*D*D+2*k*(n-1)*D*z-n*(n-1)*z*z
    return max(0,v(a),v(b),ceildiv(D*D*k*(n-k),n) if n*a<=k*D<=n*b else 0)
def projection(n,r):
    mx=(n-1)*M+ceildiv(2*(n-1)*r*8*M,D)
    for a in range(1,D//2):
        b=a+1; lq=logup(D,D-b); lr=logup(D-a,a)
        s=sum(comb(n,k)*b**k*(D-a)**(n-k)*Fmax(n,k,a,b)*(r*lq+k*lr) for k in range(n+1))
        mx=max(mx,(n-1)*M+ceildiv(M*s,D**n*a*(D-a)*L))
    return mx
def proj_jensen(n,r=5,card=32):
    mx=(n-1)*M+ceildiv(2*(n-1)*r*8*M,D);maxa=0
    for a in range(1,D//2):
        b=a+1;lq=logup(D,D-b);lr=logup(D-a,a)
        tlo=a*(D-a)
        fp=[Fmax(n,k,a,b) for k in range(n+1)]
        w_num=sum(comb(n,k)*b**k*(D-a)**(n-k)*fp[k] for k in range(n+1));w_den=D**n*tlo
        R_num=max(fp);R_den=tlo
        if w_num*R_den>R_num*w_den:w_num,w_den=R_num,R_den
        assert w_num>0
        h0=(n+8)//5
        def gh(h):return F(b*(D-a)**(h-1)+(D-a)*b**(h-1),D**h)
        cardcap=min(F(card),1+10*gh(2)+(60*gh(3) if h0<=3 else 30*gh(3)+30*gh(h0)))
        cardcap=max(F(8),cardcap)
        z=logup(cardcap.numerator*R_num*w_den,cardcap.denominator*R_den*w_num)
        sq=sum(comb(n,k)*b**k*(D-a)**(n-k)*fp[k]**2 for k in range(n+1))
        val=(n-1)*M+ceildiv(M*w_num*(z-L),w_den*L)+ceildiv(M*sq,D**n*tlo*R_num)
        s=sum(comb(n,k)*b**k*(D-a)**(n-k)*fp[k]*(r*lq+k*lr) for k in range(n+1))
        val=min(val,(n-1)*M+ceildiv(M*s,D**n*tlo*L))
        if val>mx:mx=val;maxa=a
    return mx,maxa

A=[9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541]
def B(n,h):
    d=(h-2)**2
    return F(1,2**(h-2))*(F(7,8)*max(F(n,4),F(n-d,2))+F(d,2))
@lru_cache(None)
def C(n,h):
    assert 2<=h<=n
    z=max(B(n,k) for k in range(h,n+1))
    return min(F(U[n,h],M),z) if (n,h) in U else z
@lru_cache(None)
def E4(m):
    assert m>=5
    if m<=9:return F(4)
    if m<=15:return F(6)
    if m<=25:
        R=[2267582,1931823,1658574,1380413,1255499]
        return min(F(13),max(F(4),F(A[m-14],M),3+16*C(m,8),(F(R[m-17],M) if m>=17 else F(3))+22*C(m,8) if m<=21 else F(0)))
    if m>=42:return F(4)
    h=(m+6)//4
    assert (4-1)*(h-1)<m and 4*(h-1)-3<m
    return min(F(13),3+16*C(m,h))
def cross(n,m,r,h,cap):
    v=F(0); rem=cap
    for j in range(r):
        z=min(rem,comb(r-1,j)*2**j)
        v+=z*C(n,max(h,n-m+j)); rem-=z
    assert rem==0
    return v
def scaled(x):return ceildiv(x.numerator*M,x.denominator)
def proper(n,r,b,Eprev,base,cap,total):
    h=b+1
    assert (r-2)*b<n
    miss=max([base+cap*C(n,h)]+[Eprev(m)+cross(n,m,r,h,cap) for m in range(r,n)])
    full=F(0)
    if n<=(r-1)*b:
        full=max(min(Eprev(n),base+(d-r+2)*C(n,(n+r-2)//(r-1)))+(total-d)*C(n,h) for d in range(r-1,(3**(r-1)-1)//2+1))
    return max(miss,full)
E5={6:F(5),7:F(5)}
for n in range(8,13):
    v,a=proj_jensen(n); E5[n]=max(F(14),F(v,M));print('Jensen',n,v,a,flush=True)
assert all(E5[n]<=40 for n in range(6,13))
for n in range(13,21):
    b=6
    low=3+67*C(n,b+1)
    miss=max(E4(m)+cross(n,m,5,b+1,45) for m in range(5,n))
    cover=max(min(E4(n),3+(d-3)*C(n,(n+3)//4))+(70-d)*C(n,b+1) for d in range(4,41))
    z=max(low,miss,cover)
    print('rank5 proper b6',n,scaled(z),flush=True);assert z<40
    E5[n]=F(40)
for n in range(21,65):
    h=(n+8)//5
    assert 4*(h-1)<n and 5*(h-1)-4<n
    E5[n]=min(F(n),max(F(14),3+45*C(n,h),*(E4(m)+cross(n,m,5,h,45) for m in range(5,n))))
assert max(E5.values())<=40

def tuples(n,b,r,Eprev,base,cap,total,limit):
    costs={h:scaled(C(n,h)) for h in range(2,n+1)}
    es={m:scaled(Eprev(m)) for m in range(r,n+1)}
    count=bad=worst=0
    for a in combinations_with_replacement(range(b),r):
        sa=sum(a)
        if sa<2*n-r*b or sa>=n:continue
        count+=1
        P=[x for x in a if x]; s=len(P);extra=sa-(2*n-r*b)
        if not s:bad+=1;continue
        classes=[]
        for J in range(1,1<<s):
            v=[P[i] for i in range(s) if J>>i&1]; sv=sum(v);j=len(v)
            h=max(2,sv,b-extra,max(v)+1)
            for k in range(r-s+1):
                classes.append((max(h,sv+k),J,(1<<(j-1+k))*comb(r-s,k)))
        classes.sort();best=10**30
        for Q in range(1,1<<s):
            q=Q.bit_count();k=r-q
            if k==r-1:z=es[n-P[Q.bit_length()-1]]
            elif k<=3:z=k*M
            else:z=base*M
            left=cap if q==1 else total-k
            for h,J,num in classes:
                if J&Q:
                    take=min(left,num);z+=take*costs[h];left-=take
                    if not left:break
            best=min(best,z)
            if best<=limit*M:break
        if best>limit*M:bad+=1
        worst=max(worst,best)
    return count,bad,worst

for n in range(41,50):
    b=10 if n==41 else 9
    p=proper(n,6,b,E5.__getitem__,13,135,196)
    d=max(F(15),*(E5[m]+1 for m in range(6,n-1)))
    z=tuples(n,b,6,E5.__getitem__,13,135,196,n)
    print('rank6',n,b,'proper',scaled(p),'decomp',scaled(d),'tuples',z,flush=True)
    assert p<=n and d<=n and z[1]==0
print('PASS rank-six cutoff 41')
