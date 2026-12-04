#!/usr/bin/env python3
"""Exact diagnostics for the p-adic cubic separation / target classification.
No numerical roots or floating arithmetic; the proof itself is analytic.
"""
from math import factorial, comb


def prime(p):
    return p >= 2 and all(p % j for j in range(2, 1 + __import__('math').isqrt(p)))


def moments(p, a, t):
    d = (p-1)//3 if p % 3 == 1 else (p+1)//3
    f = [(a*x**3+t*x) % p for x in range(p)]
    c = [sum(pow(x,j,p) for x in f) * pow(factorial(j),-1,p) % p for j in range(d+3)]
    if p % 3 == 1:
        v = -pow(a,d,p)*pow(factorial(d),-1,p)%p
        h = -(comb(d+2,3)*pow(a,d-1,p)*t**3 + (pow(a,d+2,p) if p==7 else 0))*pow(factorial(d+2),-1,p)%p
    else:
        v = -d*pow(a,d-1,p)*t*pow(factorial(d),-1,p)%p
        h = -comb(d+2,4)*pow(a,d-2,p)*t**4*pow(factorial(d+2),-1,p)%p
    assert c[:d] == [0]*d and c[d:d+3] == [v,0,h], (p,a,t,c,v,h)
    if v:
        j = h*pow(v,-1,p)%p
        if p-1-2*d == 2:
            j = (j+pow(v,-2,p))%p
        return j
    return None


def rational(c):
    return all(x == c[1] for x in c[2:])


def test_targets(p):
    # Cubic coefficient groups indexed by w=t^3/a, t!=0.
    # A and B have been translated to a x^3 + t x; on n=0 mod p
    # the translation constant disappears. Parameter tuple (a,b,c).
    groups = []
    for w in range(1,p):
        wi = pow(w,-1,p)
        group=[]
        for t in range(1,p):
            a = t**3*wi%p
            ai=pow(3*a,-1,p)
            group += [(a,b,(t+b*b*ai)%p) for b in range(p)]
        groups.append(group)
    squares={x*x%p for x in range(1,p)}
    cubes={x**3%p for x in range(1,p)}
    # remaining quadratic and monomial groups. For p=3 mod 4 and
    # p=2 mod 3 the two monomial bases coincide with the two quadratic bases.
    quad=[[(0,b,c) for b in range(1,p) if (b in squares)==sq for c in range(p)] for sq in (True,False)]
    mono=[[(a,b,b*b*pow(3*a,-1,p)%p) for a in range(1,p) for b in range(p)]]
    if p%3==1:
        cosets=[]
        for a in range(1,p):
            s=frozenset(a*x%p for x in cubes)
            if s not in cosets:cosets.append(s)
        mono=[[(a,b,b*b*pow(3*a,-1,p)%p) for a in s for b in range(p)] for s in cosets]
        # Each of the two slopes and each coset are distinct at power p.
        groups+=quad+mono
    elif p%4==3:
        groups += [q+mono[0] for q in quad]
    else:
        groups+=quad+mono
    def test_group(g,u,v,z):
        count=[0]*p
        for a,b,c in g:count[(a*z+b*v+c*u)%p]+=1
        return rational(count)
    successes=0
    for u in range(p):
        ui=pow(4*u,-1,p) if u else 0
        for v in range(p):
            for z in range(p):
                actual=all(test_group(g,u,v,z) for g in groups)
                expected=(u!=0 and (z-3*v*v*ui)%p==0) or (u==v==0 and (p%3==2 or z==0))
                assert actual==expected, (p,u,v,z,actual,expected)
                successes+=actual
    print('p=',p,'targets=',p**3,'integer-weight=',successes,'obstructed=',p**3-successes,flush=True)


def main():
    checked=0
    for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        assert prime(p)
        j0=moments(p,1,1)
        for e in range(1,p):
            j=moments(p,e,e)
            assert (j==j0)==(e*e%p==1), (p,e,j0,j)
            checked+=1
        if p>=13:
            js={moments(p,1,t) for t in range(1,p)}
            # a=1 fixes cubic-class restrictions. Vary a to check every w.
            expected={}
            for a in range(1,p):
                for t in range(1,p):
                    # exact moments checked for p up through 23; for larger p
                    # the identity was checked on the scaled family above.
                    if p>23:break
                    j=moments(p,a,t); w=t**3*pow(a,-1,p)%p
                    assert j==expected.setdefault(w,j)
            if expected:assert len(set(expected.values()))==p-1
    print('scaled spectra moment checks:',checked,flush=True)
    for p in (13,17,19,23):test_targets(p)
    print('PASS',flush=True)
if __name__=='__main__':main()
