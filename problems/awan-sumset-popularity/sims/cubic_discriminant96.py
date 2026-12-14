"""Deterministic finite diagnostics for cubic congruence root-cover lemmas."""
from itertools import product
from math import gcd


def valuation(n, p):
    if n == 0:
        return None
    n = abs(n)
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def disc(a,b,c,d):
    return b*b*c*c - 4*a*c**3 - 4*b**3*d - 27*a*a*d*d + 18*a*b*c*d


# F(x,y)=a*y^3+b*x*y^2+c*x^2*y+d*x^3; add linear terms l*x+m*y.
forms = [(1,0,0,2),(2,0,0,1),(3,1,1,1),(1,1,-1,2),(-2,3,4,-1),
         (1,-3,3,-1),(3,0,-1,0),(6,2,-3,1)]
cases = 0
bad_leading = 0
homogeneous = 0
for (a,b,c,d),(p,e) in product(forms, [(2,i) for i in range(1,7)]+[(3,i) for i in range(1,5)]+[(5,i) for i in range(1,4)]+[(7,i) for i in range(1,3)]):
    q = p**e
    for x in range(q):
        for l,m in [(0,0),(1,0),(0,1),(1,-1)]:
            bx,cx,dx=b*x,c*x*x+m,d*x**3+l*x
            delta=disc(a,bx,cx,dx)
            roots=[y for y in range(q) if (((a*y+bx)*y+cx)*y+dx)%q==0]
            v=valuation(delta,p)
            exponent=0 if v is None else max(0,e-v//2)
            assert len({y%p**exponent for y in roots})<=3,(a,b,c,d,p,e,x,l,m,roots,exponent)
            cases+=1
            bad_leading+=int(a%p==0)
            if l==m==0 and disc(a,b,c,d)!=0:
                j=valuation(x,p)
                j=e if j is None else j
                u=valuation(a,p)
                v0=valuation(a*a*disc(a,b,c,d),p)
                loss=u+v0//2
                exponent=max(0,max((e+2)//3,e-2*j)-loss)
                assert len({y%p**exponent for y in roots})<=3
                homogeneous+=1

# Exact elementary weighted mean exponents and additive expansions.
weight_cases=0
for p,e in product([2,3,5,7],range(1,14)):
    J=(e+2)//3
    w=lambda j:p**min(2*j,e-J)
    cs=[w(0)]+[w(j)-w(j-1) for j in range(1,J+1)]
    assert sum(cs)==w(J)<=p**e
    for j in range(J+4):
        assert sum(cs[:j+1])==w(j)
        assert min(2*j,e-J)-j<=e//3
        assert min(2*j,e-J)==e-max(J,e-2*j)
        weight_cases+=1
    assert sum(c*p**(J-j) for j,c in enumerate(cs)) <= (e+1)*p**(J+e//3)

# Sharp homogeneous lower bound at p^(3t), in the full residue square.
for p,t in [(2,1),(2,2),(3,1),(5,1)]:
    q=p**(3*t)
    subset=range(0,q,p**t)
    assert len(subset)**2==p**(4*t)
    assert all((x**3+2*y**3)%q==0 for x,y in product(subset,repeat=2))

print(f'root-cover cases={cases}, including bad-leading={bad_leading}; homogeneous={homogeneous}; weight-cases={weight_cases}; sharp lower cases=4; PASS')
