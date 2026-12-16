"""Exact overlap-one extension counts; asymptotic checks (not a proof)."""
from math import comb, factorial
from fractions import Fraction
import mpmath as mp
mp.mp.dps = 70

def moments(a,b,c,N):
    d=a+b+c
    row=[1]
    out=[1]
    # h+b is the number of old vertices after the last anchor.
    # Choose left-chain interleavings, middle-chain interleavings up
    # to the next anchor, then right-chain interleavings after it.
    for j in range(1,N):
        new=[0]*(j*b+1)
        for h,v in enumerate(row):
            t=h+b
            q=v*comb(j*d-t+a,a)
            for hp in range(t+1):
                s=t-hp
                new[hp]+=q*comb(s+c-1,c-1)*comb(hp+b,b)
        row=new
        out.append(sum(row))
    return out

def params(a,b,c):
    m=a+b; d=m+c
    aa=1+mp.mpf(a)/c; bb=1+mp.mpf(b)/c; L=mp.beta(aa,bb)
    def end(z,alpha):
        g=mp.mpf(z)/(c+z); delta=g*(c-1)/2
        C=(alpha*L)**(1/alpha)
        const=C**(mp.mpf(z)*(c-1)/(2*c))
        for l in range(1,c):
            const*=mp.gamma((l+g*(c-l))/c)/mp.gamma(mp.mpf(l)/c)
        return delta,const
    da,ka=end(a,aa); db,kb=end(b,bb)
    D=mp.mpf(d)**d/mp.mpf(c)**c*L**c/(factorial(a)*factorial(b))
    nu=mp.mpf(m)/2-da-db
    H=(mp.mpf(d)/c)**mp.mpf('1.5')*(2*mp.pi)**(-mp.mpf(m)/2)*L*D*ka*kb
    return D,nu,H

if __name__=='__main__':
    for a,b,c in [(1,1,3),(1,2,3),(2,2,4),(1,1,2),(0,2,3),(3,3,3),(1,1,10),(0,0,3),(1,1,1)]:
        D,nu,H=params(a,b,c)
        vals=moments(a,b,c,101)
        print((a,b,c),'D',mp.nstr(D,8),'nu',mp.nstr(nu,8),'H',mp.nstr(H,8),
              'ratios',[mp.nstr(mp.mpf(vals[r])/(H*D**r*mp.factorial(r)**(a+b)*(r+1)**nu),8)
                        for r in [10,25,50,100]])
