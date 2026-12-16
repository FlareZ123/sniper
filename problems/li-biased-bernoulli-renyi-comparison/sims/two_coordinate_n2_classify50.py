#!/usr/bin/env python3
"""Exact rational classification of n1=2 two-coordinate block exceptions."""
from fractions import Fraction as Q
from math import comb,factorial
from functools import lru_cache
O=Q(1);Z=Q(0);ODDCAP=Q(16,25)
EVENCAP=Q(11)*Q(comb(10,5),2**10)**2
@lru_cache(None)
def F(x):
    if x>20:x=Q(20)
    r=O/sum(x**j/factorial(j) for j in range(17))
    return (O+2*r/(O-r**3))**2
def theta(ql,qh):
    return min(F(2*ql),Q(11,7)/ql*F(Q(49,10)/qh))
def co(b):return min(ODDCAP,2/(3+2*b))
def do(b):return co(b)*(O+b+Q(3,5)*b*b)
def odd_c(t):
    n=2*t+1
    return (n+1)*Q(comb(n,n//2),2**n)**2
for t in range(7):
    assert odd_c(t)<=ODDCAP-Q(1,5*(t+2)),t
# For t>=6, rational majorant f_t=16/25-1/(5(t+2)) is inductive:
# f_(t+1) - [(2t+3)^2/(4(t+1)(t+2))]f_t
# = (4t^2-15t-41)/[100(t+1)(t+2)^2(t+3)] >= 0.
assert 4*6**2-15*6-41>=0
assert 2*Q(3,4)*ODDCAP<1
assert 2*Q(3,4)*EVENCAP<1
def certify(s1,s2,kind,tail=False):
    high=O if tail else min(Q(1,4) if kind=='odd' else Q(1,11),O/s2)
    stack=[(Z,high,0)];visited=leaves=0
    while stack:
        l,h,dep=stack.pop();visited+=1
        if tail:
            a=O-(O-Q(s1,3))*(O-h)
            ql=Q(s1*s1,3)+20*l;qh=Q(s1*s1,3)+20*h
            if kind=='odd':
                E=Q(3,4)*ODDCAP
                D=E*(O+h/20+Q(3,5)*(h/20)**2)
            else:E=D=Q(3,4)*EVENCAP
        else:
            a=O-(O-Q(s1,3))*(O-s2*h)
            ql=Q(s1*s1,3)+s2*s2*l;qh=Q(s1*s1,3)+s2*s2*h
            if kind=='odd':E=Q(3,4)*co(l);D=Q(3,4)*do(h)
            else:E=D=Q(3,4)*EVENCAP
        if a*(E+D*theta(ql,qh))<=1:
            leaves+=1;continue
        assert dep<45,(kind,s1,s2,tail,l,h)
        mid=(l+h)/2;stack.extend([(l,mid,dep+1),(mid,h,dep+1)])
    return visited
for kind in ['odd','even']:
    count=0
    for s1 in [1,2]:
        for s2 in range(1,20):count+=certify(s1,s2,kind)
        count+=certify(s1,20,kind,True)
    print(kind,'infinite cases PASS',count,'nodes')
for n in [2,4,6,8]:
    M=3;N=n+1;p=[comb(n,k) for k in range(N)];bad=[]
    for s in range(1,M+1):
        for t in range(1,N+1):
            origins=M*N-max(M-s,0)*max(N-t,0)
            max_sum=max_atom=0
            for x in range(M):
                for y in range(N):
                    if x>=s and y>=t:continue
                    z=[];i=x;j=y
                    while i<M and j<N:
                        z.append(comb(2,i)*p[j]);i+=s;j+=t
                    max_sum=max(max_sum,sum(z));max_atom=max(max_atom,max(z))
            val=Q(origins*(max_sum**2+max_atom**2),4**(n+2))
            if val>1:bad.append((s,t,val))
    expected=[(1,1)] if n==2 else []
    expected += [(1,N),(2,N)]+[(3,t) for t in range(1,N+1)]
    assert [(s,t) for s,t,_ in bad]==expected,(n,bad)
    print('exception',n,len(bad))
print('ALL CLASSIFICATION CASES PASS')
