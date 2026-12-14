"""Exact diagnostics for tilted common-slope rank-window construction.
Finite checks only; see proof for uniform constants and asymptotic bounds.
"""
from fractions import Fraction as Q
from math import comb, isqrt
from random import Random
from critical_slope33 import mass, expand, greedy, subtract, primitive, full_head


def tilt_mass(c,depth,r,s):
    return Q(sum(v*r**a*s**(depth-a) for a,v in enumerate(c)),(r+s)**depth)


def tilt_checks(rng):
    n=0
    for _ in range(6000):
        s=rng.randrange(1,40);r=rng.randrange(2*s+1,3*s+1)
        d=r+s;j=d*rng.randrange(1,5);A=r*(j//d)
        a=rng.randrange(j+1)
        ratio=Q(r,2*s)
        exact=Q(r**a*s**(j-a)*2**A,r**A*s**(j-A)*2**a)
        assert exact==ratio**(a-A)
        assert (r-2*s)>=1
        n+=1
    return n


def heat_checks():
    n=0
    for r,s in [(7,3),(8,3),(9,4),(13,6),(15,7),(17,8),(3,1)]:
        d=r+s
        for j in (20,40,60,80,100,120):
            for t in range(1,j):
                den=d**t
                for a in range(t+1):
                    if 2*t>=j or 16*(a*d-r*t)**2>=j*d*d:
                        num=comb(t,a)*r**a*s**(t-a)
                        assert num*num*j <= 64*den*den
                        n+=1
    return n


def staged_profile(r,s,K,rng):
    d=r+s;h=6;J0=max(h+1,K//5);J1=2*K//5;ell=K;T=max(2,K//8)
    g=primitive(r,s,K);W=[0]*(K+1)
    for j in range(1,h+1):
        if j%d==0:W[j]=rng.randrange(g[j//d]+1)<<(r*(j//d))
    full,_=full_head(W,h,d)
    stock=full[:-1];untrim=None;removed=None
    cells=head=band=0
    for j in range(h+1,K):
        pre=expand(stock);assert all(pre)
        if j==J0+1:untrim=stock[:];removed=[0]*len(stock)
        if untrim is not None:
            untrim=expand(untrim);removed=expand(removed)
            assert pre==subtract(untrim,removed)
        leaves=[0]*len(pre)
        if j%d==0:
            A=r*(j//d);loss=0;width=0
            if j<=J0:lo,hi=1,j-1
            elif j<J1:lo,hi=1,min(j-2,(2*j)//3+isqrt(j))
            elif j<=ell-T:
                loss=max(1,min(isqrt(j),(ell-j)//5));lo,hi=A-2*loss,A-loss
            else:
                width=min(j-2-A,3*d//(r-2*s));lo,hi=A,A+width
            if 1<=lo<=hi<=j-1:
                E=[v-1 if lo<=a<=hi else 0 for a,v in enumerate(pre)]
                cap=min(g[j//d],mass(E)>>A)
                n=rng.randrange(cap+1) if cap else 0
                leaves=greedy(E,n<<A)
                assert mass(leaves)==n<<A
                if n:
                    f=Q(n*r**A*s**(j-A),d**j);gt=tilt_mass(leaves,j,r,s)
                    assert gt<=f*Q(r,2*s)**(hi-A)
                    if J1<=j<=ell-T:
                        assert sum(leaves)<=n*(1<<(2*loss));head+=1
                    elif j>ell-T:
                        assert sum(leaves)<=n;band+=1
        stock=subtract(pre,leaves);assert all(stock)
        if removed is not None:
            removed=[a+b for a,b in zip(removed,leaves)]
            assert stock==subtract(untrim,removed)
            assert tilt_mass(stock,j,r,s)+tilt_mass(removed,j,r,s)==tilt_mass(untrim,j,r,s)
            cells+=len(stock)
    return cells,head,band


def lattice_checks(rng):
    cells=0
    for _ in range(2000):
        s=rng.randrange(1,80);r=rng.randrange(2*s+1,3*s+1)
        d=r+s;delta=Q(r-2*s,3*d);B=rng.randrange(1,100)
        T=(B*delta.denominator+delta.numerator-1)//delta.numerator
        ell=rng.randrange(T+1,5*T+1)
        grades=(ell-1)//d-(ell-T)//d
        assert grades<=3*B+4
        assert delta*d>=Q(1,3)
        cells+=1
    return cells


def run():
    rng=Random(3304206)
    print('tilt identities:',tilt_checks(rng))
    print('heat-kernel atoms:',heat_checks())
    print('lattice band bounds:',lattice_checks(rng))
    cells=head=band=0
    for r,s in [(7,3),(8,3),(9,4),(13,6),(15,7),(17,8),(3,1)]:
        for _ in range(16):
            c,h,b=staged_profile(r,s,rng.randrange(70,161),rng)
            cells+=c;head+=h;band+=b
    print('stock convolution cells:',cells,'nonzero head:',head,'nonzero band:',band)

if __name__=='__main__':run()
