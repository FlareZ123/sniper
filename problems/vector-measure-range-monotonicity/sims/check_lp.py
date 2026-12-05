import math
from fractions import Fraction

def witness(p):
    k=max(1,math.ceil(math.log2(max(1,32/p))/(p-2)))
    t=2.0**(-k)
    m=4*2**k
    if m>1000000:
        print(p, 'k=',k,'m=',m,'analytic certificate only'); return
    alpha=1/m**2; beta=t/m
    base=plus=0.
    for i in range(m):
        s=-1+(2*i+1)/m
        base+=(1+abs(s)**p)**(1/p)/m
        plus+=(1+abs(s)**p+t**p)**(1/p)/m
    gap=2*base+beta-2*plus-2*alpha
    assert gap >= t*t/16-1e-12,(p,gap,t*t/16)
    print(p, 'k=',k,'m=',m,'gap=',gap,'guaranteed=',t*t/16)

for p in (2.1,2.5,3,4,5,8,16,32,64,100): witness(p)

# Exact rational support inequality on a diagnostic grid, not a proof.
m=8; t=Fraction(4,m); alpha=Fraction(1,m*m); beta=t/m
count=0
for a in range(-10,11):
    for b in range(-10,11):
        for c in range(-10,11):
            # integer arithmetic after clearing common denominator m
            total=0
            for i in range(m):
                s=-m+2*i+1
                for dot in (s*b+m*c,m*b+s*c):
                    total+=abs(dot+4*a)+abs(dot-4*a)-2*abs(dot)
            F=Fraction(total,2*m*m)
            assert F+alpha*(abs(b)+abs(c))>=beta*abs(a),(a,b,c,F)
            count+=1
print('exact support diagnostic passed',count,'directions')
