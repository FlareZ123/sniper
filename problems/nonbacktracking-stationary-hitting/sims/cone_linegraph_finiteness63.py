"""Exact all-order finiteness certificates for regular line-graph complements.

No graph census or numerical algebraic-root test is used.  SymPy performs
exact polynomial arithmetic over Q; every Bezout identity is reconstructed
and checked over Z.  No integer factorization or probable-prime test is used.
"""
import argparse
import json
from math import gcd, isqrt, lcm, prod
from functools import reduce
from pathlib import Path
import sympy as S

p = S.symbols('p')

def scalar_functions(X, f, b):
    u = X - 1 - f
    q = b + 1
    a = p - 1
    Y = S.Rational(X, b) * a
    s = X + Y
    t, w, wo, h = 1/s, 1/(u+p), u/(q*(u+p)), X/s
    eta = 1/(h/w + (1-h)/wo)
    Gi, Go = 1/(1-t-w), 1/(1-t-wo)
    ci, co, cross = 1/(1-2*w), 1/(1-2*wo), 1/(1-w-wo)
    A0 = (1-2*t)*t/(1+eta)
    U = A0 + (w-t)**2
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    W = A0 + (wo-t)**2
    return tuple(S.cancel(k) for k in (Go,cross,co,ci,Gi,U,D,Q,W))

def integer_numden(expr):
    nn, dd = map(lambda z:S.Poly(z,p,domain=S.QQ), S.fraction(S.cancel(expr)))
    mul = lcm(*(int(k.q) for z in (nn,dd) for k in z.all_coeffs()))
    n, d = (S.Poly(z.as_expr()*mul,p,domain=S.ZZ) for z in (nn,dd))
    content = reduce(gcd, (abs(int(k)) for z in (n,d) for k in z.all_coeffs()))
    n, d = n.exquo_ground(content), d.exquo_ground(content)
    if d.LC() < 0: n,d = -n,-d
    assert S.gcd(n,d).degree() == 0
    assert S.cancel(n.as_expr()/d.as_expr()-expr) == 0
    return n,d

def integer_bezout(J, f):
    aa, bb, gg = S.gcdex(J, f)
    assert gg.degree() == 0 and gg.LC() != 0
    aa, bb = aa.exquo_ground(gg.LC()), bb.exquo_ground(gg.LC())
    C = lcm(*(int(k.q) for z in (aa,bb) for k in z.all_coeffs()))
    A, B = (S.Poly(z.as_expr()*C,p,domain=S.ZZ) for z in (aa,bb))
    assert A*J+B*f == S.Poly(C,p,domain=S.ZZ)
    assert C > 0
    return C

