"""Exact rational certificates for the ordinary radius>=2 Johnson gonality theorem.
Uses outward integer rounding of normalized T at denominator 2**40, never floats
for a decision. See the accompanying manuscript for the infinite regimes.
"""
from fractions import Fraction as F
from math import comb
SCALE=1<<40

def ceildiv(a,b):
    return (a+b-1)//b

def certify(n,k,s):
    t=k-s; h=n-k; N=comb(n,k)
    l=comb(h+s,s); b=comb(k,s); lp=comb(h+s-1,s-1)
    # Co-shadow count. q0=5 in the only exceptional sparse case (k,s)=(5,2).
    q0=min(k,6) if s==2 else s*(s+1)
    T=min(SCALE,ceildiv(SCALE*comb(k,s-1)*h,q0*b))
    for i in range(1,t+1):
        c=i*comb(s+i,s)*comb(h-i,s-1)
        z1=F(lp*i*(h+s+1),h-i+1)
        Ji=comb(k,s+i)*comb(h,i)
        z2=F(s*sum(comb(k,r+1)*comb(h,r) for r in range(i-1,i+s)),Ji)
        z=min(z1,z2)
        T=ceildiv(c*T*z.denominator+SCALE*z.numerator,(c-1)*z.denominator)
        M=comb(t,i)*comb(h+s,s+i)
        # Q <= (b/l)*(T/SCALE)/(1-N/((l-2)*M))*E.
        B=(l-2)*M
        if B>N and b*T*B<SCALE*l*(B-N):
            return i
    raise AssertionError((n,k,s,T))

# Exact endpoints for uniform estimates.
assert sum((F(4,i*(i+1)**2*(i+2)) for i in range(1,5)),F(0))+F(16,9*5*6*7)<F(3,7)
assert F(21,20)*(F(1,3)+F(3,7)+F(16,399)+F(64*20,399**2))<F(9,10)
x=F(4,25)
assert F(3,10)+F(1,3)+F(3,4)*x+3*x*x+15*x**3<F(9,10)
assert F(6,25)+F(1,4)+F(4,9)*x+x*x/(1-x)+5*x**3/(1-x)+20*x**4<F(9,10)
assert F(135,134)*F(9,10)<F(49,50)
for s in (14,15):
    m=s//2
    assert F(2**(s-1)*(s+m+1),(s-1)*comb(s+m+1,s))<F(1,18)
assert F(196,195)*F(7,9)<F(27,29)

counts=[0,0]; max_shell=0
for k in range(5,20):
    for n in range(2*k,3*k):
        max_shell=max(max_shell,certify(n,k,2)); counts[0]+=1
for s in range(3,14):
    for k in range(2*s+1,6*s):
        for n in range(2*k,3*k):
            max_shell=max(max_shell,certify(n,k,s)); counts[1]+=1
print('all finite certificates passed:',counts,'total',sum(counts),'max selected shell',max_shell)
