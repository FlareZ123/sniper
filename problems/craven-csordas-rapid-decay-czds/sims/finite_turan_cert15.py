"""Exact rational certificate, Agent 15. Standard-library only."""
from fractions import Fraction as F
from math import factorial, prod


def mul1(a, b):
    out = [F(0)] * (len(a) + 1)
    for i, t in enumerate(a):
        out[i] += t
        out[i+1] += b*t
    return out


def falling(n, k):
    return prod(range(n-k+1, n+1)) if 0 <= k <= n else 0


def weighted_coeff(k, n=500, m=5):
    # k! [x^k] (1+x/n)^n (x^2+(1-2m)x+m^2+2)
    return sum(c * falling(k,d) * F(falling(n,k-d), n**(k-d))
               for d,c in enumerate((m*m+2,1-2*m,1)) if d <= k)


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def derivative(a):
    return [i*a[i] for i in range(1,len(a))]


def remainder(a,b):
    a=a[:]
    while a and len(a)>=len(b):
        d=len(a)-len(b)
        q=a[-1]/b[-1]
        for i,v in enumerate(b):
            a[i+d]-=q*v
        trim(a)
    return a


def sturm(a):
    chain=[a,derivative(a)]
    while True:
        r=remainder(chain[-2],chain[-1])
        if not r:
            break
        # Positive rescaling retains the Sturm property.
        chain.append([-v/abs(r[-1]) for v in r])
    return chain


def sign(x):
    return (x>0)-(x<0)


def variation(s):
    return sum(a*b<0 for a,b in zip(s,s[1:]))


def main():
    t,L=F(1,1000),F(14,5)
    b=[t,t**2,t**3,L*t**4,t**4,L*t**5,t**5]
    assert all(b[i]>b[i+1]>0 for i in range(len(b)-1))
    a=[F(1)]
    for u in b:
        a=mul1(a,u)
    gamma=[factorial(k)*u for k,u in enumerate(a)]
    R=[gamma[k]**2/(gamma[k-1]*gamma[k+1]) for k in range(1,7)]
    assert all(r>F(41,10) for r in R)
    # f=(1+x/500)^500(x^2-9x+27); the last factor has discr -27.
    assert 81-4*27==-27
    Q=[a[k]*weighted_coeff(k) for k in range(8)]
    assert Q[-1]>0 and len(Q)==8
    chain=sturm(Q)
    deg=[len(p)-1 for p in chain]
    assert deg==list(range(7,-1,-1)), deg
    left=[sign(p[-1])*(-1)**(len(p)-1) for p in chain]
    right=[sign(p[-1]) for p in chain]
    assert left==[-1,1,-1,-1,1,1,-1,1],left
    assert right==[1,1,1,-1,-1,1,1,1],right
    assert variation(left)-variation(right)==3
    assert len(chain[-1])==1
    print('All checks passed; Turan ratios > 41/10; degree 7; 3 simple real and 4 simple nonreal roots.')
    print('Sturm degrees:',deg)
    print('Signs -infinity:',left,'+infinity:',right)
    print('Exact ratio lower bound numerators positive:', [r>F(41,10) for r in R])


if __name__=='__main__':
    main()
