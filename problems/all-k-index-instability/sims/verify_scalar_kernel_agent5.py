#!/usr/bin/env python3
"""Direct product/maximality certificates for arbitrary solvable kernels."""
import sys
from math import gcd

E={1,2,3,4,5,7}
def prime(n):return n>=2 and all(n%d for d in range(2,int(n**.5)+1))
def order(a,p):return next(r for r in range(1,p) if pow(a,r,p)==1)
def threshold(p):return min(a+2*((p+a-1)//a)-1 for a in range(1,p+1))
def minimal_unstable(d):return d not in E and all(e in E for e in range(1,d) if d%e==0)

def check(A,B,C,n,mul,k):
    assert len(set(A))==len(A)==k and len(B)!=len(C)
    assert all(0<=x<n for x in A+B+C)
    for X in (B,C):
        assert len(set(X))==len(X)
        AB={mul(a,b) for a in A for b in X}
        assert len(AB)==len(A)*len(X)
        assert all(any(mul(a,g) in AB for a in A) for g in range(n))

def semidirect(p,d,a):
    return lambda x,y: p*((x//p+y//p)%d)+(x%p+pow(a,x//p,p)*(y%p))%p

def required():
    cases={}
    for p in range(5,67):
        if not prime(p):continue
        lo=4 if p<13 else max(4,p//3+1)
        hi=min(p,threshold(p)-1)
        for d in range(6,67):
            if not minimal_unstable(d):continue
            for r in range(3,gcd(p-1,d)+1):
                if (p-1)%r or d%r:continue
                a=min(a for a in range(2,p) if order(a,p)==r)
                for k in range(lo,hi+1):cases[p,d,r,k]=a
    return cases

def verify(stream):
    exp=required();seen=set()
    assert len(exp)==300 and len({x[:3] for x in exp})==84
    for line in stream:
        fields=[list(map(int,s.split())) for s in line.strip().split('|')]
        (p,d,r,a,k),A,B,C=fields
        key=p,d,r,k
        assert key in exp and exp[key]==a and key not in seen
        seen.add(key)
        check(A,B,C,p*d,semidirect(p,d,a),k)
    assert seen==set(exp)
    for p in range(67,73):assert (p+5)//6+11<=p//3+1
    print('300 scalar rows in 84 parameter groups PASS')
    check([0,1,3],[0,8,13],[0,4,6,10,12,16],18,semidirect(3,6,2),3)
    check([0,23,2],[0,30,1,11,36,40,24,17,37,10,29,25],[0,37,31,16,15,28,6,38,10,3,26],42,semidirect(7,6,3),3)
    print('two cyclic-quotient triple exceptions PASS')
    def mul150(x,y):
        i,a=divmod(x,25);u,v=divmod(a,5)
        j,b=divmod(y,25);s,t=divmod(b,5)
        for _ in range(i):s,t=-t,(s+t)%5
        return 25*((i+j)%6)+5*((u+s)%5)+(v+t)%5
    rows=[
      (3,[0,3,67],[0,7,13,14,15,19,22,23,25,29,35,36,40,41,46,51,59,60,65,71,78,83,88,89,98,103,110,111,123,124,125,126,135,149],[0,4,9,13,17,28,30,31,35,36,42,47,51,55,59,61,70,71,75,82,89,94,96,97,108,109,119,120,124,126,127,133,134,137,140,145,146]),
      (11,[0,7,28,55,56,62,72,95,99,134,144],[0,68,83,102,126,142],[0,19,39,63,68,85,142]),
      (12,[0,10,14,16,24,55,59,72,81,106,111,141],[0,66,91,149],[0,28,36,41,118]),
      (13,[0,11,30,34,41,45,53,54,59,76,78,114,119],[0,94,138,148],[0,27,55,69,138])]
    for k,A,B,C in rows:check(A,B,C,150,mul150,k)
    print('four irreducible F5^2 x C6 cases PASS')
if __name__=='__main__':verify(sys.stdin)
