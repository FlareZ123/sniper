#!/usr/bin/env python3
"""General central-defect family, arithmetic certificates and direct cycles."""
from math import gcd
from random import Random
from defect_stripe_agent50 import theory, primal

def sufficient(n,r,s):
    if n%4!=1 or r%4!=3 or not (3<=r<s and s%2==1 and r+s<=(n-1)//2):return False
    if gcd(n,r)!=1 or gcd(r,s)!=1 or (n-2*s)%r:return False
    c=(n-2*s-r)//(2*r);Q=(2*s+r+3)//4
    assert c%2==0 and 4*Q==2*s+r+3
    k=(s+(r-1)//2)//r
    return k%2==0 and gcd(Q,c)==2

def main():
    R=Random(5012689);arbitrary=explicit=0
    for _ in range(12000):
        r=R.randrange(3,180,4);s=R.randrange(r+2,500,2)
        if gcd(r,s)!=1:continue
        c=2*R.randrange(1,30);n=2*s+r*(2*c+1)
        if not sufficient(n,r,s):continue
        eta=[int(i==0) for i in range(-(r-1)//2,(r+1)//2)]
        res,f=theory(n,r,s,eta)
        assert res is not None and res[-1] and res[0]==1,(n,r,s,res)
        if arbitrary%10==0:assert primal(n,r,s,f)==1
        arbitrary+=1
    for _ in range(4000):
        r=R.randrange(3,200,4);A=R.randrange(15);v=R.randrange(2*A+2,2*A+50)
        if gcd(r*A+(r+1)//2,v-2*A-1)!=1:continue
        s=4*r*A+(3*r+1)//2;n=4*r*v+1
        assert sufficient(n,r,s),(n,r,s,A,v)
        eta=[int(i==0) for i in range(-(r-1)//2,(r+1)//2)]
        res,f=theory(n,r,s,eta);assert res is not None and res[-1]
        if explicit%20==0:assert primal(n,r,s,f)==1
        explicit+=1
    print(f'{arbitrary} arbitrary-phase certificates; {explicit} explicit growing-direction certificates: PASS')
if __name__=='__main__':main()
