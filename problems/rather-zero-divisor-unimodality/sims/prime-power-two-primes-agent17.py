#!/usr/bin/env python3
"""Exact residual certificate for n=p^h*q*r, p,q,r distinct primes, h>=3."""
from collections import Counter
from math import comb,isqrt
from fractions import Fraction
from bisect import bisect_right


def primes_upto(n):
    p=bytearray(b'\1')*(n+1);p[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i:n+1:i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if p[i]]

def phi_pow(p,r):return 1 if r==0 else (p-1)*p**(r-1)

def stats(p,q,r,h):
    P=p**h;n=P*q*r;N=n-(p-1)*p**(h-1)*(q-1)*(r-1)-1
    B=p**(h//2)-1
    E2=(p+h*(p-1))*(2*q-1)*(2*r-1)*(P//p)-2*n+1-B
    assert E2%2==0 and E2>0
    D=(q-1)*(r-1)*p**(h-1)+(r-1)*P
    return n,N,E2//2,D,B

def gate(p,q,r,h):
    n,N,E,D,B=stats(p,q,r,h)
    A=(h*h+3*h+4)//2
    J=min(isqrt(N*(N+1)//(4*E)+1),N*N//(2*N+8*E)+1)
    while J>=2 and 4*E*(J*J-1)>=N*(N+1):J-=1
    J=max(1,J)
    # Upper-half bound <=3/4 implies low-half <=3/8 with alpha=1/2.
    v=Fraction(3,4)-Fraction(B,D)
    assert v>0
    K=max(6,(A*v.denominator+v.numerator-1)//v.numerator-1)
    assert Fraction(A,K+1)+Fraction(B,D)<=Fraction(3,4)
    return n,N,D,A,B,K,J

def signed_rows(p,q,r,h):
    P=p**h;Q=q-1;R=r-1;L=(h+1)//2
    def U(v):
        if v<0:return 0
        return P if v>=h else P-p**(h-v-1)
    def H(v):
        # B and C prefixes to v; all B indices <=h-v-1 conflict with no C.
        z=min(v,h-v-1)
        yield R*U(z)+Q*U(v),1
        for i in range(max(0,h-v),v+1):
            F=R*U(i-1)+Q*U(min(v,h-i-1))
            yield F+R*phi_pow(p,h-i),1
            yield F,-1
    rows=Counter();A=Q*R*p**(h-1)
    for d,c in H(h):rows[0,A+d]+=c
    for j in range(L):
        F=Q*R*(p**(h-1)-p**j)+U(j-1);w=phi_pow(p,h-j)
        for d,c in H(h-j-1):
            rows[0,F+d+w]+=c
            rows[0,F+d]-=c
    for j in range(L,h):
        F=Q*R*(p**(h-1)-p**j)+(Q+R+1)*(P-p**j)
        rows[1,F]+=phi_pow(p,h-j)
    return {key:v for key,v in rows.items() if v}

def coefficient_window(rows,lo,hi):
    a=[0]*(hi-lo+1)
    for (r,d),mass in rows.items():
        k=max(0,lo-r);end=min(d,hi-r)
        if k>end:continue
        value=comb(d,k)
        for j in range(k,end+1):
            a[j+r-lo]+=mass*value
            if j<end:value=value*(d-j)//(j+1)
    return a

def direct(p,q,r,h,n,N,D0,A,B,K,J):
    rows=signed_rows(p,q,r,h)
    assert sum(c for (e,d),c in rows.items() if e==0 and c>0)<=A
    assert sum(c for (e,d),c in rows.items() if e==1)==B
    assert all(c>0 for (e,d),c in rows.items() if e==1)
    D=max(e+d for (e,d),c in rows.items() if c>0)
    assert D>=D0 and all(e+d<=D for e,d in rows)
    assert coefficient_window(rows,0,1)==[1,N]
    lo=max(2,J+1);hi=min(D-1,K-1)
    if lo>hi:return 0,len(rows)
    a=coefficient_window(rows,lo-1,hi+1)
    assert all(v>0 for v in a)
    for k in range(lo,hi+1):
        i=k-lo+1;assert a[i]*a[i]>a[i-1]*a[i+1],(p,q,r,h,k)
    return hi-lo+1,len(rows)

def residuals():
    # h>=28 is analytically covered. C=4*tau*(2A-1)^2.
    for h in range(3,28):
        A=(h*h+3*h+4)//2;C=16*(h+1)*(2*A-1)**2
        # When p is least, r<C/(3*2^(h-2)); when q is least, r<C/3^(h-1).
        maxprime=max((C-1)//(3*2**(h-2)),(C-1)//3**(h-1))
        P=primes_upto(maxprime)
        for ip,p in enumerate(P):
            if p**h>=C:break
            M=(C-1)//p**(h-2)
            for iq in range(ip+1,len(P)):
                q=P[iq]
                if q*q>M:break
                for r in P[iq+1:bisect_right(P,M//q)]:yield p,q,r,h
        for iq,q in enumerate(P):
            if q**h>=C:break
            for ip in range(iq+1,len(P)):
                p=P[ip]
                if p**h>=C:break
                maxr=(C*q-1)//p**h
                if maxr<=q:break
                for r in P[iq+1:bisect_right(P,maxr)]:
                    if r!=p:yield p,q,r,h

def run():
    cnt=Counter();mx=Counter();pending=[]
    for p,q,r,h in residuals():
        a=gate(p,q,r,h);n,N,D,A,B,K,J=a
        cnt['pairs']+=1
        if K<=J+1:cnt['gate']+=1;continue
        pending.append((p,q,r,h,*a))
    print('pairs',cnt['pairs'],'gate',cnt['gate'],'direct',len(pending),flush=True)
    for e in sorted(pending,key=lambda u:u[4]):
        count,rows=direct(*e);cnt['direct']+=1;cnt['indices']+=count;cnt['rows']+=rows
        mx['n']=max(mx['n'],e[4]);mx['K']=max(mx['K'],e[-2]);mx['rows']=max(mx['rows'],rows);mx['width']=max(mx['width'],count)
    print('totals',dict(cnt),'maxima',dict(mx),flush=True)

if __name__=='__main__':run()
