from fractions import Fraction as F
from math import comb

def mul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): out[i+j]+=x*y
    return out

def power(p,n):
    out=[F(1)]
    for _ in range(n): out=mul(out,p)
    return out

def moment(i):
    return F(comb(i,i//2),2**i) if i%2==0 else F(0)

def coeff_bound(n,a,b,t):
    c=n-a-b
    assert c>=1 and c%2
    p=mul(mul(power([1,1],a),power([1,-1],b)),power([-t,1],c+1))
    return 2**n*sum(x*moment(i) for i,x in enumerate(p))

def target(n): return F(comb(2*n,n-1),n*n)

def ratio(n): return F(15*n,(2*n-3)*(2*n-1))

cases=[(7,0,0,F(0),35),(6,1,0,F(0),20),(5,1,1,F(0),2),
       (9,2,0,F(0),266),(6,2,1,F(0),4),(5,2,2,F(0),2),
       (4,1,0,F(1,2),3),(5,2,0,F(1,2),3),(7,2,0,F(1,2),9)]
for n,a,b,t,expected in cases:
    val=coeff_bound(n,a,b,t)
    assert val==expected and val<target(n),(n,a,b,t,val,target(n))
    print(n,a,b,t,val,target(n))
assert coeff_bound(3,0,0,F(0))==3>target(3)
assert coeff_bound(5,0,0,F(0))==10>target(5)
assert 4*2**15/target(15)<ratio(15)
assert comb(30,14)==145422675
print('PASS: 9 exact evaluations, 2 exceptions, uniform-ratio base')
