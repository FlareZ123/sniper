#!/usr/bin/env python3
"""Exact all-two-prime-power log-concavity residual certificate.
Only standard library, integer arithmetic and exact rational gates.
"""
from math import comb,isqrt
from fractions import Fraction
from collections import Counter
from itertools import combinations
import subprocess
import sys
GMP=None

def primes_upto(n):
    p=bytearray(b'\1')*(n+1);p[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i:n+1:i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if p[i]]

def iroot(n,k):
    if n<=0:return 0
    lo=0;hi=1<<((n.bit_length()+k-1)//k)
    while lo<hi:
        m=(lo+hi+1)//2
        if m**k<=n:lo=m
        else:hi=m-1
    return lo

def phi_pow(p,r):return 1 if r==0 else (p-1)*p**(r-1)

def stats(p,q,h,b):
    n=p**h*q**b;N=n-(p-1)*(q-1)*p**(h-1)*q**(b-1)-1
    Q=p**(h//2)*q**(b//2)-1
    E2=(p+h*(p-1))*(q+b*(q-1))*(n//(p*q))-2*n+1-Q
    assert E2%2==0 and E2>0
    D=N+1-min(n//p**((h+1)//2),n//q**((b+1)//2))
    return n,N,E2//2,D

def gate(p,q,h,b):
    a=(h+1)//2;c=(b+1)//2;R=min(a,c)+1;S0=comb(a+c,a)
    n,N,E,D=stats(p,q,h,b)
    S1=sum(phi_pow(p,r)*phi_pow(q,s)*comb(r+s,r) for r in range(h//2+1) for s in range(b//2+1))-1
    J=min(isqrt(N*(N+1)//(4*E)+1),N*N//(2*N+8*E)+1)
    while J>=2 and 4*E*(J*J-1)>=N*(N+1):J-=1
    J=max(1,J)
    def ok(k):
        L=Fraction(R*(R-1),2*(k+1-R))+Fraction(1,2)*(Fraction(S0,k+1)+Fraction(S1,D))
        H=Fraction(R*(R-1),2*(k+1-R))+Fraction(S0,k+1)+Fraction(S1,D)
        return L<=Fraction(10,21) and H<=Fraction(3,4)
    lo=max(R,6);hi=max(lo,3*(S0+R*R))
    # Finite certificate checks that a high-index gate exists in every residual.
    if Fraction(S1,D)>=Fraction(3,4):return None,J,n,N,D,S0,S1
    while not ok(hi):hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if ok(m):hi=m
        else:lo=m+1
    return lo,J,n,N,D,S0,S1

def conflict(h,b,u,v):return u[0]+v[0]>=h and u[1]+v[1]>=b

def signed_frontier_rows(p,q,h,b):
    a=(h+1)//2;c=(b+1)//2
    weights={(i,j):phi_pow(p,h-i)*phi_pow(q,b-j) for i in range(h+1) for j in range(b+1) if (i,j) not in ((0,0),(h,b))}
    HH=[u for u in weights if u[0]>=a and u[1]>=c]
    nonHH=[u for u in weights if not(u[0]>=a and u[1]>=c)]
    rows=Counter();S0=S1=0
    for selected in [None]+HH:
        eps=int(selected is not None);mass=weights[selected] if eps else 1
        allowed=[u for u in nonHH if not eps or not conflict(h,b,u,selected)]
        A=[u for u in allowed if u[0]>=a]
        B=[u for u in allowed if u[1]>=c]
        LL=[u for u in allowed if u[0]<a and u[1]<c]
        active=[u for u in B if any(conflict(h,b,u,v) for v in A)]
        active_set=set(active)
        I=sorted(set(u[0] for u in active));J=sorted(set(u[1] for u in active))
        assert len(active)==len(I)*len(J)
        if eps:
            r=h-selected[0];s=b-selected[1]
        else:r=a;s=c
        assert len(active)==r*s
        if active:assert (len(I),len(J))==(r,s)
        free0=sum(weights[u] for u in LL)+sum(weights[u] for u in B if u not in active_set)
        count=0
        for l in range(min(len(I),len(J))+1):
            for ii in combinations(I,l):
                for jj in combinations(J,l):
                    frontier=list(zip(ii,reversed(jj)))
                    fs=set(frontier)
                    free=free0+sum(weights[u] for u in A if not any(conflict(h,b,u,v) for v in frontier))
                    free+=sum(weights[u] for u in active if u not in fs and any(u[0]<=v[0] and u[1]<=v[1] for v in frontier))
                    terms=[(free,1)]
                    for u in frontier:
                        w=weights[u]
                        terms=[(e+w,z) for e,z in terms]+[(e,-z) for e,z in terms]
                    for e,z in terms:rows[eps,e]+=mass*z
                    count+=1
        assert count==comb(r+s,r)
        if eps:S1+=mass*count
        else:S0=count
    return {key:v for key,v in rows.items() if v},S0,S1

def coefficient_window(rows,lo,hi):
    # Coefficients lo..hi, computed by exact binomial starting value and recurrence.
    a=[0]*(hi-lo+1)
    for (r,d),mass in rows.items():
        k=max(0,lo-r);end=min(d,hi-r)
        if k>end:continue
        value=comb(d,k)
        for j in range(k,end+1):
            a[j+r-lo]+=mass*value
            if j<end:value=value*(d-j)//(j+1)
    return a

def direct(p,q,h,b,K,J,n,N,Dlower,S0,S1):
    rows,s0,s1=signed_frontier_rows(p,q,h,b)
    assert (s0,s1)==(S0,S1)
    D=max(r+d for (r,d),mass in rows.items() if mass>0)
    assert D>=Dlower and all(r+d<=D for r,d in rows)
    assert coefficient_window(rows,0,1)==[1,N]
    lo=max(2,J+1);hi=min(D-1,K-1 if K is not None else D-1)
    if lo>hi:return 0,len(rows),D
    if GMP is not None:
        data=f"{lo-1} {hi+1} {len(rows)}\n"+"".join(f"{r} {d} {mass}\n" for (r,d),mass in rows.items())
        out=subprocess.run([GMP],input=data,text=True,capture_output=True,check=True).stdout.strip()
        assert out==f"PASS {hi-lo+1}",out
    else:
        a=coefficient_window(rows,lo-1,hi+1)
        assert all(v>0 for v in a)
        for k in range(lo,hi+1):
            i=k-lo+1
            assert a[i]*a[i]>a[i-1]*a[i+1],(p,q,h,b,k)
    return hi-lo+1,len(rows),D

def run():
    shapes=[];maxq=0
    # a+c>=46 analytically covered. h,b>=3 and a+c<=45 imply h,b<=89.
    for h in range(3,90):
        for b in range(3,90):
            a=(h+1)//2;c=(b+1)//2
            if a+c>=46:continue
            S0=comb(a+c,a);R=min(a,c)+1;K=3*(S0+R*R);C=4*(h+1)*(b+1)*(K-1)**2
            if 2**(h-2)*3**b>=C:continue
            mq=iroot((C-1)//2**(h-2),b);mp=iroot(C-1,h+b-2)
            maxq=max(maxq,mq);shapes.append((h,b,C,mq,mp))
    P=primes_upto(maxq);cnt=Counter();mx=Counter();pending=[]
    for h,b,C,mq,mp in shapes:
        for p in P:
            if p>mp:break
            for q in P:
                if q<=p:continue
                if q**b*p**(h-2)>=C:break
                K,J,n,N,D,S0,S1=gate(p,q,h,b);cnt['pairs']+=1
                if K is not None and K<=J+1:cnt['gate']+=1;continue
                pending.append((p,q,h,b,K,J,n,N,D,S0,S1))
    print('shapes',len(shapes),'prime bound',maxq,'pairs',cnt['pairs'],'gate',cnt['gate'],'direct',len(pending),flush=True)
    for entry in sorted(pending,key=lambda u:u[6]):
        p,q,h,b,K,J,n,N,D,S0,S1=entry
        count,rows,deg=direct(*entry);cnt['direct']+=1;cnt['indices']+=count;cnt['rows']+=rows
        mx['n']=max(mx['n'],n);mx['K']=max(mx['K'],K or deg);mx['rows']=max(mx['rows'],rows);mx['width']=max(mx['width'],count)
        print('pass',p,q,h,b,'n',n,'J',J,'K',K,'rows',rows,'indices',count,flush=True)
    print('totals',dict(cnt),'maxima',dict(mx),flush=True)

if __name__=='__main__':
    if len(sys.argv)>1:
        assert len(sys.argv)==3 and sys.argv[1]=='--gmp'
        GMP=sys.argv[2]
    run()
