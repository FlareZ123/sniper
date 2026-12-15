#!/usr/bin/env python3
"""Exact independent checks of weighted quotient, singular ranks and Smith powers."""
from collections import Counter
from math import prod
from count321_agent46 import avoiders, std, cat
from overlap321_binary_agent46 import (highword, pending, trace_powers, empty_paths,
    determinant_coefficients, bareiss, rank_exact, right_multiply)


def weight(mask,z):
    return prod(z[i] for i in range(len(z)) if mask>>i&1)


def weighted_q(z):
    n=len(z); F=(1<<n)-1; exc={(1<<j)-1 for j in range(n)}
    def canon(m): return F if m in exc else m
    rows={}
    for m in range(1<<n):
        if m in exc: continue
        row=Counter({canon(((m<<1)|1)&F):1})
        rem,u=m,0
        while rem:
            bit=rem&-rem; rem-=bit; u+=bit
            row[canon((u<<1)&F)] += weight(u,z)
        rows[m]=Counter({j:a for j,a in row.items() if a})
    return rows


def weighted_graph(z):
    n=len(z); ps=avoiders(n); ix={p:i for i,p in enumerate(ps)}
    rows={i:Counter() for i in range(len(ps))}
    for p in avoiders(n+1):
        a,b=ix[std(p[:-1])],ix[std(p[1:])]
        rows[a][b]+=prod(z[j-1] for j in range(1,n+1) if p[n-j]>p[n])
    return ps,rows


def dense(rows):
    ss=sorted(rows)
    return [[rows[i].get(j,0) for j in ss] for i in ss]


def indexed(rows):
    ss=sorted(rows); ix={v:i for i,v in enumerate(ss)}
    return [Counter({ix[j]:v for j,v in rows[i].items() if v}) for i in ss]


def eps(n): return -1 if n<=2 else 1


def generic_det(z):
    n=len(z)
    if n==1:return 1+z[0]
    return (-1)**n*eps(n)*(1+z[-1])**n*z[-1]**((1<<(n-1))-n)*prod(x**(1<<(n-2)) for x in z[:-1])


def signed_lead(z):
    n=len(z)
    if n==1:return 0,1
    return (1<<n)-2*n+1,(-1)**n*eps(n)*prod(x**((1<<(n-2))-i) for i,x in enumerate(z[:-1],1))


def zero_lead(z):
    n=len(z); m=n-1
    if n==1:return 1,-1
    if m==1:return 2,-z[0]
    k=m//2; t=z[-2]
    base=eps(m)*prod(x**(1<<(m-2)) for x in z[:-2])
    if m%2:return (1<<m)-k,base*t**((1<<(m-1))-m+k+1)
    return (1<<m)-k,base*t**((1<<(m-1))-m+k)*(k*t+k+1)


def check_coeff(rows,degree,lead):
    c=determinant_coefficients(trace_powers(rows,len(rows)),len(rows))
    assert all(x==0 for x in c[degree+1:]),(degree,c[-10:])
    assert c[degree]==lead,(degree,lead,c[degree])
    return c


def identity(n):return [[int(i==j) for j in range(n)] for i in range(n)]


def v2(x,cap):
    return (x&-x).bit_length()-1 if x else cap


