"""Exact scalar checks for uniform-P4 common-apex blocks, Agent 100."""
from math import comb
from fractions import Fraction

def top_base(a,h):
    term=top=1
    k=a+h
    for c in range(1,a+1):
        x=term*(a-c+1)*(k-c+1)*2
        assert x%c==0
        term=x//c;top+=term
    return top,term

def S(a,h):
    t,b=top_base(a,h)
    return Fraction(t,b)

for h in range(1,21):
    for a in range(0,51):
        assert S(a+1,h)==S(a,h)+S(a,h+1)/ (2*(h+1))
print('increment identity:',20*51,'exact pairs')
for d in range(2,51):
    h=2*d+1;t=(d*h-1).bit_length();a=4*(h+t)*t+t-1
    top,b=top_base(a,h)
    assert top>=d*h*b
    assert h-1>=2*d
print('deep adjacent valleys: 49 explicit depths')
for h in (4,8,12,16,20,24,32):
    lo=0;hi=8*h*h+h-1
    while lo<hi:
        m=(lo+hi)//2;t,b=top_base(m,h)
        if t>=((1<<h)-1)*b:hi=m
        else:lo=m+1
    a=lo;top,b=top_base(a,h)
    assert top>=((1<<h)-1)*b
    t0,b0=top_base(a-1,h);assert t0<((1<<h)-1)*b0
    assert top*2*(h+1)<((1<<h)-1)*b*(2*(h+1)+1)
    v=[top]+[b*comb(h,j) for j in range(1,h+1)]
    w=[sum(v[i]*v[j-i] for i in range(max(0,j-h),min(j,h)+1)) for j in range(2*h+1)]
    if h==24:
        assert w[0]>2*w[1] and w[12]>2*w[1]
        q=min(range(13,24),key=lambda j:w[j])
        assert w[12]>2*w[q] and w[24]>2*w[q]
        print('three separated peaks h=24 a=',a,'at 0,12,24, valleys 1,',q)
    print('balanced',h,a)
