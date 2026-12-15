#!/usr/bin/env python3
"""Independent exact coefficient recurrence and quantitative asymptotic diagnostics."""
import math

def recurrence_rows(nmax):
    a,b=[1],[1,1]
    yield 0,a
    if nmax==0:return
    yield 1,b
    for n in range(2,nmax+1):
        c=[0]*(n+1)
        for k,x in enumerate(b):
            c[k]+=2*x
            c[k+1]+=x
        for k,x in enumerate(a):
            c[k+1]-=x
        a,b=b,c
        yield n,b

def compositions(n):
    if n==0:
        yield ()
    else:
        for first in range(1,n+1):
            for rest in compositions(n-first):
                yield (first,)+rest

def independent_interval_row(n):
    # Each length-one part contributes z+1; longer parts contribute 1.
    r=[0]*(n+1)
    for parts in compositions(n):
        k=parts.count(1)
        for j in range(k+1):
            r[j]+=math.comb(k,j)
    return r

def independent_transfer(n):
    # Two polynomial states; multiply a row vector by [[z+1,1],[1,1]].
    a,b=[1],[0]
    for _ in range(n):
        x=[0]*(len(a)+1)
        y=[0]*(len(a)+1)
        for i,v in enumerate(a):
            x[i]+=v
            x[i+1]+=v
            y[i]+=v
        for i,v in enumerate(b):
            x[i]+=v
            y[i]+=v
        a,b=x,y
    return a

def main():
    s=math.sqrt(5)
    mu=(5-s)/10
    v=3*s/25
    dstar=s/5-17/30
    B=-2/3+487*s/3240
    C=1/math.sqrt(2*math.pi*v)
    fib_prev,fib=0,1
    max_scaled_error=0.0
    max_displacement=0.0
    for n,row in recurrence_rows(1500):
        assert len(row)==n+1 and all(c>0 for c in row) and row[-1]==1
        if n<=12:
            assert row==independent_interval_row(n)==independent_transfer(n),(n,row)
        assert sum(row)==fib,(n,sum(row),fib)
        fib_prev,fib=fib+fib_prev,2*fib+fib_prev  # advance F_(2n), F_(2n+1)
        if n>=50:
            tau=max(row)
            center=n*mu+dstar
            D=abs(center-round(center))
            asymptotic=B-D*D/(2*v)
            empirical=n*(tau/sum(row)*math.sqrt(n)/C-1)
            err=abs(empirical-asymptotic)
            max_scaled_error=max(max_scaled_error,n*err)
            modes=[k for k,a in enumerate(row) if a==tau]
            max_displacement=max(max_displacement,max(abs(k-n*mu) for k in modes))
            # Loose regression checks for the proven limiting formula, not a proof.
            assert err<5/n,(n,err)
            assert all(abs(k-n*mu)<2 for k in modes),(n,modes)
            if n in [50,100,200,500,1000,1500]:
                print(f"n={n} modes={modes} relative correction={empirical:.9f} prediction={asymptotic:.9f} residual*n={n*err:.6f}")
    print(f"C={C:.15f}; max n-scaled correction residual={max_scaled_error:.6f}; max mode displacement={max_displacement:.6f}")
    print("Exact interval and transfer checks through n=12, row sums through n=1500, and asymptotic regression checks passed.")

if __name__=="__main__":
    main()
