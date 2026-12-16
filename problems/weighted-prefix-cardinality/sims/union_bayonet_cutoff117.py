from fractions import Fraction as F
from itertools import product
p=F(2,3);q=1-p
def opp(x):return 'b' if x=='a' else 'a'
def mass(w):return p**w.count('a')*q**w.count('b')
def pressure(w,T=10000):
    z=mass(w)
    S=sum(mass(w[-d:]) for d in range(1,len(w)) if w[d:]==w[:-d])
    return T*z*(1-F(T-1,2)*z-S)/(T+len(w)-1)
def patterns():
    for x,u,l,r in product('ab','ab',(2,3),(2,3)):
        y,v=opp(x),opp(u)
        w=y*3+x*(l+1)+y*3
        if x!=u:w+=x*3
        w+=u*(r+1)+v*3
        yield w
    for x,r,z in product('ab',(2,3),'ab'):
        y=opp(x)
        yield y*3+x*(r+1)+y*3+x*3+y*2+x+z+opp(z)
W=list(patterns());assert len(W)==24
D,w=min((pressure(w),w) for w in W)
assert D==F(3961254799360000,13534183359365707739691)
assert D*3**17>35
E=min(h*p**(2*h+2)/(18*(1-p**(2*h))) for h in range(1,5))
assert E==F(2048,510705)
assert (E-p**12/2-25*q**12)*3**12==F(366663,6305)>25
print('patterns',len(W),'minimum',D,w,'small-a',E)
