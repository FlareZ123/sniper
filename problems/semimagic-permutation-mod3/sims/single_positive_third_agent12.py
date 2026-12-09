#!/usr/bin/env python3
"""Exact checks of A12 single-positive template lift (MILP only finds choices).
Requires numpy, scipy >=1.9. No solver premise in the analytic proof.
"""
import argparse
import random
from collections import Counter
from fractions import Fraction
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import lil_matrix


def rep(x): return (x+1)%3-1

def residual(n, h, forced_e, rng):
    g=n-h
    # Force E rows; complete the other rows to the required margins mod 3.
    a=[[1]*n for _ in range(forced_e)]
    for row in a: row[rng.randrange(n)]=0
    target=[(2-g)%3]+[(2+g)%3]*(n-1)
    if forced_e==h:
        # All E rows: h=1 mod 3, all zeros in B is one valid choice.
        if h%3!=1: raise ValueError('all E impossible in this generator')
        a=[[0]+[1]*(n-1) for _ in range(h)]
    else:
        for _ in range(h-forced_e-1):
            mode=rng.randrange(5)
            weights=[(1,1,1),(1,8,1),(1,1,8),(8,1,1),(1,3,7)][mode]
            row=rng.choices([-1,0,1], weights=weights, k=n-1)
            row.append(rep(2-sum(row)))
            a.append(row)
        a.append([rep(target[j]-sum(row[j] for row in a)) for j in range(n)])
    assert all(sum(row)%3==2 for row in a)
    assert all(sum(row[j] for row in a)%3==target[j] for j in range(n))
    return a


