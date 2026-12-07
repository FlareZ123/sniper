from math import comb
from fractions import Fraction

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def N(t,h):
    z=C(2*t,t)
    U=C(2*t-h,t)
    return (2**h-1)*z+2**(2*h)*sum(C(2*t-h,k) for k in range(t,2*t-h+1))-2**h*U+sum(C(2*t+h,k) for k in range(t+1))
def Q(t,h):
    c=C(2*t,t)
    A=(h-1)*2**h+2
    B=A-h*(h+1)
    return 1-Fraction(1,2**h)-Fraction((A*t+B)*C(2*t-h,t-1),2*t*c)-Fraction((h-1)*C(2*t+h,t),2**(h+1)*c)

def Gnum(t,i):
    return 2**(i+1)*C(2*t-i-1,t-1)*(2**i-1)+C(2*t+i,t)-C(2*t,t)

def sign(x):return (x>0)-(x<0)

if __name__=='__main__':
    Nmax=100
    checked=0; modes=0; crosses=0
    for h in range(1,81):
        prev=None
        for t in range(1,Nmax+1):
            v=N(t,h); w=N(t+1,h); z=C(2*t,t)
            assert N(t,h+1)==2*v-Gnum(t,h)
            assert v%2==C(2*t+h-1,t)%2
            d=Fraction((4*v-w)*2*(t+1),2**(h+2)*z)
            if h>=2: assert d==Q(t,h)
            if h>=4 and prev is not None:assert d<prev
            prev=d; checked+=1
            T=h*(h-1)//2
            expected=1 if t<T or (t==T and 2<=h<=4) else -1
            assert sign(Gnum(t+1,h)-4*Gnum(t,h))==expected
            modes+=1
    for t in range(1,Nmax+1):
        prev=None; seen_positive=False; seen_zero=False
        for h in range(2,81):
            q=Q(t,h)
            if prev is not None:
                T=(h-1)*(h-2)//2
                inc=t<T or (t==T and 2<=h-1<=4)
                assert (q>prev)==inc
            if q==0:
                assert not seen_zero and not seen_positive
                seen_zero=True
            if q>0:seen_positive=True
            if seen_positive:assert q>0
            prev=q;crosses+=1
        assert seen_positive
    print(dict(cdf_and_recurrence=checked,exact_mode=modes,adjacent_height_steps=crosses))
