from fractions import Fraction as R
from math import isqrt, factorial
Elo=R(738905,100000); Ehi=R(738906,100000)
Clo=Elo-3
Ahi=1/Clo
K=R(726,1000)
# exponent bounds exact via finite sum and geometric tail
def expupper(x):
    n=36
    terms=[R(1)]
    for i in range(1,n+1): terms.append(terms[-1]*x/i)
    ratio=x/(n+1)
    assert ratio<1
    return sum(terms)+terms[-1]*ratio/(1-ratio)
def sqrtupper(x):
    scale=100000
    return R(isqrt((x*scale*scale).numerator//(x*scale*scale).denominator)+1,scale)
def up_at(t): return (2*t-Clo)/t**2

def run():
    # verify rational exponential enclosure
    E2lo=sum(R(2**j,factorial(j)) for j in range(20))
    assert Elo<E2lo<expupper(R(2))<Ehi
    a0=K-R(1,2)
    t0,t1=R(4),R(49,10)
    q=lambda t:a0*t*t-2*t+Clo
    assert q(t0)>0 and q(t1)>0 and a0*t0<1<a0*t1
    aminmargin=None; passed=skipped=0
    for i in range(180):
        tl=t0+R(i,200);tu=tl+R(1,200)
        assert tu<=t1
        up=up_at(min(tu,max(tl,Clo)))
        if up<a0: continue
        for j in range(100):
            al=a0+R(j,50000);ah=min(al+R(1,50000),Ahi,up)
            if ah<al:
                skipped+=1; continue
            # d(t)=(E-1-t+a*t^2)/t^3 decreasing on this t-range
            dmax=(Ehi-1-tl+ah*tl*tl)/(tl**3)
            delta=R(1,2)+ah-K
            lam=K-delta
            m2=2*(dmax+R(1,2)+ah-R(1,6)+delta)
            exponent=tu*(m2+sqrtupper(2*delta*m2))/lam
            # Round exponent up to nearest 1/1000 for manageable exact arithmetic
            ee=exponent*1000
            exponent=R(-(-ee.numerator//ee.denominator),1000)
            margin=al+Elo*lam/expupper(exponent)-up
            if margin<=R(3,10000): raise AssertionError((i,j,float(margin),float(exponent),float(al),float(up)))
            if aminmargin is None or margin<aminmargin: aminmargin=margin; arg=(i,j)
            passed+=1
    assert a0+R(100,50000)>Ahi
    print('PASS',passed,'interval boxes;',skipped,'skipped; minimum margin >',float(aminmargin),'at',arg)
if __name__=='__main__': run()

# Independent exact finite-kernel arithmetic (also checked in Lean).
def finite_bounds():
    def B(s,T):
        z=R(T,s)
        return 2+2*Ehi/s*(3-2*z)/(6-9*z+2*z*z)
    results=[]
    for s in range(1,65):
        if s>=24:
            T=14
            for _ in range(14):
                b=B(s,T)
                valid=[q for q in range(T) if R(q*q,4)-b*q+Clo>0 and R(q,2)>=b]
                if valid: T=min(valid)
            b=B(s,T)
            n=R(s*(s+1),2)+1+s*s*max(R(1,4),b*b/(4*Clo))
        elif s>=4:
            n=R(23,8)*s*s+R(s,2)+1
        else:
            n=R(s*(s+1),2)+1+(4*(R(3,2)**s-1)+30*s)/3
        results.append((int(n),int(n-s-3),s))
        assert n<3134 and n-s-3<3067
    assert max(x[0] for x in results)==3133
    assert max(x[1] for x in results)==3066
    print('PASS 64 exact finite caps; n<=3133, M<=3066')
if __name__=='__main__': finite_bounds()