def admissible_pairs(b):
    q=b+1
    for N in range(4,7*b):
        for r in range(3,N):
            if N*r%2: continue
            X=N*r//2
            u=X-2*r+1
            if (u>=1 and b<X and u!=q and X*u>b*q and
                    gcd(b//gcd(b,X),u//gcd(u,q))==1):
                yield N,r

def positive_trace_certificate():
    X,u,q,d,m=S.symbols('X u q d m')
    k=u-q
    H=k+2
    J=X*(q*d-u)*(d-H)-(q-1)*q*d
    # At a root of J, t+wo=1 and this is exactly Lambda/ci.
    x=S.cancel(q*(d-2)/(u-q)+(u+1)+(d-u-1)*(d-2)/(d-1-u/q))
    n,e=map(lambda z:S.Poly(z,d),S.fraction(x))
    n2,n1,n0=n.all_coeffs()
    e1,e0=e.all_coeffs()
    A,B,C=S.Poly(J,d).all_coeffs()
    # Multiply reduced numerator/denominator by A; trace in Q[d]/(J).
    aa=n1*A-n2*B; bb=n0*A-n2*C
    ee1=e1*A; ee0=e0*A
    norm_e=ee0**2*A-ee0*ee1*B+ee1**2*C
    trace_n=2*aa*ee1*C-(aa*ee0+bb*ee1)*B+2*bb*ee0*A
    T=S.factor(S.cancel(trace_n/norm_e))
    assert S.factor(norm_e) != 0
    K,Q0,H0,V,U=S.symbols('K Q0 H0 V U')
    # u>q: k=K+1, q=Q0+2, X>0. All numerator coefficients positive.
    ep=S.factor((T-4).subs(u,q+K+1))
    pn,pd=S.fraction(ep)
    positive1=S.Poly(S.expand(pn.subs(q,Q0+2)),X,K,Q0)
    assert all(c>0 for c in positive1.coeffs())
    assert S.factor(pd) == X*(K+1)*q**2*(K*X+K+X+2*q+1)
    # q-u=h>=2, m=h+V, u=m+U. The hypotheses imply U,V>=0.
    h=H0+2
    sub={q:u+h,X:u+2*(h+V)+1}
    ep=S.factor((T-4).subs(q,u+h).subs(X,u+2*(h+V)+1))
    pn,pd=S.fraction(ep)
    positive2=S.Poly(S.expand(pn.subs(u,h+V+U)),U,H0,V)
    assert all(c>0 for c in positive2.coeffs())
    expected_den=h*(h+u)**2*(2*h+u+2*V+1)*(2*h*h+h*u+2*h*V-2*u)
    assert S.expand(pd-expected_den)==0
    # Compact human proof: T-4 is increasing in X in the h>=2 regime,
    # and at X=u+2h+1 its numerator has six positive coefficient formulas.
    hh,UU=S.symbols('hh UU')
    qq=u+hh
    monotone_formula=(u*u*(qq-1)/(qq*qq)+qq/hh-3*hh/qq
        -u*(qq-1)/(hh*X)
        -u*(hh*u*(qq-1)+qq*(qq+u))/(qq*qq*(X*hh-qq-u)))
    assert S.cancel((T-4).subs(q,qq)-monotone_formula)==0
    aa=[hh**4*(3*hh-5)*(6*hh**2+hh+3),
        hh**3*(57*hh**3-45*hh**2-hh-51),
        2*hh**2*(34*hh**3-27*hh**2-12*hh-29),
        hh*(38*hh**3-41*hh**2-19*hh-26),
        10*hh**3-15*hh**2-4*hh-4,hh*(hh-2)]
    den_min=hh*(hh+u)**2*(2*hh+u+1)*(2*hh*hh+hh*u-2*u)
    min_num=S.cancel(monotone_formula.subs(X,u+2*hh+1)*den_min)
    assert S.expand(min_num.subs(u,hh+UU)-sum(a*UU**j for j,a in enumerate(aa)))==0
    assert all(c>=0 for a in aa for c in S.Poly(S.expand(a.subs(hh,H0+2)),H0).coeffs())
    # h=1 compatibility gives u | 2m+1; the line-graph order conditions
    # reduce the only possibilities to the following two pairs.
    exceptions=[]
    for mm in range(2,6):
        for uu in range(mm*(mm-1)//2,2*mm+2):
            if (2*mm+1)%uu:continue
            XX=uu+2*mm+1
            if 2*XX%(mm+1):continue
            NN=2*XX//(mm+1)
            if NN<mm+2:continue
            exceptions.append([NN,mm+1,uu])
    assert exceptions==[[4,3,1],[7,4,7]]
    assert S.factor(T.subs({X:6,u:1,q:2}))==4
    assert S.factor(T.subs({X:14,u:7,q:8}))==S.Rational(1023,32)
    # In the first exception, x is not identically 2 modulo J.
    xx=S.cancel(x.subs({u:1,q:2}))
    jj=S.Poly(J.subs({X:6,u:1,q:2}),d)
    assert S.gcd(jj,S.Poly(S.fraction(S.cancel(xx-2))[0],d)).degree()==0
    # Den(1+eta) is F. It cannot be proportional to irreducible J:
    # the leading coefficients demand J=X F, while constants are opposite.
    F=q*d*(d-1)-u*H
    assert S.expand(J-X*F+(X*(q*H+u-q)+(q-1)*q)*d-2*X*u*H)==0
    # The numerator of prescribed W at the J-pole is a product of linear
    # factors in d. No nonconstant irreducible quadratic can divide it.
    v=u/(q*d)
    eta_pole=q*v/(q+X*(u-q)*(1-v))
    W_pole=(2*v-1)*(1-v)/(1+eta_pole)+(2*v-1)**2
    W_factored=(2*v-1)*v*(X*(u-q)+(2*q-X*(u-q))*v)/(q*(1+v)+X*(u-q)*(1-v))
    assert S.cancel(W_pole-W_factored)==0
    return {
      'trace_positive_coefficients_u_gt_q':len(positive1.terms()),
      'trace_positive_coefficients_q_minus_u_ge_2':len(positive2.terms()),
      'trace_coefficient_minima':[int(min(positive1.coeffs())),int(min(positive2.coeffs()))],
      'h1_cases':exceptions,
      'h1_traces':['4','1023/32'],
      'trace_formula':str(T),
    }

def b2_case(N,r):
    b=2;q=3;X=N*r//2;f=2*r-2;u=X-2*r+1;m=r-1
    vv=scalar_functions(X,f,b)
    pairs=[integer_numden(z) for z in vv]
    (gn,J),(cn,cd),(on,od),(cin,cid),(gin,gid),(un,ud),(dn,dd),(qn,qd),(wn,wd)=pairs
    x=S.cancel((vv[4]+(u+1)*vv[3]+(p-1)*vv[1])/vv[3])
    fs=dict(zip(['numGo','denc','denco','numci','denci','denU','denD','denQ','numW'],[gn,cd,od,cin,cid,ud,dd,qd,wn]))
    for name,z in [('x',x),('x-1',x-1),('x-2',x-2)]:fs[name]=integer_numden(z)[0]
    cs=range(max(0,2*r-N),r)
    for c in cs:fs['Qminus_'+str(c)]=integer_numden(x*x+(m-3)*x+c-2*m+2)[0]
    constants={name:integer_bezout(J,z) for name,z in fs.items()}
    C=prod(constants.values())
    A,B,C0=map(int,J.all_coeffs())
    delta=B*B-4*A*C0
    rr=isqrt(delta)
    assert delta>0 and rr*rr<delta<(rr+1)*(rr+1)
    assert A>=1 and B>=0 and C0>=0
    return {'N':N,'r':r,'X':X,'u':u,'J_coefficients':[A,B,C0],
      'discriminant':delta,'discriminant_floor_sqrt':rr,
      'local_matching_sizes':list(cs),'bezout_constants':constants,
      'C':str(C),'C_decimal_digits':len(str(C)),
      'bound':'J(p) divides C^2; p<=C; Y<=X(C-1)/2'}

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--json',default=None)
    parser.add_argument('--trace-only',action='store_true')
    args=parser.parse_args()
    report={'trace_certificate':positive_trace_certificate()}
    if not args.trace_only:
        cases=[b2_case(N,r) for N,r in admissible_pairs(2)]
        assert len(cases)==26
        assert sum(len(c['bezout_constants']) for c in cases)==395
        report.update({'b2_cases':cases,'b2_pair_count':26,'b2_integer_bezout_identities':395,
          'max_C_decimal_digits':max(c['C_decimal_digits'] for c in cases)})
    if args.json:Path(args.json).write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='b2_cases'},sort_keys=True))
    print('PASS: exact trace positivity and stated finite-profile certificate')

if __name__=='__main__':main()
