"""Exact rational diagnostics for Director's self-fringe real-pole criterion.
Not an analytic proof: interval signs at sampled rational beta, and exact
algebraic reduction at arbitrary rational y. No third-party dependencies.
"""
from fractions import Fraction as Q

def data(beta,k):
    b=beta*beta
    h=(-beta)**k
    g=sum(b**j for j in range(k+1))
    gm=sum(b**j for j in range(k))
    gp=g+b**(k+1)
    return b,h,g,gm,gp

def direct(beta,k,y,eps):
    b,h,g,gm,gp=data(beta,k)
    cm=gm/(g*y*y)
    cp=gp*y*y/g
    bm=eps**(k-1)*(1-h)*y**(k-1)/(1+beta)
    bp=eps**(k+1)*(1-b*h)*y**(k+1)/(1+beta)
    return (bm+cm)*(1-cp)+(1+bp)*(1-cm)

def simplified(beta,k,y,eps):
    b,h,g,_,_=data(beta,k)
    f=(1-b*h)*y*y-(1-h)
    return h*h/(g*g)+eps**(k-1)*h*y**(k-1)*f/((1+beta)*g)

def root_bounds(beta,k,bits=60):
    _,_,g,_,_=data(beta,k)
    lo,hi=Q(0),Q(1)
    for _ in range(bits):
        x=(lo+hi)/2
        if g*x**(2*k)<1: lo=x
        else: hi=x
    assert g*lo**(2*k)<1<=g*hi**(2*k)
    return lo,hi

def numerator_sign(beta,k,eps):
    b,h,_,_,_=data(beta,k)
    lo,hi=root_bounds(beta,k)
    # At the candidate pole, the simplified brace has sign h*sign(E).
    # E=h(1+beta)y^(k+1)+eps^(k-1)*((1-b*h)y^2-(1-h)).
    terms=[(h*(1+beta),k+1),(eps**(k-1)*(1-b*h),2),(-eps**(k-1)*(1-h),0)]
    low=sum(c*(lo if c>=0 else hi)**j for c,j in terms)
    high=sum(c*(hi if c>=0 else lo)**j for c,j in terms)
    if low>0: return 1 if h>0 else -1
    if high<0: return -1 if h>0 else 1
    raise AssertionError(("interval inconclusive",beta,k,eps,low,high))

def main():
    identities=signs=brackets=recurrences=0
    for beta in [Q(1,10),Q(1,3),Q(1,2),Q(3,4),Q(9,10),Q(99,100)]:
        lam=(1-beta)/(1-beta+beta**2)
        q=lam*(1-beta); p=1-q
        assert p*q==beta*lam*lam and p>0 and q>0
        a=[Q(1),Q(1)]
        for j in range(2,53): a.append(q*a[-1]+p*q*a[-2])
        for j,v in enumerate(a):
            assert v==lam**j*(1-(-beta)**(j+2))/(1-beta**2)
            recurrences+=1
        for k in range(2,25):
            for y in [Q(1,3),Q(4,5),Q(99,100)]:
                for eps in [-1,1]:
                    assert direct(beta,k,y,eps)==simplified(beta,k,y,eps)
                    identities+=1
            assert numerator_sign(beta,k,-1)==1
            signs+=1
            if k%2 or k==2:
                assert numerator_sign(beta,k,1)==1
                signs+=1
    for k in range(4,25,2):
        assert numerator_sign(Q(1,10),k,1)==-1
        assert numerator_sign(1-Q(1,100*k),k,1)==1
        brackets+=1
    print(f"PASS: {recurrences} recurrence values, {identities} exact numerator identities, "
          f"{signs} certified real-pole signs, {brackets} exact opposite-sign density brackets")
if __name__=="__main__": main()