def smith_2(a,cap):
    """Truncated exact 2-adic Smith valuations, independent pivot elimination."""
    mod=1<<cap; a=[[x%mod for x in row] for row in a]
    rows=len(a); cols=len(a[0]); out=[]
    for k in range(min(rows,cols)):
        pivot=None; val=cap
        for i in range(k,rows):
            for j in range(k,cols):
                v=v2(a[i][j],cap)
                if v<val:
                    pivot=(i,j);val=v
                    if v==0:break
            if val==0:break
        if pivot is None:
            out += [cap]*(min(rows,cols)-k);break
        i,j=pivot
        a[k],a[i]=a[i],a[k]
        if j!=k:
            for row in a: row[k],row[j]=row[j],row[k]
        b=1<<val
        u=pow(a[k][k]//b,-1,mod)
        a[k]=[(x*u)%mod for x in a[k]]
        assert a[k][k]==b
        for i in range(k+1,rows):
            c=a[i][k]//b
            assert a[i][k]%b==0
            if c:
                a[i][k:]=[(x-c*y)%mod for x,y in zip(a[i][k:],a[k][k:])]
            assert a[i][k]==0
        out.append(val)
    return out


def rank2(rows):
    basis={}
    for r in rows:
        while r:
            k=r.bit_length()-1
            if k not in basis:basis[k]=r;break
            r^=basis[k]
    return len(basis)


def product2(a,b):
    out=[]
    for r in a:
        x=0
        while r:
            bit=r&-r;r-=bit;x^=b[bit.bit_length()-1]
        out.append(x)
    return out


def q_rank_pred(n,k,signed=False):
    N=(1<<n)-n
    if not signed:return N
    if n==1:return int(k==0)
    return N-min(k,n-1)


def m_rank_pred(n,k,signed=False):
    m=max(0,n-k); N=(1<<n)-n
    return q_rank_pred(n,k,signed)+cat(m)-(1<<m)+m


def weighted_pending(z):
    rows=pending(len(z))
    return {i:Counter({j:a*(1 if j&1 else weight(i,z)) for j,a in row.items()})
            if z else row for i,row in rows.items()}


def inv_support(n):
    """Over-approximation of exact inverse support, including every pole edge."""
    h,F=1<<(n-1),(1<<n)-1
    E={(1<<j)-1 for j in range(n)}
    rows=weighted_q([1]*n)
    def even_pre(u):
        if u not in E:return {u,h+u}
        return {h+((1<<j)-1) for j in range(u.bit_length()+1)}
    inv={}
    for m in rows:
        if m==F: inv[m]={h}
        elif m%2==0:inv[m]=even_pre(m//2)
        else:
            u=m//2; assert u not in E
            su=u; opts={u}
            while su:
                opts|=even_pre(su)
                su^=1<<(su.bit_length()-1)
            inv[m]=opts
    return inv


def main():
    for n in range(1,8):
        choices=[[i+2 for i in range(n)],[1]*n]
        for z in choices:
            Q=weighted_q(z)
            if n<=6:assert bareiss(dense(Q))==generic_det(z)
            if n<=6:
                ps,M=weighted_graph(z)
                assert trace_powers(Q,2*n+2)[1:]==trace_powers(M,2*n+2)[1:]
                for i,p in enumerate(ps):
                    observed=Counter()
                    for j,a in M[i].items():observed[highword(ps[j])]+=a
                    assert observed==Q[highword(p)]
        for t in [-1,0]:
            z=choices[0][:-1]+[t];Q=weighted_q(z)
            deg,lead=signed_lead(z) if t==-1 else zero_lead(z)
            check_coeff(Q,deg,lead)
            if n<=6:
                ps,M=weighted_graph(z)
                assert trace_powers(Q,2*n+2)[1:]==trace_powers(M,2*n+2)[1:]
            if n<=6:
                a=identity(len(Q));idx=indexed(Q)
                for k in range(n+2):
                    if t==-1: expected=q_rank_pred(n,k,True)
                    elif n==1 or n==2: expected=len(Q)
                    elif k==0:expected=len(Q)
                    else:expected=(1<<(n-1))-min(k-1,(n-1)//2)
                    assert rank_exact(a)==expected,(n,t,k)
                    a=right_multiply(a,idx)
            if t==-1 and n<=5:
                a=identity(len(M));idx=indexed(M)
                for k in range(n+2):
                    assert rank_exact(a)==m_rank_pred(n,k,True),(n,k)
                    a=right_multiply(a,idx)
        if n>=2:
            Q=weighted_q([1]*n)
            c=determinant_coefficients(trace_powers(Q,len(Q)),len(Q))
            assert all(x%(1<<n)==0 for x in c[-(n-1):])
            assert c[-1]==(-1)**len(Q)*generic_det([1]*n)
            if n<=6:
                cap=n*(2*n+1)+1;mod=1<<cap
                a=identity(len(Q));idx=indexed(Q);l=n-1
                for k in range(1,2*n+1):
                    a=[[x%mod for x in row] for row in right_multiply(a,idx)]
                    q,r=divmod(k,l)
                    expected=[0]*(len(Q)-l)+[n*q]*(l-r)+[n*(q+1)]*r
                    assert smith_2(a,cap)==expected,(n,k)
        print('weighted local quotient',n,'states',(1<<n)-n,flush=True)
    for n in range(1,9):
        ps,M=weighted_graph([1]*n)
        rows=[sum(1<<j for j,v in row.items() if v%2) for row in M.values()]
        a=[1<<i for i in range(len(M))]
        for k in range(n+2):
            assert rank2(a)==m_rank_pred(n,k,True),(n,k)
            a=product2(a,rows)
        print('original adjacency mod2',n,len(ps),flush=True)
    for n in range(2,12):
        inv=inv_support(n);h=1<<(n-1)
        for j in range(n):
            start=h+(1<<j)-1;reach={start}
            for k in range(1,n-1):
                reach={v for u in reach for v in inv[u]}
                assert start not in reach,(n,j,k)
    for s in range(7):
        z=[i+2 for i in range(s)]
        P=weighted_pending(z)
        expected=1 if s==0 else -z[0] if s==1 else eps(s)*z[-1]**(1<<(s-1))*prod(x**(1<<(s-2)) for x in z[:-1])
        assert bareiss(dense(P))==expected
        paths=empty_paths(P,8)
        for k in range(9):
            count=0
            for p in avoiders(k):
                inv=[j-i for j in range(k) for i in range(j) if p[i]>p[j]]
                if all(d<=s for d in inv):count+=prod(z[d-1] for d in inv)
            assert paths[k]==count,(s,k)
    print('PASS: weighted determinants, traces and literal fibers; signed and zero spectral degrees, exact and mod2 ranks, quotient Smith powers, inverse-cycle obstruction, weighted pending determinants and finite paths',flush=True)


if __name__=='__main__':main()
