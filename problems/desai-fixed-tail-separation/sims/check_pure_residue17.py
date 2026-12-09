"""Exact diagnostics for pure-residue-gates-agent17.md; no float arithmetic."""
from fractions import Fraction as F
from math import gcd, lcm
from random import Random

rng = Random(17091209)

def coeff(tail):
    p = [1]
    for l in tail:
        q = p + [0]*l
        sign = (-1)**(l+1)
        for j, a in enumerate(p):
            q[j+l] += sign*a
        p = q
    return p

def ratios(d, r, tail):
    C = sum(tail)
    c, u = tail.count(2), tail.count(3)
    M = r*d-1+C
    z = F(1,M)
    p = coeff(tail)
    def f(h):
        return F((h+1)*(M-2*h-2),(M-h)*(M-2*h))
    def Q(h):
        ans, t = F(1), F(1)
        for j in range(1,len(p)):
            t *= f(h+j-1)
            ans += p[j]*t
        return ans
    L,B = d-1,d+1
    qs = {h:Q(h) for h in range(L,B+3)}
    H = (qs[L]/(f(L)*f(d))-(r-1)*qs[d]/f(d))/qs[B]
    q = d*(d+1)
    a = F(C+2,q)
    K1 = F(-C*d+2*C+2*c*d+2*c+6,q)
    H1 = F((d+2)*(2*C+2*d+6),q)+2*c+F(4*c,d)-F(3*u*(d+2),d)+2*c*a*(d+2)
    assert abs(H-a*M-K1-H1*z) <= 32768*d**3*z*z
    assert abs(H1) <= 6*d and abs(K1) <= 2
    g1 = f(B)*qs[B+1]/qs[B]
    g2 = f(B)*f(B+1)*qs[B+2]/qs[B]
    assert abs(g1-(d+2)*z-(d+2)*(d-1)*z*z) <= 100*d**3*z**3
    assert abs(g2-(d+2)*(d+3)*z*z) <= 20*d**3*z**3
    R = rng.randrange(0,(d-C-2)*(d+1)+1)
    P = (d+2)*(2*(c+1)*(C+d+3)-3*u*(d+1))+(d-1)*R
    assert P == q*H1+(d-1)*R


def test_crt(d,C,c,u,e,R,S):
    h = d-C-2
    q = d*(d+1); Q = q*(d+2)
    P1 = -C*d+2*C+2*c*d+2*c+6
    P = (d+2)*(2*(c+1)*(C+d+3)-3*u*(d+1))+(d-1)*R
    def works(k):
        M = d*k+C-1
        return ((d%2==1 and e%2==0) or (d%2==0 and k%2==e%2)) and ((C+2)*M+P1+R)%q==0 and (R*M-P+S)%Q==0
    brute = any(works(k) for k in range(lcm(d+1,d+2,2)))
    W = 2*(c+1)*(C+d+3)-3*u*(d+1)+R
    num = (d+2)*W-S-R*(C+2)
    ok = R% d == (C-2*c-h*h)%d and num%d==0
    g = gcd(h+1,d+1)
    ok = ok and R%g==0
    if ok:
        m=(d+1)//g
        x0 = (R//g)*pow((h+1)//g,-1,m)%m if m>1 else 0
        ok = (R*x0-R+2*(c+1)*(h+1)+S)%(d+1)==0
    if ok:
        Z = num//d
        if d%2:
            ok = e%2==0 and Z%gcd(R,d+2)==0
        else:
            ok = (Z-R*(e%2))%gcd(2*R,d+2)==0
    assert brute==ok, (d,C,c,u,e,R,S,brute,ok)

if __name__ == '__main__':
    for i in range(600):
        d = rng.randrange(5,151)
        tail=[]; rem=rng.randrange(d-2)
        while rem>=2 and rng.randrange(5):
            l=rng.randrange(2,rem+1); tail.append(l); rem-=l
        if i%7==0: tail=[2]*((d-3)//2)
        if i%7==1: tail=[3]*((d-3)//3)
        r = 256*d+rng.randrange(10**(i%8))
        ratios(d,r,tail)
    print('PASS 600 exact beta expansions and compact second numerators')
    for i in range(2400):
        d=rng.randrange(5,31); C=rng.randrange(d-2)
        c=rng.randrange(C//2+1); u=rng.randrange((C-2*c)//3+1); e=rng.randrange(2)
        q=d*(d+1); Q=q*(d+2)
        if i%3==0:
            k=rng.randrange(1000); M=d*k+C-1
            R=(-(C+2)*M+C*d-2*C-2*c*d-2*c-6)%q
            P=(d+2)*(2*(c+1)*(C+d+3)-3*u*(d+1))+(d-1)*R
            S=(P-R*M)%Q
            if i%6==0: S+=rng.choice([0,1,d,d+1,d+2])
        else:
            R=rng.randrange(q); S=rng.randrange(Q)
        test_crt(d,C,c,u,e,R,S)
    print('PASS 2400 exact product-CRT versus brute period checks')
    expected={0:{(1,4)},2:set(),4:set(),6:{(1,1),(3,2)},8:set(),10:{(1,3)},12:{(3,5)},14:{(1,5),(3,2)},16:set(),18:set(),20:{(1,2),(3,5)},22:set()}
    for d in range(144,2400,2):
        actual=set()
        for k in [1,3]:
            for v in range((k+1)//2,5+(k-1)//2+1):
                n=k*(d+1)+19-2*v
                if n%12==0 and (v+3*(n//12)-3)%gcd(6,d+2)==0:
                    actual.add((k,v))
        assert actual==expected[d%24], (d,actual)
    print('PASS 1128 exact residue tables, 6 of 12 even classes excluded')
