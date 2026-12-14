#!/usr/bin/env python3
"""Independent exact SymPy resultant/factor verification of Agent89's r3/r4 certificate.

Unlike check_cross34_agent89.py, uses SymPy's native polynomial resultant twice,
not the author's custom linear-resultant/Bareiss code. Every integer is exact.
Requires sympy>=1.13. Run from any working directory:
  python problems/threshold-eccentricity-spectrum/sims/independent_cross34_agent140.py
"""
from pathlib import Path
import json
import sympy as sp

b,c,d,e=sp.symbols('b c d e')
names={'b':b,'c':c,'d':d,'e':e}
n=c+e
zz=b+d
m1=b*c+zz*e
m2=b*b*c+zz*zz*e
R=m1-n-zz-14
V=m2-n-(zz+14)**2-2*R
offset=-b*c*d-15*b*n-34*c*d*e+5*c*d-15*d*e+65*n
W=8*b*c*d*e+offset+(6*n-zz-18)*R+V
H=c*d*(-30*b*e+20*e+7*b-6)+(104*b-84)*(c+e)+104*d*e-6*b-6*d-84
A=sp.expand(V*W-6*R**3)
B=sp.expand(6*R*n*(zz+13)-6*n*V-(zz+13)*W+6*R**2-24*b*c*d*e)

def check_rule(factor,x,previous):
    polynomial=sp.Poly.from_list(factor['coefficients'],x,domain=sp.ZZ)
    rule=factor['exclusion']
    kind=rule['kind']
    if kind=='positive-shift':
        shifted=polynomial.shift(1)
        assert [int(a) for a in shifted.all_coeffs()]==rule['shift_coefficients']
        assert all(co>=0 for co in shifted.all_coeffs())
        assert shifted.eval(0)>0
    elif kind=='no-root-modulo':
        modulus=rule['modulus']
        residues=[int(polynomial.eval(i)%modulus) for i in range(modulus)]
        assert residues==rule['residues']
        assert all(z!=0 for z in residues)
    elif kind=='earlier-case':
        assert (rule['fixed'],rule['value']) in previous
        assert rule['fixed']==str(x)
        assert polynomial.eval(rule['value'])==0
        assert polynomial.degree()==1
    elif kind=='linear-nonpositive-or-nonintegral':
        assert polynomial.degree()==1
        root=-sp.Rational(polynomial.nth(0),polynomial.nth(1))
        assert root<=0 or not root.is_integer
        assert str(root)==rule['root']
    else:
        raise AssertionError(('unknown rule',kind))
    return polynomial.as_expr()**factor['multiplicity']

def main():
    source=Path(__file__).with_name('cross34_certificate_agent89.json')
    doc=json.loads(source.read_text())
    assert len(doc['cases'])==12
    shifted=sp.Poly(-H.subs({x:x+4 for x in (b,c,d,e)},simultaneous=True),b,c,d,e)
    assert len(shifted.terms())==16 and min(shifted.coeffs())>0
    assert shifted.coeff_monomial(1)==1860
    previous=set()
    covered=set()
    for case in doc['cases']:
        fixed=names[case['fixed']]
        value=case['value']
        y,z=[names[k] for k in case['eliminate']]
        x=names[case['remaining']]
        assert {fixed,y,z,x}==set(names.values())
        assert value in (1,2,3) and (str(fixed),value) not in covered
        p=sp.Poly(A.subs(fixed,value),y,z,x).primitive()[1].as_expr()
        q=sp.Poly(B.subs(fixed,value),y,z,x).primitive()[1].as_expr()
        h=sp.Poly(H.subs(fixed,value),y,z,x).primitive()[1].as_expr()
        first=sp.resultant(p,h,y)
        second=sp.resultant(q,h,y)
        result=sp.Poly(sp.resultant(first,second,z),x,domain=sp.ZZ)
        target=sp.Integer(case['constant'])
        for factor in case['factors']:
            target *= check_rule(factor,x,previous)
        assert result==sp.Poly(target,x,domain=sp.ZZ), (fixed,value,'resultant mismatch')
        assert result.degree()==sum((len(f['coefficients'])-1)*f['multiplicity']
                                    for f in case['factors'])
        print('PASS',fixed,value,'degree',result.degree(),flush=True)
        previous.add((str(fixed),value))
        covered.add((str(fixed),value))
    assert covered=={(str(k),v) for k in (b,c,d,e) for v in (1,2,3)}
    print('INDEPENDENT_CROSS34_ALL_TWELVE_EXACT_PASS')

if __name__=='__main__':
    main()
