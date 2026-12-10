#!/usr/bin/env python3
"""Exact short-prefix central sieve; no full ternary expansion except 310 leaves."""
from bisect import bisect_right
from collections import Counter
from time import perf_counter
B=3**9; LMAX=3070
HI=[]; ZEROS=[]
for x in range(B):
    ds=[]; z=x
    for _ in range(9): ds.append(z%3); z//=3
    HI.append(max((i+1 for i,v in enumerate(ds) if v==2),default=0))
    ZEROS.append(ds.count(0))
P3=[1]
while P3[-1]<2**(LMAX+2):P3.append(P3[-1]*3)
D=[bisect_right(P3,1<<L) for L in range(LMAX+1)]
P2=[1<<i for i in range(LMAX+1)]

def short_reject(L,j,k=36,H=18):
    r=P2[L]+P2[j]-1
    d=D[L]+int(r>=P3[D[L]])
    assert P3[d-1]<=r<P3[d]
    k=min(k,d);k-=k%9
    s=r%P3[k];h=v=0
    for t in range(0,k,9):
        x=s%B;s//=B
        if HI[x]:h=t+HI[x]
        v+=ZEROS[x]
    # h is the one-based index of a known 2, and v counts actual zeros.
    if r%3!=2:return bool(h)
    if d>=H:
        t=r//P3[d-H];h1=0
        for i in range(0,H,9):
            x=t%B;t//=B
            if HI[x]:h1=i+HI[x]
        if h1 and d-H+h1>d-v:return True
    return h>d-v

def prime_test(r,p):
    n=r;h=v=c=i=0
    while n:
        d=n%p;n//=p;i+=1
        if 2*d>=p:h=i
        c=int(2*d+c>=p);v+=c
    if p==3 and r%3!=2 and h:return False
    return h<=v

def main():
    t=perf_counter();s=[];c1=0;c2=0
    for L in range(1,LMAX+1):
        for j in range(L+1):
            if short_reject(L,j):c1+=1
            elif short_reject(L,j,90,36):c2+=1
            else:s.append((L,j))
    assert c1+c2+len(s)==LMAX*(LMAX+3)//2
    assert (c1,c2,len(s))==(4674478,42267,310)
    print('short1',c1,'short2',c2,'full digit leaves',len(s),'of',c1+c2+len(s),flush=True)
    a=[(L,j) for L,j in s if prime_test(P2[L]+P2[j]-1,3)]
    assert len(a)==56 and max(L for L,j in a)==53
    print('ternary survivors',a,flush=True)
    c=Counter();rest=[]
    for L,j in a:
        r=P2[L]+P2[j]-1
        for p in (5,7,11,13):
            if not prime_test(r,p):c[p]+=1;break
        else:rest.append(r)
    assert c=={5:28,7:16,11:1,13:1}
    assert sorted(rest)==[2,3,4,5,8,9,11,23,32,39]
    print('other primes',dict(c),'remaining',sorted(rest),'seconds',perf_counter()-t)
if __name__=='__main__':main()