def construct(a):
    h=len(a); n=len(a[0]); k=n//3; g=n-h
    assert n==3*k and h>=3 and n>=3*h+3
    e_rows=[]; demands={}; eligible=set(); posB=set()
    for i,row in enumerate(a):
        p=row.count(1); q=row.count(-1); z=row.count(0)
        d=(p-q+4)//3
        assert 3*d==p-q+4
        if p==n-1 and q==0:
            e_rows.append(i)
            if row[0]==1: posB.add(i)
        elif d>0:
            demands[i]=d
            L=(q+2*z-2)//3
            assert L>=0 and 3*L==q+2*z-2
            if row[0]==1: posB.add(i)
            eligible.update((i,j) for j in [j for j in range(1,n) if row[j]==0][:L])
    # One variable per residual positive or zero in C.
    items=[(i,j) for i in range(h) for j in range(1,n) if a[i][j]>=0]
    nr=n-1+len(demands)+bool(e_rows)
    M=lil_matrix((nr,len(items)),dtype=float)
    lo=[]; hi=[]
    for j in range(1,n):
        p=sum(a[i][j]==1 for i in range(h)); z=sum(a[i][j]==0 for i in range(h))
        H=(p+2*z+2)//3
        assert 3*H==p+2*z+2
        lo.append(H); hi.append(H)
    rowidx={i:n-1+t for t,i in enumerate(demands)}
    for i,d in demands.items(): lo.append(d-int(i in posB)); hi.append(np.inf)
    groupidx=n-1+len(demands)
    if e_rows:
        lo.append(len(e_rows)*(k+1)-sum(i in posB for i in e_rows)); hi.append(np.inf)
    E=set(e_rows)
    for j0,(i,j) in enumerate(items):
        M[j-1,j0]=1 if a[i][j]==1 else 2
        if i in demands and (a[i][j]==1 or (i,j) in eligible): M[rowidx[i],j0]=1
        if i in E and a[i][j]==1: M[groupidx,j0]=1
    sol=milp(np.zeros(len(items)),integrality=np.ones(len(items)),bounds=Bounds(0,1),constraints=LinearConstraint(M.tocsr(),lo,hi),options={'time_limit':30})
    assert sol.success, (sol.message,n,h,len(e_rows))
    x=np.rint(sol.x).astype(int)
    assert all(v in (0,1) for v in x)
    chosen={item for item,v in zip(items,x) if v}|{(i,0) for i in range(h) if a[i][0]==1}
    for j in range(1,n):
        p=sum(a[i][j]==1 for i in range(h)); z=sum(a[i][j]==0 for i in range(h))
        assert sum(1 if a[i][j]==1 else 2 for i in range(h) if (i,j) in chosen)==(p+2*z+2)//3
    # Rebalance E group while preserving selected E-positive count in each column.
    e_sel={i:{j for j in range(n) if (i,j) in chosen and a[i][j]==1} for i in e_rows}
    while e_rows:
        i=max(e_rows,key=lambda i:len(e_sel[i])); r=min(e_rows,key=lambda i:len(e_sel[i]))
        if len(e_sel[i])-len(e_sel[r])<=1: break
        j=next(j for j in e_sel[i]-e_sel[r] if a[r][j]==1)
        e_sel[i].remove(j); e_sel[r].add(j)
    assert all(len(e_sel[i])>=k+1 for i in e_rows)
    res=[row.copy() for row in a]
    for i,row in enumerate(a):
        p=row.count(1); q=row.count(-1); z=row.count(0); d=(p-q+4)//3
        if i in E:
            for j in sorted(e_sel[i])[:k+1]: res[i][j]-=3
        elif d>0:
            avail=[j for j in range(n) if (i,j) in chosen and (row[j]==1 or (i,j) in eligible)]
            assert len(avail)>=d
            for j in avail[:d]: res[i][j]-=3
        else:
            neg=[j for j in range(1,n) if row[j]==-1]
            assert len(neg)>=-d
            for j in neg[:-d]: res[i][j]+=3
    mass=lambda row:sum(max(0,x) for x in row)
    assert all(sum(row)==-4 and mass(row)<=2*k-2 for row in res)
    R=[sum(row[j] for row in res) for j in range(n)]
    A=(g+R[0]+4)//3
    F=[(g-4-R[j])//3 for j in range(1,n)]
    assert 0<=A<=g and all(0<=f<=g for f in F)
    assert 3*A==g+R[0]+4 and all(3*f==g-4-R[j] for j,f in enumerate(F,1))
    assert sum(F)-A==g*(k-2)
    tmp=[[1]+[-1]*(n-1) for _ in range(g)]
    ptr=0
    for j,f in enumerate(F,1):
        for l in range(f): tmp[(ptr+l)%g][j]=2
        ptr=(ptr+f)%g
    high=sorted(range(g),key=lambda i:sum(x==2 for x in tmp[i]),reverse=True)[:A]
    for i in high: tmp[i][0]=-2
    lift=tmp+res
    orig=[[1]+[-1]*(n-1) for _ in range(g)]+a
    assert all((lift[i][j]-orig[i][j])%3==0 for i in range(n) for j in range(n))
    assert all(sum(row)==-4 and mass(row)<=2*k-2 for row in lift)
    assert all(sum(col)==-4 and mass(col)<=2*k-2 for col in zip(*lift))
    return len(e_rows)


def scalar_checks(limit):
    count=0
    for k in range(4,limit+1):
        n=3*k
        for h in range(3,k):
            # Worst-case scalar margin with one exceptional row.
            delta=max(Fraction(0),Fraction(4,3)-Fraction(2*(n-1),3*h)+1)
            # delta <= (1-4/h)/3 if positive.
            assert delta<=max(Fraction(0),Fraction(h-4,3*h))
            for q in range(n+1):
                for z in range(n-q+1):
                    if (q+2*z)%3!=2 or (q,z)==(0,1): continue
                    p=n-q-z
                    e=min(max(0,z-1),(q+2*z-2)//3)
                    assert Fraction(2*p,h)+q+e>=Fraction(2*(n-4),h)+2
                    assert (Fraction(2*p,h)+q+e-4)/3-delta>=1
                    count+=1
    return count


def main():
    parser=argparse.ArgumentParser(); parser.add_argument('--cases',type=int,default=200); parser.add_argument('--seed',type=int,default=121207); parser.add_argument('--max-k',type=int,default=35); args=parser.parse_args()
    rng=random.Random(args.seed); stats=Counter(); boundary=0; beyond=0
    for case in range(args.cases):
        k=rng.randint(4,args.max_k); h=k-1 if case%2==0 else rng.randint(3,k-1)
        t=rng.randrange(h) if case%5 else min(1,h-1)
        if case%13==0 and h%3==1: t=h
        a=residual(3*k,h,t,rng)
        t_actual=construct(a); stats['none' if t_actual==0 else 'one' if t_actual==1 else 'multiple']+=1
        boundary+=h==k-1; beyond+=7*h>2*(3*k-1)
    print('MILP exact-output checks PASS',dict(stats),'boundary',boundary,'beyond_prior',beyond)
    print('scalar checks PASS',scalar_checks(25))

if __name__=='__main__': main()
