"""Diagnostic for endpoint saddle expansions; Python 3 + mpmath.
Exact integer cycle counts, exact rational labelled-set coefficient recurrence;
quadrature and asymptotic comparisons are diagnostics, not proof premises.
"""
from fractions import Fraction
from math import comb, factorial
import mpmath as mp


def cycle_counts(N, S, T):
    # Number of ordered nonempty blocks on i labels. Double-sign blocks
    # must be singletons; singleton-sign blocks are monotone.
    stir = [[0]*(N+1) for _ in range(N+1)]
    stir[0][0] = 1
    for i in range(1,N+1):
        for k in range(1,i+1):
            stir[i][k] = k*(stir[i-1][k]+stir[i-1][k-1])
    def L(i,k,D):
        if k>N: return 0
        return (factorial(i) if i==k else 0) if D else stir[i][k]
    out=[0]
    for n in range(1,N+1):
        v=0
        for i in range(n):
            j=n-1-i
            for k in range(min(i,j)+1):
                v+=L(i,k,S)*(L(j,k,T)*(2 if T and k else 1)+L(j,k+1,T))
        out.append(v)
    return out


def exact_power(c,k,d):
    # H(z)=I(z)/z. H P'=k H' P gives this exact recurrence.
    h=[Fraction(c[j+1],factorial(j+1)) for j in range(d+1)]
    p=[Fraction(1)]
    for m in range(1,d+1):
        p.append(sum(((k+1)*j-m)*h[j]*p[m-j] for j in range(1,m+1))/m)
    return p[d]


def mprec(x): return mp.mpf(x.numerator)/x.denominator


def I_integral(z, S, T, x0):
    def P(x): return x if S else mp.expm1(x)
    def Q(y): return y if T else mp.expm1(y)
    def f(x):
        a,b=P(x),Q(z-x)
        return (1+b+(a*b if T else 0))/(1-a*b)
    return mp.quad(f,[0,x0,z])


def main():
    mp.mp.dps=70
    phi=(1+mp.sqrt(5))/2
    families=[(False,False,mp.log(4),mp.pi/mp.sqrt(mp.log(4)),0),
              (True,False,phi-1+2*mp.log(phi),None,1),
              (True,True,mp.mpf(2),3*mp.pi/mp.sqrt(2),2)]
    for S,T,R,b,idx in families:
        if b is None: b=mp.pi*mp.sqrt(2*phi/((3-phi)*R))
        predicted_p=[-R/4,R*(-mp.mpf(1)/5+mp.sqrt(5)/30),-mp.mpf(1)/12][idx]
        vals=[]
        for t in [mp.mpf('1e-12'),mp.mpf('2.5e-13')]:
            z=R*(1-t)
            x0=mp.findroot(lambda x:(1-x)*mp.exp(z-x)-1,phi-1) if S and not T else z/2
            vals.append((I_integral(z,S,T,x0)-b/mp.sqrt(t),mp.sqrt(t)))
        estimate=(vals[0][0]-vals[1][0])/(b*(vals[0][1]-vals[1][1]))
        assert abs(estimate-predicted_p)<mp.mpf('0.00001'),(idx,estimate,predicted_p)
        c=cycle_counts(121,S,T)
        assert c[1:5]==[1,1,2,5-idx-(1 if idx==2 else 0)],c[1:5]
        print('family',idx,'p_est',mp.nstr(estimate,14),'p_exact',mp.nstr(predicted_p,14),'first cycles',c[1:5])
        for k,d in [(1000,30),(10000,100),(10000,120),(100000,100)]:
            P=exact_power(c,k,d)
            ratio=mprec(P/Fraction(comb(k,d),2**d))
            zeta=mp.mpf(d)/k
            third=[-mp.mpf(5)/9,-mp.mpf(8)/9,-mp.mpf(14)/9][idx]
            approx=k*(mp.mpf(4)/3*zeta*zeta+third*zeta**3)
            print('  k,d',k,d,'log_ratio',mp.nstr(mp.log(ratio),12),'3rd_order',mp.nstr(approx,12),'residual',mp.nstr(mp.log(ratio)-approx,8))
    print('PASS: cycle weights and independent singular amplitude diagnostic; exact coefficient comparisons above.')

if __name__=='__main__': main()
