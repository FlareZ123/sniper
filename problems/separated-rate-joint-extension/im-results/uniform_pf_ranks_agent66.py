"""Exact Gaussian PF thresholds for uniform intervals, via rational certificates.
Requires Python 3 and SymPy. All sign checks are exact; no floating-point data
are used in the proof. A failed check raises even when Python runs with -O.
"""
import argparse
import sympy as sp

s, u, a, z, x, E, J = sp.symbols('s u a z x E J', nonzero=True)
R = sp.Rational
BRACKETS = {
    3: ('2.60873366246159', '2.60873366246161'),
    4: ('1.5', '1.5'),
    5: ('1.03838127858288', '1.03838127858290'),
    6: ('0.78700562131918', '0.78700562131920'),
    7: ('0.63001605967306', '0.63001605967308'),
    8: ('0.52323390906743', '0.52323390906746'),
}

def check(test, name):
    if not test:
        raise RuntimeError(name)


def bernstein(p, v, lo, hi):
    """Coefficients in the Bernstein basis after v=lo+(hi-lo)*t."""
    t = sp.Dummy('t')
    q = sp.Poly(sp.expand(p.subs(v, lo+(hi-lo)*t)), t)
    if q.is_zero:
        return [sp.Integer(0)]
    d = q.degree()
    return [sp.expand(sum(q.nth(j)*sp.binomial(i,j)/sp.binomial(d,j)
                          for j in range(i+1))) for i in range(d+1)]


def poly_range(p, lo, hi):
    b = bernstein(p, s, lo, hi)
    check(all(v.is_Rational for v in b), 'nonrational interval coefficient')
    return min(b), max(b)


def J_bounds(t, n=40):
    term = total = R(1)
    for i in range(1, n+1):
        term *= t/R(2*i+1)
        total += term
    first = term*t/R(2*n+3)
    ratio = t/R(2*n+5)
    check(0 <= ratio < 1, 'series tail ratio')
    return total, total+first/(1-ratio)


def product_range(a, b):
    vals = [v*w for v in a for w in b]
    return min(vals),max(vals)


def affine_range(p, lo, hi):
    p=sp.Poly(p,J)
    check(p.degree()<=1, 'not affine in J')
    jl=J_bounds(lo)[0]; jh=J_bounds(hi)[1]
    L,U=product_range(poly_range(p.nth(1),lo,hi),(jl,jh))
    l,h=poly_range(p.nth(0),lo,hi)
    return L+l,U+h


def new_block(k):
    f=[J]+[sp.Integer(0) if n%2 else sp.expand(
        sp.cancel(-sp.hermite_prob(n-1,a)/a).subs(a,sp.sqrt(s)))
        for n in range(1,2*k-1)]
    ids=list(range(int(k%2==0),k,2))
    return sp.expand(sp.Matrix(len(ids),len(ids),lambda i,j:
        (-1)**ids[j]*f[ids[i]+ids[j]]).det(method='domain-ge'))


def kernels(k):
    """Derive piecewise Laplace density and prove boundary cancellation."""
    f=[2*a*J]+[(-1)**(n-1)*(sp.hermite_prob(n-1,z+a)/E-
        sp.hermite_prob(n-1,z-a)*E) for n in range(1,2*k-1)]
    W=sp.Matrix(k,k,lambda i,j:(-1)**j*f[i+j]).det(method='domain-ge')
    W=sp.expand(W.subs(z,x/a)/(2*a if k%2 else 1))
    A=sp.expand(W.coeff(J)/2)
    B=sp.expand(W.subs(J,0))
    check(sp.expand(W-2*J*A-B)==0,'determinant not affine in J')
    shifts=range(1-k,k,2)
    check(sp.expand(A-sum(A.coeff(E,l)*E**l for l in shifts))==0,
          'unexpected Laurent exponent')
    D=[sp.Integer(1)]
    for i in range(sp.Poly(A,x).degree()):
        D.append(sp.expand(sp.diff(D[-1],u)-a*a*u*D[-1]))
    P={}
    for l in shifts:
        p=sp.Poly(A.coeff(E,l),x)
        v=sp.expand(sum(c*(-1)**m[0]*D[m[0]] for m,c in p.terms()))
        P[l]=sp.expand(v.subs(a,sp.sqrt(s)))
        check(sp.Poly(P[l],s,u).domain.is_QQ or sp.Poly(P[l],s,u).domain.is_ZZ,
              'nonrational density polynomial')
        for (m,),c in p.terms():
            for j in range(m):
                B+=E**l*c*(-1)**j*x**(m-1-j)*(E*D[j].subs(u,1)-E**-1*D[j].subs(u,-1))
    check(sp.expand(B)==0,'boundary residual')
    for l in shifts:
        check(sp.expand(P[l]-P[-l].subs(u,-u))==0,'density not even')
    return P


def certify(k):
    lo,hi=map(R,BRACKETS[k]); p=new_block(k)
    if k>3:
        check(k*hi < (k-1)*R(BRACKETS[k-1][0]),'scaled thresholds not decreasing')
    if lo==hi:
        check(affine_range(p,lo,hi)==(0,0),'exact center root')
    else:
        check(affine_range(p,lo,lo)[0]>0,'left center sign')
        check(affine_range(p,hi,hi)[1]<0,'right center sign')
    # 2s J'=(s-1)J+1 by integrating derivative of u*w(u).
    derivative=sp.expand(2*s*sp.diff(p,s)+((s-1)*J+1)*sp.diff(p,J))
    check(affine_range(derivative,lo,hi)[1]<0,'center crossing not simple')
    P=kernels(k)
    all_signs=[]; patterns=[]
    for l in sorted(P):
        if l<0: continue
        coeffs=bernstein(P[l],u,0 if l==0 else -1,1)
        signs=[]
        for c in coeffs:
            low,high=poly_range(c,lo,hi)
            if low>0: signs.append('+')
            elif high<0: signs.append('-')
            elif low==high==0: signs.append('0')
            else: raise RuntimeError(f'ambiguous density sign: k={k}, shift={l}, c={c}')
        all_signs.extend(v for v in signs if v!='0')
        patterns.append(f'{l}:{"".join(signs)}')
    check(all_signs and all_signs[0]=='-' and all_signs[-1]=='+' and
          ''.join(all_signs)==''.join(sorted(all_signs,reverse=True)),
          'not a single negative-to-positive sign change')
    # In Python lexical order '-' > '+', so reverse order is '-' then '+'.
    print(f'k={k} root=[{BRACKETS[k][0]}, {BRACKETS[k][1]}]; '+ ' '.join(patterns),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-rank',type=int,default=8,choices=range(3,9))
    args=parser.parse_args()
    for k in range(3,args.max_rank+1):
        certify(k)
    print('PASS: exact center root and derivative signs, Laplace identities, radial variation',flush=True)
