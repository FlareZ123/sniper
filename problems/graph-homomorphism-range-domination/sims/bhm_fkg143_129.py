#!/usr/bin/env python3
"""Exact scalar certificate for the FKG threshold-five theorem, Agent129.
All arithmetic is integer/Fraction. G/T slopes are fixed witnesses, not
optimization results assumed correct. The manuscript proves the unbounded
extension of each check at its indicated cutoff.
"""
from fractions import Fraction as F
from functools import lru_cache

CUTOFFS=[63,63,74,82,91,98,106,114,124,132,135,143,123,65,61,62,63,65,64,66,41]
# In each row, degrees start at 3. G/T use graph/tree chains and the slope
# 1+j/1000; B uses H2/H4; omitted trailing entries use Gamma >= 9.
WITNESSES=[
 'T118',
 'T117 T136',
 'G99 T130 G118',
 'G86 T121 T123 G84',
 'G86 G92 G88 G83 G80',
 'G66 G74 G77 G77 G77 G77',
 'G66 G74 G76 G77 G77 G77 B',
 'G66 G74 G76 G77 G77 B B B',
 'G66 G74 G76 G77 G77 B B B B',
 'G66 G74 G76 G77 B B B B B',
 'G65 G74 G76 B B B B B',
 'G65 G73 G76 B B B B B',
 'G38 G33 B B B B B',
 'B B B B B B',
 'B B B B B B',
 'B B B B B',
 'B B B B B',
 'B B B B',
 'B B B',
 'B B B',
 'B B',
]
@lru_cache(None)
def matpow(n,mat):
    if n==0:return (1,0,0,1)
    a,b,c,d=matpow(n-1,mat);e,f,g,h=mat
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h

@lru_cache(None)
def ratio(t,v,w):
    a,b,c,d=matpow(t,(2,1,1,2));A=v*w*a+v*b+w*c+d
    a,b,c,d=matpow(t,(2,1,1,1));B=v*w*a+v*b+w*c+d
    return F(A,B)

@lru_cache(None)
def blockbest(t,left,right):
    if not t:return F(1)
    return max([ratio(t,left,right)]+[ratio(i,left,2)*blockbest(t-i,2,right) for i in range(1,t)])

@lru_cache(None)
def chain(s,D):
    if s%2:return blockbest((s+1)//2,D,D)*blockbest(s//2,2,2)
    return blockbest(s//2,D,2)**2

def singleton(d,D):return 1+F(1,(1+D)**d+D**d)

def gamma(b,delta):
    a=delta-2
    return F(48,49)*max(F(10,9)**b,F(2**a*(2**(a+1)+1),3**(a+1))*F(10,9)**max(0,b-1-a))

def sufficient(P,G,w):
    assert P>=1
    B=G*(1+1/P)-w*w
    return B>=0 and B*B>=4*G*G/P

def check():
    counts={'G':0,'T':0,'B':0,'A':0};tested=0
    assert F(48,49)*F(10,9)**22>=9
    for b,(n,row) in enumerate(zip(CUTOFFS,WITNESSES),1):
        row=row.split();assert len(row)<=b
        row+=['A']*(b-len(row))
        for delta,witness in enumerate(row,3):
            G=gamma(b,delta);D=2**(delta-1);d0=max(n-3*b-2,0)
            if witness=='A':assert G>=9
            elif witness=='B':
                e=max(d0-1,0);assert e<=n-2
                P=max(F(4),F(256,289)*F(5,4)**e*(1+F(1,2**delta))**(n-2-e))
                assert sufficient(P,G,2),(b,delta,n,witness)
            else:
                c,E=(4*b+3,d0) if witness[0]=='G' else (2*b+1,max(n-8*b-2,0))
                u=singleton(delta,D);u2=singleton(2,D);a=1+F(int(witness[1:]),1000)
                f=F(1);k=F(1)
                for s in range(E+1):
                    f=max(f,chain(s,D)/u2**s)
                    k=min(k,f/a**s)
                P=k**c*a**E*u**n*(u2/u)**d0
                assert sufficient(P,G,1),(b,delta,n,witness)
            counts[witness[0]]+=1;tested+=1
        print('branch excess',b,'cutoff',n,'PASS',flush=True)
    assert tested==231 and max(CUTOFFS)==143
    print('PASS',tested,'profiles',counts,'universal cutoff',max(CUTOFFS))

if __name__=='__main__':check()
