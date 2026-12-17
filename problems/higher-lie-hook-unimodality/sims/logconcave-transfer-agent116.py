#!/usr/bin/env python3
"""Exact finite search for a proposed super-symmetric unimodality transfer."""
from itertools import product
from math import comb

def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return out

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: out[i+j]+=x*y
    return out

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def super_power(P,order):
    A=[0]*(len(P)+1)
    for j,v in enumerate(P): A[j]+=v; A[j+1]+=v
    H=[[1]]
    for n in range(1,order+1):
        total=[0]
        for i in range(1,n+1):
            power=[0]*((len(A)-1)*i+1)
            for j,v in enumerate(A):
                power[i*j]=v*(-1 if (i-1)%2==1 and j%2 else 1)
            total=add(total,mul(power,H[n-i]))
        assert all(v%n==0 for v in total)
        H.append(trim([v//n for v in total]))
    return trim(H[order])

def divide_by_one_plus_t(poly):
    q=[]; prev=0
    for v in poly:
        prev=v-prev; q.append(prev)
    assert q[-1]==0,(poly,q)
    return trim(q[:-1])

def transfer(P,order):
    return divide_by_one_plus_t(super_power(P,order))

def log_concave(a):
    return all(a[i]*a[i]>=a[i-1]*a[i+1] for i in range(1,len(a)-1))

def unimodal(a):
    descending=False
    for left,right in zip(a,a[1:]):
        if right<left: descending=True
        elif right>left and descending: return False
    return True

def interval_support(a):
    nz=[i for i,x in enumerate(a) if x]
    return bool(nz) and nz[-1]-nz[0]+1==len(nz)

def direct_transfer(P,order):
    A=[0]*(len(P)+1)
    for j,v in enumerate(P): A[j]+=v; A[j+1]+=v
    dp=[{0:1}]+[{} for _ in range(order)]
    for degree,multiplicity in enumerate(A):
        for _ in range(multiplicity):
            out=[{} for _ in range(order+1)]
            for count in range(order+1):
                for d,v in dp[count].items():
                    out[count][d]=out[count].get(d,0)+v
                    limit=1 if degree%2 else order-count
                    for take in range(1,min(limit,order-count)+1):
                        key=d+take*degree
                        out[count+take][key]=out[count+take].get(key,0)+v
            dp=out
    row=dp[order]
    if not row: return []
    coeff=[row.get(k,0) for k in range(max(row)+1)]
    q=[]; prev=0
    for v in coeff: prev=v-prev; q.append(prev)
    assert q[-1]==0
    return trim(q[:-1])

def mobius(n):
    p,value=2,1
    while p*p<=n:
        if n%p==0:
            n//=p; value=-value
            if n%p==0: return 0
        p+=1
    return -value if n>1 else value

def single_cycle(r):
    ds=[(d,mobius(d)) for d in range(1,r+1) if r%d==0 and mobius(d)]
    out=[]
    for k in range(r):
        v=sum(mu*(-1 if (k+k//d)%2 else 1)*comb(r//d-1,k//d) for d,mu in ds)
        assert v%r==0
        out.append(v//r)
    return out

def main():
    counter_input=[1,1,1,1,3]
    counter_output=transfer(counter_input,2)
    assert unimodal(counter_input) and not log_concave(counter_input)
    assert counter_output==[1,1,2,4,7,8,7,7,9,3] and not unimodal(counter_output)
    checked=0
    for length in range(1,13):
        for values in product(range(4),repeat=length):
            P=list(values)
            if not any(P) or not interval_support(P) or not log_concave(P): continue
            checked+=1
            for order in range(1,9):
                result=transfer(P,order)
                assert all(x>=0 for x in result) and unimodal(result),(P,order,result)
            if length<=6:
                for order in range(1,5):
                    assert transfer(P,order)==direct_transfer(P,order),(P,order)
    actual_rows=0
    for r in range(3,25):
        P=single_cycle(r)
        if r!=6: assert log_concave(P),(r,P)
        for order in range(1,13):
            assert unimodal(transfer(P,order)),(r,order)
            actual_rows+=1
    print("finite log-concave inputs checked:",checked)
    print("actual single-cycle rows checked:",actual_rows)
    print("all orders 1..8 unimodal for every tested input")
    print("independent product-DP cross-checks passed for lengths <= 6")
    print("unimodal-only transfer fails at P=(1,1,1,1,3), s=2:",counter_output)

if __name__=="__main__": main()
