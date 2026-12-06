"""Exact rational checks of meridian cut inequalities for polygonal profiles.

Each segment slope is rational Pythagorean, so arc length and every
weighted volume and surface integral are rational. No floating point.
The random profile sample is fixed by seed. This tests examples, not proof.
"""
from fractions import Fraction as F
from math import comb
from random import Random

# (negative slope magnitude, Euclidean length factor)
SLOPES = [(F(0),F(1)),(F(5,12),F(13,12)),(F(3,4),F(5,4)),
          (F(4,3),F(5,3)),(F(12,5),F(13,5)),(F(15,8),F(17,8)),
          (F(8,15),F(17,15)),(F(7,24),F(25,24)),(F(24,7),F(25,7))]


def int_power(k, a, b):
    return (b**(k+1)-a**(k+1))/(k+1)


def int_product(p, q, c, k, a, b):
    """Integral x**p (c-k*x)**q dx over [a,b]."""
    return sum((F(comb(q,j))*c**(q-j)*(-k)**j*int_power(p+j,a,b)
                for j in range(q+1)), F(0))


def measure(profile, p, q, a=F(0), b=F(0)):
    """Weighted volume and true outer arc, including vertical end cap."""
    V=P=F(0)
    for x0,x1,y0,k,scale in profile:
        l=max(x0,a); h=x1
        c=y0+k*x0
        if k:
            h=min(h,(c-b)/k)
        elif y0 < b:
            continue
        if h<=l:
            continue
        V+=(int_product(p-1,q,c,k,l,h)-b**q*int_power(p-1,l,h))/q
        P+=scale*int_product(p-1,q-1,c,k,l,h)
    x0,X,y0,k,_=profile[-1]
    yX=y0-k*(X-x0)
    if X>=a and yX>b:
        P+=X**(p-1)*int_power(q-1,b,yX)
    return V,P


def main():
    rng=Random(331206)
    checks=positive_strict=0
    for _ in range(120):
        n=rng.randrange(1,6)
        ks=sorted(rng.choices(SLOPES,k=n))
        ws=[F(rng.randrange(1,6),rng.randrange(1,5)) for _ in ks]
        X=sum(ws,F(0))
        # Includes zero-tip and positive-height vertical-cap profiles.
        Y=sum((k*w for (k,_),w in zip(ks,ws)),F(0))+F(rng.randrange(4))
        if Y==0:
            Y=F(1)
        x,y=F(0),Y; profile=[]
        for (k,L),w in zip(ks,ws):
            profile.append((x,x+w,y,k,L)); x+=w; y-=k*w
        assert y>=0
        p,q=rng.randrange(1,11),rng.randrange(1,11)
        V,P=measure(profile,p,q)
        assert V>0 and P>0
        cuts_x=sorted({X*F(i,8) for i in range(9)}|{s[0] for s in profile})
        cuts_y=sorted({Y*F(i,8) for i in range(9)}|{s[2] for s in profile})
        table={(a,b):measure(profile,p,q,a,b) for a in cuts_x for b in cuts_y}
        for i,a in enumerate(cuts_x):
            for j,b in enumerate(cuts_y):
                v,z=table[a,b]
                assert v>=0 and z>=0 and v*P<=V*z
                checks+=1
                if v>0 and (a or b):
                    assert v*P<V*z
                    positive_strict+=1
                if i:
                    u,w=table[cuts_x[i-1],b]
                    assert v*w<=u*z
                    checks+=1
                if j:
                    u,w=table[a,cuts_y[j-1]]
                    assert v*w<=u*z
                    checks+=1
    print(f'PASS {checks} exact cross-product inequalities; {positive_strict} strict positive cuts')

if __name__=='__main__':
    main()
