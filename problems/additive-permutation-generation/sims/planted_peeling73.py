#!/usr/bin/env python3
"""Exact finite-type extinction and entropy coefficient certificate.
All acceptance uses integer or Fraction arithmetic; decimals are diagnostics."""
from fractions import Fraction as F
from math import factorial, comb

def threshold(N=200, D=10**10, numer=39601, denom=10000, steps=150):
    q = [D]*N
    pden = denom*2*N*D**2
    fact = factorial(21)
    powers = [pden**j for j in range(22)]
    coeff = [0]+[(-1)**(j+1)*(fact//factorial(j))*powers[21-j]
                 for j in range(1,22)]
    common = fact*powers[21]
    def upper_exp(p):
        # p/pden is x; evaluate odd Taylor polynomial for 1-exp(-x).
        v = 0
        for j in range(21,0,-1):
            v = v*p+coeff[j]
        v *= p
        assert v >= 0
        return min(D,(D*v+common-1)//common)
    for it in range(1,steps+1):
        z = q[::-1]+q
        A = []
        for j in range(N):
            t = 2*N-1+j
            Q = sum(z[i]*z[t-i] for i in range(j,2*N))
            A.append(upper_exp(numer*Q))
        assert all(A[i]>=A[i+1] for i in range(N-1))
        qn = []
        for i in range(N):
            m = max(0,i-2)
            v = max(A[j]*A[m-j] for j in range(m+1))
            qn.append((v+D-1)//D)
        assert all(0<=v<=D for v in qn)
        assert all(qn[i]>=qn[i+1] for i in range(N-1))
        q = qn
        if it%10==0 or q[0]<=D//4:
            print("iteration",it,"max",q[0],"min",q[-1])
        if q[0]<=D//4:
            return it,q
    raise AssertionError("no certified contraction")

def bernstein_power(a):
    d=len(a)-1
    return [sum(a[k]*F(comb(j,k),comb(d,k)) for k in range(j+1))
            for j in range(d+1)]

def split_bern(b):
    layers=[b]
    while len(layers[-1])>1:
        row=layers[-1]
        layers.append([(x+y)/2 for x,y in zip(row,row[1:])])
    return ([row[0] for row in layers],
            [row[-1] for row in reversed(layers)])

def scalar_threshold():
    # (-log(1-y)-(7/2)y^4)/y has this polynomial as a lower bound.
    J=48
    a=[F(1,j+1) for j in range(J)]
    a[3]-=F(7,2)
    work=[(bernstein_power(a),0)]
    accepted=[]
    while work:
        coeff,d=work.pop()
        if min(coeff)>0:
            accepted.append((d,min(coeff)))
            continue
        assert d<8
        l,r=split_bern(coeff)
        work.extend([(l,d+1),(r,d+1)])
    print("scalar extinction Bernstein depth",max(d for d,_ in accepted),
          "pieces",len(accepted),"min",float(min(v for _,v in accepted)))

def coefficient():
    c,C,S,E=F(199,100),F(221,100),F(188,125),F(179,500)
    u=(c-1)/(c+1)
    loglo=2*sum(u**(2*j+1)/F(2*j+1) for j in range(4))
    assert loglo==F(5145557208235763616,7477671160508923465)
    bound=c*(2+E-2*loglo)+S/(2*c)+F(5,18)*C*S/c**3+C*C*S/(15*c**5)
    assert bound==F(517596156320785370574902633829441023,
                    210026576895601870866260568738150000)
    assert F(11,5)/(1-F(9,10**13))<C
    assert bound<F(493,200)
    print("rational coefficient upper bound",bound,float(bound))

if __name__=="__main__":
    it,q=threshold()
    assert it==98 and q[0]==629933524 and q[-1]==414067220
    assert 4*q[0]<10**10 and F(199,100)**2<4
    scalar_threshold()
    coefficient()
    print("PASS exact finite-type and entropy bounds")
