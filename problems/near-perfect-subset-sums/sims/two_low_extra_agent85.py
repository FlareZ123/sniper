#!/usr/bin/env python3
"""Finite certificates and exact checks for Theorem N (not the analytic proof)."""
from collections import Counter
from fractions import Fraction as F
from math import gcd

def clean(a):
    return {k:v for k,v in a.items() if v}

def add(a,b,m=1):
    c=a.copy()
    for k,v in b.items(): c[k]=c.get(k,0)+m*v
    return clean(c)

def mul(a,b):
    c={}
    for k,v in a.items():
        for l,w in b.items(): c[k+l]=c.get(k+l,0)+v*w
    return clean(c)

def flip(a): return {-k:v for k,v in a.items()}
def C(k): return dict(Counter([k,-k]))
def R(ps,ns):
    p={}
    for k in ps:p=add(p,C(k))
    for k in ns:p=add(p,C(k),-1)
    return p

def q(s,t,h,v):
    D=t*t-v*v-(v-s)**2; E=t**4-v**4-(v-s)**4
    return F(2*E,D)-v*v-3*t*t-h*h

def n(s,t,a,c):
    h=a+c-s
    return (q(s,t,h,c)/a-q(s,t,h,a)/c)/(a-c)

def verify_eq(S,a,RHS):
    return add(mul({-a:1,0:-1},S),mul({a:1,0:-1},flip(S)))==RHS

def main():
    tested=0;good=[]
    for c in range(1,9,2):
        for u in range(2,9,2):
            for t in range(2,9,2):
                if t==u or gcd(c,u,t)!=1:continue
                tested+=1
                gs=[gcd(c,t-u),gcd(c,t+u),gcd(u,t-c),gcd(u,t+c)]
                e=int(c%6==3 and u%12 in (2,10) and t%12 in (4,8))
                if sum(gs)-2+4*e==2*max(c,u,t): good.append((t,c,u))
    assert tested==48 and good==[(4,3,2)]
    K={4:1,-4:1,3:-1,-3:-1,2:-1,-2:-1,0:2}
    assert {k+4:v for k,v in K.items()}==mul(mul({2:1,1:-2,0:1},{2:1,1:1,0:1}),{4:1,2:-1,0:1})
    tab=[n(s,4,a,3) for s,a in [(1,1),(1,5),(1,-3),(5,5),(5,9),(5,1)]]
    assert tab==[-24,12,F(4,9),4,F(8,9),-32]
    S1={10:1,8:2,7:1,6:1,5:1,3:1,0:1,-2:1,-3:1,-5:1,-7:1}
    S5={10:1,9:-1,8:2,7:-1,5:2,4:-2,3:2,1:-2,0:2,-1:-1,-3:1,-4:-1,-5:1,-7:1}
    assert verify_eq(S1,5,R([1,2,12],[6,7,8]))
    assert verify_eq(S1,3,R([5,4],[7,8]))
    assert verify_eq(S5,5,R([1,2,12],[6,3,8]))
    assert verify_eq(S5,3,R([9,1,4],[5,3,8]))
    assert sum(S1.values())==12 and S1[0]>0
    assert sum(S5.values())==4 and min(S5.values())<0
    for N in range(2,102,2):
        S={2:2,**{-r:1 for r in range(1,N-1)}}
        assert verify_eq(S,1,R([N-1,1],[2,2]))
        assert verify_eq(S,1-N,R([N+1,N+1],[2,2]))
    assert verify_eq({-2:2},1,R([3,3],[2,2]))
    assert verify_eq({-2:2},-1,R([1,1],[2,2]))
    print('primitive triples:',tested,'cyclotomic:',good,'moment table:',tab)
    print('exceptional Laurent certificates and 50 even-N sign-family identities: PASS')
if __name__=='__main__':main()
