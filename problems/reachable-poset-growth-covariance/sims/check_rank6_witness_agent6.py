"""Exact finite weak-not-strong witness through rank 6 (Agent 6).
Requires Python 3 and SymPy. All decisive tests use exact rational arithmetic.
Imports the exhaustive rank-four/rank-five row checker from this directory.
"""
import sympy as S
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from sympy.polys.matrices import DomainMatrix
import check_rank4_rigidity_agent6 as R
F,q=field('q',QQ);a=F(1);b=F(5);p=F(-1)/10;c=a+b
u=1+p;v=1+q;w=1-(c*p+b*q)/a;k=1-p/c;s=1-2*a*q/b
z={70:1/u-1,76:1/v-1,72:1/w-1,206:1/k-1,204:1/s-1,68:F(0),78:F(0)}
d={132:0,134:2*z[70],136:z[72],140:z[76],142:z[70],152:2*z[72],156:2*z[76],158:0,396:z[204],398:2*z[70]+z[206],404:2*z[76]+z[72],412:2*z[76]+z[204],414:z[206],924:3*z[204],926:3*z[206]}
x={132:F(1),158:F(1),140:v,396:s,142:u,414:k}
def fill2(row,i,j):
    rhs=sum(row[h]*(1-x[h]) for h in row if h not in (i,j))+row[i]+row[j]
    rhs2=-sum(row[h]*d[h]*x[h] for h in row if h not in (i,j));det=d[i]-d[j]
    x[i]=(rhs2-d[j]*rhs)/(row[i]*det);x[j]=(d[i]*rhs-rhs2)/(row[j]*det)
fill2({134:c,136:2*a,140:2*b},134,136)
fill2({142:2*c,152:a,156:b},152,156)
fill2({134:u,142:a*(p+2),158:a*a,398:c*(u+k),414:a*c*(1+k),926:c*c*k},398,926)
fill2({134:c*u,136:a*w,140:b*v,142:a*c*u,152:2*a*a*w,156:a*b*v,398:c*c*u,404:a*b*(w+v),412:b*b*v},404,412)
row={132:1,140:2*a*(v+1),156:2*a*a*v,396:b*(s+1),404:2*a*a*v,412:2*a*b*(s+v),924:b*b*s}
x[924]=1+sum(row[h]*(1-x[h]) for h in row if h!=924)/row[924]
res=sum(row[h]*d[h]*x[h] for h in row)
qS=S.Symbol('q')
P=S.Poly(res.numer.as_expr(),qS)
expected=S.Poly.from_list([561161965546875000,-182204869765625000,-3445691077080500000,5539536072566363750,-1259441075936577375,16893419204033500,-156450608194537165,69762395755775006,-9308750772613095,359156408230200,3665866516875],qS)
assert P.monic()==expected.monic()
lo=S.Rational(17450026104193,10**14);hi=S.Rational(17450026104194,10**14)
assert P.eval(lo)*P.eval(hi)<0 and P.count_roots(lo,hi)==1
def mul(A,B):
    out=[a*b for a in A for b in B];return min(out),max(out)
def horner(P,I):
    out=(0,0)
    for a in S.Poly(P,qS).all_coeffs():
        out=mul(out,I);out=(out[0]+a,out[1]+a)
    return out
def bound(f):
    num,den=S.fraction(S.cancel(f));A=horner(num,(lo,hi));B=horner(den,(lo,hi))
    assert B[0]*B[1]>0,(f,B)
    return mul(A,(1/B[1],1/B[0]))
for expr in [u,v,w,k,s]:
    I=bound(expr.as_expr());assert I[0]>S.Rational(2,3) and I[1]<S.Rational(5,4)
for i in x:
    I=bound(x[i].as_expr());assert I[0]>0 and I[1]<10,(i,I)
# independently derive all defect codes from deletion multiplicities
sub={R.a:1,R.b:5,R.t:1,R.p:-S.Rational(1,10),R.q:qS}
for h,row in R.W.items():
    if h[-1]!='3':continue
    row={i:S.cancel(expr.subs(sub)) for i,expr in row.items()}
    for i in row:
        assert sum(z.get(h,F(0))*n for h,n in R.deletions(i).items())==d[i]
    f=S.cancel(sum(expr*(x[i].as_expr()-1) for i,expr in row.items()))
    g=S.cancel(sum(expr*F(d[i]).as_expr()*x[i].as_expr() for i,expr in row.items()))
    assert S.rem(S.fraction(f)[0],P.as_expr(),qS)==0,(h,f)
    assert S.rem(S.fraction(g)[0],P.as_expr(),qS)==0,(h,g)
print('PASS: all rank-five M=3 history equations and strict positivity')
# M=2: exact rref and fixed rational free coordinates.
W={h:{i:S.cancel(expr.subs(sub)) for i,expr in row.items()} for h,row in R.W.items() if h[-1]=='2'}
cs=sorted({i for row in W.values() for i in row})
assert len(cs)==27 and len(W)==14 and len(x)==15
d2={i:S.cancel(sum((z.get(h,F(0))*n).as_expr() for h,n in R.deletions(i).items())) for i in cs}
A=S.Matrix([[row.get(i,0) for i in cs] for row in W.values()]+[[row.get(i,0)*d2[i] for i in cs] for row in W.values()])
B=S.Matrix([sum(row.values()) for row in W.values()]+[0]*len(W));AB=A.row_join(B)
RR,piv=DomainMatrix.from_Matrix(AB).convert_to(QQ.frac_field(qS)).rref()
assert piv==(0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,20,21)
free=[i for i in range(len(cs)) if i not in piv]
Q=S.Rational
bycode={8984:Q(6299,5000),8990:Q(15683,10000),25368:Q(257,10000),25370:Q(2931,5000),25374:Q(257,10000),25500:Q(1859,2000),25502:Q(99,100)}
vals={i:bycode[cs[i]] for i in free};assert len(vals)==7
RR=RR.to_Matrix();XX=dict(vals)
for j,i in enumerate(piv):XX[i]=S.factor(RR[j,len(cs)]-sum(RR[j,h]*vals[h] for h in free))
assert all(S.cancel(expr)==0 for expr in A*S.Matrix([XX[i] for i in range(len(cs))])-B)
for i in XX:
    I=bound(XX[i]);assert I[0]>0 and I[1]<10,(cs[i],I)
# Rank-four weight bounds and rank-five completion are given in the proof.
assert 1+4+6*5+4+1==40 and 40-(5+2+1)==32
print('PASS: all rank-five M=2 equations identically, strict positivity, and algebraic root')
