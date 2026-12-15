#!/usr/bin/env python3
"""Exact, stdlib-only verification of the RankNineWalsh17 certificates.
No solver or floating arithmetic is needed. The manuscript proves necessity
of the moment/Gram profile; the Lean file checks the aggregate contradiction.
"""
from math import comb
from fractions import Fraction

# (d, c0,...,c4, h, k, l, lambda, mu)
def certificate(n, case):
    if n == 20:
        return (192,384,176,-28,-8,1,0,0,0,1536,672)
    if n == 21:
        return (192,189,204,2,-12,1,0,0,0,2016,288)
    if n == 22:
        return (248,0,96,20,-12,1,0,0,0,4224,112)
    if n == 23:
        if case == 0:
            return (224,5425,372,-26,-12,1,-5040,0,0,2720,576)
        if case == 2:
            return (448,-951,300,190,-20,1,720,-400,-80,4416,128)
        return (384,-831,260,170,-20,1,600,-360,-60,3456,0)
    assert n == 24
    if case == 0:
        return (128,2800,128,-16,-8,1,-2800,0,0,2048,0)
    return (1792,4400,3120,532,-120,7,-4400,-1200,-260,22528,0)


def moments(n, case):
    return (511,512-n,512*n-n*n,512*(3*n-2)-n**3,
            512*(3*n*n-2*n)-n**4,511 if case == 0 else 255,
            512-n if case == 0 else 512*(case == 1)-n,
            512*n-n*n if case == 0 else 1024*(case <= 2)-n*n)


def features(n, s):
    c = int(s % 4 == n % 4)
    e = 2*c - 1
    return (1,s,s*s,s**3,s**4,c,e*s,e*s*s)


def check():
    point_checks = case_checks = 0
    margins = []
    for n in range(20,25):
        for case in range(4):
            d,*coeff,lam,mu = certificate(n,case)
            assert d > 0 and mu >= 0
            for s in range(n-36,37-n,2):
                f = sum(x*y for x,y in zip(coeff,features(n,s)))
                assert f >= 0
                point_checks += 1
                if s <= n-18:
                    assert f+lam-mu*s >= d*s*s
                    point_checks += 1
            for m in range(n,25):
                low_num = m*m+(n-1)*(m%2)-m*n
                assert low_num % 2 == 0
                U = sum(x*y for x,y in zip(coeff,moments(n,case)))+lam*comb(m,2)-mu*(low_num//2)
                margin = Fraction(m*m*n*n-10*m*n*n,20)-Fraction(U,d)
                assert margin > 0
                margins.append(margin)
                case_checks += 1
    assert 256*19-19**2 == 4503
    assert 256*(3*19**2-2*19)-19**4 == 137199
    assert 137199 > 25*4503
    print(f"PASS: {point_checks} point inequalities; {case_checks} positive exact margins; minimum margin {min(margins)}")
    print("PASS: s(8)<=18 fourth-moment numerical obstruction")


def check_A100():
    """Independent arithmetic replay of A100 exact manuscript blob 7b2bf8f."""
    cs = {
        21:(192,(-15,132,14,-12,1),1920,192,[(20,120)]),
        22:(135168,(-58752,87848,19600,-8468,581),1806336,0,[(16,168),(17,1824),(20,31512),(21,15744)]),
        23:(384,(-531,260,170,-20,1),3456,0,[(20,120),(21,480),(22,1440)]),
        24:(1792,(2200,3120,532,-120,7),22528,0,[(21,520),(22,1720),(23,9640)])}
    def b(n,k):return comb(n,k) if 0<=k<=n else 0
    checks=cases=0
    for n,(d,c,h,p,ks) in cs.items():
        assert d>0 and p>=0 and all(k>=0 for _,k in ks)
        for v in range(n-36,37-n,2):
            w=(n-v)//2
            def P(j):return sum((-1)**i*b(w,i)*b(n-1-w,j-i) for i in range(j+1))
            for e in [0,1]:
                if e and v>n-18:continue
                assert d*e*v*v<=sum(cj*v**j for j,cj in enumerate(c))+h*e-p*e*v-sum(k*P(j) for j,k in ks)
                checks+=1
        for m in range(n,25):
            U=Fraction(sum(cj*t for cj,t in zip(c,moments(n,0)))+h*comb(m,2)+sum(k*b(n-1,j) for j,k in ks),d)+Fraction(p*n*m,2*d)
            assert Fraction(n*n*m*(m-10),20)>U
            cases+=1
    print(f"PASS: independent A100 replay ({checks} point inequalities, {cases} size pairs)")

if __name__ == '__main__':
    check()
    check_A100()
