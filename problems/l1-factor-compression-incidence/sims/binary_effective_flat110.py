#!/usr/bin/env python3
"""Exact rational scalar envelope checks for the effective flat theorem.

This is not a finite-width enumeration or a proof of the analytic norm and
basis lemmas. The manuscript derives those lemmas and explains the envelopes.
Every check below uses fractions (polynomial arithmetic uses no CAS).
"""
from fractions import Fraction as F


def mul(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out


def sub(p, q):
    return [(p[i] if i < len(p) else F(0)) -
            (q[i] if i < len(q) else F(0))
            for i in range(max(len(p), len(q)))]


def small_polynomial_checks():
    # Each numerator - denominator * p^2 has zero terms through degree 2
    # and positive degree-3 coefficient dominating all higher coefficients
    # on 0 < e <= 1/100. Positivity of the lower square root follows too.
    D = [F(1), F(0), F(2), F(-2)]
    minus, plus = [F(1), F(-1)], [F(1), F(1)]
    cases = [
        ([F(1), F(0), F(4)], mul(minus, D), [F(1), F(1,2), F(11,8), F(-10)]),
        (mul(plus, [F(1), F(0), F(2)]), D, [F(1), F(1,2), F(-1,8), F(-10)]),
        (mul(minus, [F(1), F(0), F(2)]), D, [F(1), F(-1,2), F(-1,8), F(-10)]),
        ([F(1)], mul(plus, D), [F(1), F(-1,2), F(-5,8), F(-10)]),
    ]
    for num, den, p in cases:
        rem = sub(num, mul(den, mul(p,p)))
        assert rem[:3] == [0]*3
        assert rem[3] > sum(abs(c)*F(1,100)**(i-3) for i,c in enumerate(rem) if i>=4)
        assert p[0] > sum(abs(c)*F(1,100)**i for i,c in enumerate(p) if i)
    left = mul([F(1,2), F(-3,2)], cases[0][2])
    left = sub(left, [-c/2 for c in cases[1][2]])
    right = mul([F(1,2), F(-1,2)], cases[3][2])
    right = sub(right, [-c/2 for c in cases[2][2]])
    assert left == [1, -1, F(-1,8), F(-193,16), 15]
    assert right == [1, -1, F(-1,8), F(-155,16), 5]
    assert F(193,16) < 13 and F(155,16) < 13
    assert 52 < 100


def envelope_checks():
    q = F
    E = q(1,10**6)
    rtE = q(1,1000)
    P = q(1,8)+28*E
    assert (q(1,2)+100*E)*q(17,8)/(2*(1-4*E)**2) < q('.533')
    assert 105+600*E <= 106*(1-4*E)
    assert q('3.5') >= 560*E
    assert P < q('.16') and P <= q('.354')**2
    assert 2*(q(1,2)+100*E)/(1-4*E) < q('1.001')
    assert 4*q('.354')+q('1.001')*rtE < q('1.43')
    assert q('.6')-q('1.43')*rtE >= q('.598')
    assert q('1.4')+q('1.43')*rtE <= q('1.402')
    assert (q(1,2)+106*E)/(2*(2-4*E)) < q('.13')
    assert q('.26') < q('.51')**2
    assert q('1.4') < q('1.184')**2
    assert (q('1.184')+q('.51')*rtE)**2 < q('1.41')
    assert q('.774')**2 < q('.6')*(1-q('.13')*E**2)
    assert (q('.774')-q('.51')*rtE)**2 > q('.59')
    assert q('1.41') < q('1.188')**2
    assert q('.51')*q('1.188')+q('.13')*q('1.184')*E < q('.61')
    assert q('.768')**2 < q('.59')
    assert q('.51')*q('1.402')/q('.768') < q('.932')
    assert q('1.402') < q('1.185')**2
    assert q('.932')*(1+q('1.185'))/(1-q('.932')*E) < q('2.04')
    assert q('1.43')+q('2.04') < q('3.5')
    assert q('.61')+q('3.5') < q('4.2')
    assert (q('.354')+q('3.5')*rtE)**2 < q('.128') < q('.358')**2 < q('.36')**2
    assert q('.59')/q('1.36') > q('.43')
    assert q('1.41')/q('.64') < q('2.21')
    assert q('.64')*q('.59') == q('.3776')
    assert q('1.36')*q('1.41') < q('1.92')
    assert 20*P < 3
    assert (q(1,2)+109*E)/(4*(1-2*E)*q('.598')) < q('.22')
    L = q('1.36')*q('.22')
    assert 109+8*L < 112
    assert 4*q('2.04')*q('.22') < q('1.8')
    assert (q('.14')*2)**2*q('4.42') < (1-2*E)**2*q('.3776')
    assert 2 < (16*q('.14'))**2 and q('4.42') < (16*q('.14'))**2
    dnorm = q('.22')+q('.358')+q('4.2')*rtE
    assert 16*(dnorm+q('1.36')*(q('4.42')*E+q('.358')*rtE)) < 10
    assert 16*q('2.36')*q('4.42') < 167 and 16*q('2.36') < 38
    assert 1+q('.128')*E < q('1.000001')**2
    assert 16*(1+q('1.000001'))*dnorm < 19
    assert q('1.36')**2*167 < 309 and q('1.36')**2*38 < 71
    assert q('2.36')*4*q('1.41') < q('13.32')
    assert q('.26')*(4+q('13.32')*q('.358')*rtE) < q('1.021')**2
    assert q('1.021')+309*E+71*q('.358')*rtE < q('1.05')
    assert q('1.021')**2 < q('1.05')
    assert q('1.05')*(309+1) < 330
    assert q('1.05')*(71+q('1.665')) < 80
    assert 2*109+8*q('12.25')+2*330 <= 1000
    assert 2*112+8*q('12.25')+2*330 <= 1000
    assert 8*7+2*80 <= 220
    assert 1000*rtE+220*q('.358')+q('3.6') < 85
    # Hessian <= 1/(2e), hence summed Jensen gap <= .1 diff^2/e^2.
    assert q('1.92') < 4*q('.86')**3
    assert q('1.92') < (q('1.39'))**2
    # 1/sqrt(1-10e) <= 1+10e at this e.
    assert (1+10*E)**2*(1-10*E) >= 1
    assert 2*q('4.2')/q('.64')+20*rtE+20*q('4.2')/q('.64')*E < 14
    assert 16*q('4.2')**2 < 283
    assert 4*q(9,8)*16*q('4.2')**2 < 36**2
    assert (2+14*rtE)**2 < 2*q('1.425')**2
    assert q('1.425')*q('.1')*16*19**2 < 830
    assert 85+9*q('.358')+q('70.75')*rtE+56*L+830*rtE < 120


def contradiction_checks():
    q = F
    E = q(1,10**6)
    rtE = q(1,1000)
    v0 = q(1,10**5)
    sv0 = q('.0032')
    assert sv0**2 > v0 and q('1.415')**2 > 2
    assert (1-q(4,3)*q('1.415')*sv0)**2 > q('.98')
    assert q('.98')*(1-sv0)-4*v0 > q('.97')
    assert 120+q('16.8')*sv0 < 121
    assert 121/q('.97') < 125
    assert 1-sv0-q('4.2')*rtE-(q('.22')+29*E)/(1-10*E) > q('.75')
    assert q('.75')**2/(1+sv0)**2 > q('.5')
    assert v0 < q(1,250**2)
    assert q(116064,4820*1152) > q('.02')
    assert q(29,1152) > q('.02')
    assert q('.01')-q(3,160)*q('.128') > q('.0075')
    # e <= 10^-10, V >= 10^-5: e/V <= 10^-5.
    assert 1000*q(1,10**5)+220*sv0 < 1
    assert 120*q(1,10**5)+q('4.2')*sv0 < q('.0075')*q(5,2)


if __name__ == '__main__':
    small_polynomial_checks()
    envelope_checks()
    contradiction_checks()
    print('PASS: exact trial-flat polynomial, rational stability envelopes, and both finite-width contradictions')
