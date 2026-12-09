#!/usr/bin/env python3
"""Exact terminal two-nontrivial-part certificate, stdlib only.

A polynomial sign certificate proves an unbounded tail for every fixed
even b>=4. A finite prefix is checked by monotonicity of the product ratio.
"""
from math import comb, prod
import argparse


def mul_quadratic(p, c):
    q = [0] * (len(p) + 2)
    for i, t in enumerate(p):
        q[i] += c*t
        q[i+1] += t
        q[i+2] += t
    return q


def trim(p):
    while p and not p[-1]:
        p.pop()
    return p


def poly_b_l(b, L):
    # g(a)=prod(a^2+a+2(j-L)); Q=(a-b)g(a)-(a+b)g(-a)
    g=[1]
    for j in range(1,b+1):
        g=mul_quadratic(g,2*(j-L))
    # Q is even; use A=a^2 to halve degree.
    return trim([2*((g[2*i-1] if i else 0)-b*g[2*i]) for i in range(b+1)])


def shifted(p, A):
    # Coefficients of p(A+X), exact Horner evaluation in Z[X].
    q=[]
    for c in reversed(p):
        if q:
            q=[A*q[0]+c]+[A*q[i]+q[i-1] for i in range(1,len(q))]+[q[-1]]
        else:
            q=[c]
    return q


def cert(b):
    assert b>=4 and b%2==0
    L=(b+1)*(b+2)//6
    p,q=poly_b_l(b,L),poly_b_l(b,L+1)
    delta=6*L-(b+1)*(b+2)
    if delta:
        assert len(p)==b and 3*p[-1]==2*b*delta
    else:
        assert len(p)==b-1 and 45*p[-1]==-8*b*(b*b-1)*(b*b-4)
    assert len(q)==b and 3*q[-1]==2*b*(delta+6)
    assert p[-1]<0<q[-1]
    def good(a):
        return all(x<0 for x in shifted(p,a*a)) and all(x>0 for x in shifted(q,a*a))
    low=b-1;hi=b+1
    while hi*(hi-1)//2 <= L+1 or not good(hi):
        low=hi;hi=2*hi+1
    while hi-low>2:
        mid=(low+hi)//2
        if mid%2==0:mid+=1
        if mid==hi:break
        if mid*(mid-1)//2 > L+1 and good(mid):hi=mid
        else:low=mid
    assert hi%2 and hi*(hi-1)//2>L+1 and good(hi)
    return hi,L


def eval_diff(a,b,u):
    return (a-b)*prod(u+a+j for j in range(1,b+1))-(a+b)*prod(u+j for j in range(1,b+1))


def solve_fixed_pair(a,b):
    assert a>b>=2 and a%2==1 and b%2==0
    if eval_diff(a,b,0)<0:return None
    if eval_diff(a,b,0)==0:return 0
    low,hi=0,a*a
    while eval_diff(a,b,hi)>0:hi*=2
    while hi-low>1:
        mid=(low+hi)//2
        if eval_diff(a,b,mid)>0:low=mid
        else:hi=mid
    return hi if eval_diff(a,b,hi)==0 else None


def binom(n,j):return comb(n,j) if 0<=j<=n else 0


def literal(a,b,u):
    k=a+b+u; L=k-2+u; x=k-2
    return sum((-1)**((a+1)*i+(b+1)*j)*binom(L,x-i*a-j*b) for i in (0,1) for j in (0,1))


def diag():
    cnt=0
    for a in range(2,24):
      for b in range(2,24):
       for u in range(20):
        v=literal(a,b,u)
        if a%2 and not b%2:
            assert (v==0)==(a>b and eval_diff(a,b,u)==0),(a,b,u,v)
        elif b%2 and not a%2:
            assert (v==0)==(b>a and eval_diff(b,a,u)==0),(a,b,u,v)
        else:
            assert (v>0 if a%2 else v<0),(a,b,u,v)
        cnt+=1
    for a in range(3,100,2):assert solve_fixed_pair(a,2)==a*(a-1)//2-2
    print('PASS literal coefficient comparisons:',cnt, '; b=2 formula: 49 cases')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-b',type=int,default=80);args=parser.parse_args()
    diag();count=0;roots=[];table=[]
    for b in range(4,args.max_b+1,2):
        cutoff,L=cert(b)
        sols=[]
        for a in range(b+1,cutoff,2):
            count+=1
            u=solve_fixed_pair(a,b)
            if u is not None:sols.append((a,b,u))
        table.append((b,cutoff,len(sols)));roots.extend(sols)
    print('b, certified first excluded odd a, solutions in prefix:')
    for row in table:print(*row)
    print('Finite prefix pairs:',count,'; all solutions:',roots)


if __name__=='__main__':main()
