"""Integer spectral certificate for averaged pseudoline deletion coding.

Usage: python spectral_cert.py [first_degree] [last_degree]
All entries, vector iterations, comparisons, and overflow bounds are exact.
"""
from fractions import Fraction as F
import numpy as np
import sys

A,B,C,E,G=F(39354,10000),F(0),F(12486,100000),F(-56736,10000),F(2652,100000)
PHI=tuple(F(v,10000) for v in [0, 0, 0, 0, 0, -9, 0, -106, -133, -241, -297, -411, -489, -609, -695, -814, -906, -1022, -1114, -1225, -1315, -1420, -1505, -1602, -1682, -1774, -1915, -3551])
assert all(v<=0 for v in PHI)
def phi(d): return PHI[min(30,d)-3] if d>=3 else F(0)
SCALE=10**6
VSCALE=10**5
XSCALE=10**15
LN2LOW=693147180559945
I64=2**63-1
ln2lower=2*sum((F(1,3)**(2*j+1)/(2*j+1) for j in range(20)),F(0))
assert F(1,2)<F(LN2LOW,XSCALE)<ln2lower

def upper_entry(rhs):
    # Upper bound on SCALE*2**(-rhs), using the positive exp series.
    assert rhs>=0
    m=rhs.numerator//rhs.denominator
    f=rhs-m
    x=(f.numerator*LN2LOW)//f.denominator
    term=total=XSCALE
    for j in range(1,21):
        term=term*x//(XSCALE*j)
        total+=term
    num=SCALE*XSCALE
    den=(1<<m)*total
    return (num+den-1)//den

def verify(d):
    # delta=k-u ranges from -1 to 2. r is cyclic edge distance.
    table=np.zeros((d,4),dtype=np.int64)
    for r in range(1,d):
        l,h=r+2,d-r+2
        for delta in range(-1,3):
            rhs=A+B*(d+4)+C*delta+E*(F(1,l)+F(1,h))+G*(max(0,F(l)-F(13,2))+max(0,F(h)-F(13,2)))+phi(l)+phi(h)-phi(d)
            table[r,delta+1]=upper_entry(rhs)
    max_steps=0
    for a in range(1,d//2+1):
        b=d-a
        i=np.arange(a,dtype=np.int64)[:,None]
        j=np.arange(b,dtype=np.int64)[None,:]
        r=a+j-i
        delta=((0<i)&(i<a-1)).astype(np.int64)+((0<j)&(j<b-1)).astype(np.int64)-int(a==1)-int(b==1)
        U=table[r,delta+1]
        assert U.min()>0
        # All int64 dot-products below are nonnegative, so the final-sum
        # upper bound also bounds every intermediate partial sum.
        mx=int(U.max())
        assert a*b*mx*mx*VSCALE<=I64
        assert SCALE*SCALE*VSCALE<=I64
        v=np.full(a,VSCALE,dtype=np.int64)
        for step in range(100):
            z=U@(U.T@v)
            if np.all(z<=SCALE*SCALE*v):
                max_steps=max(max_steps,step+1)
                break
            m=int(z.max())
            v=np.array([max(1,int(s)*VSCALE//m) for s in z],dtype=np.int64)
            assert 0<v.min() and v.max()<=VSCALE
        else:
            raise AssertionError((d,a,b,'spectral certificate not found'))
    return d//2,max_steps

# Analytic tail d>=220; potential loss at most its minimum after the capped term cancels.
assert A+B*224-C+E*(F(1,3)+F(1,221))+G*211+min(PHI)>7
assert F(220,2)<128
assert B+G>F(2,220)
assert (A+F(19,2)*B+E/2+G)/2<F(567 if G==0 else 563,1000)

lo=int(sys.argv[1]) if len(sys.argv)>1 else 3
hi=int(sys.argv[2]) if len(sys.argv)>2 else 219
assert 3<=lo<=hi<=219
count=steps=0
for d in range(lo,hi+1):
    n,s=verify(d)
    count+=n;steps=max(steps,s)
print('PASS: degrees',lo,hi,'matrices',count,'max iterations',steps,'exponent',(A+F(19,2)*B+E/2+G)/2)
