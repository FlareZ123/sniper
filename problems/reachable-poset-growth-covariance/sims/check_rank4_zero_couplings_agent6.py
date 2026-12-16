"""Exact vanishing-second-coupling exclusion, Agent 6.
Uses the companion exhaustive row checker, plus symbolic univariate elimination.
No external solver or floating-point decisions."""
import sympy as S
import check_rank4_rigidity_agent6 as R4
a,p,z=S.symbols('a p z')
u=1+p;w=1-p;k=1-p/a
W={h:{i:S.cancel(v.subs(R4.q,0)).subs({R4.b:0,R4.a:a,R4.p:p}) for i,v in row.items()} for h,row in R4.W.items() if h[-1]=='3'}
def check(combination,target):
    for i in R4.reps:
        assert S.cancel(sum(r*W[h].get(i,0) for h,r in combination.items())-target.get(i,0))==0
check({'11233':1,'12233':-1,'12333':S.Rational(1,3)},{158:3*a**4})
check({'12333':1/(3*a*a)},{134:1,136:2})
check({'12233':1/(2*a**3),'12333':-1/(3*a**3)},{142:2,152:1})
check({'11223':1/(2*a**3),'12223':-1/(4*a**3)},{142:1,158:a,414:a})
check({'12223':1/(2*a*a)},{134:u,136:w,142:a*u,152:2*a*w,398:a*u})
check({'11123':1/(a*a)},{134:u,142:a*(p+2),398:a*(u+k),158:a*a,414:a*a*(1+k),926:a*a*k})
for i,ds in {134:[70,70],136:[72],142:[70,78],152:[72,72],158:[78,78],398:[70,70,206],414:[78,78,206],926:[206,206,206]}.items():
    assert sorted(j for j in R4.deletions(i).elements() if j in [70,72,78,206])==sorted(ds)
print('PASS: boundary sparse rows and deletion codes')
x={142:3*u/(3+p),152:3*w/(3+p),158:S.Integer(1)}
d0=z-1;d70=z/u-1;d72=z/w-1;d206=z/k-1
d={134:2*d70-2*d0,136:d72-2*d0,142:d70-d0,152:2*d72-2*d0,158:S.Integer(0),398:2*d70+d206-2*d0,414:d206,926:3*d206-2*d0}
x[414]=S.factor(1+(1-x[142])/a)
D=a*a*(3+p)-5*a*p+3*p*p
zr=(a-p)*(a*(3+p)-2*p)/D
assert S.cancel(d[142].subs(z,zr)*x[142]+a*d[414].subs(z,zr)*x[414])==0
assert S.cancel(zr-1+p*p*(a+1)/D)==0
d={i:S.factor(v.subs(z,zr)) for i,v in d.items()}
x[134]=S.factor(3*d[136]/(d[136]-d[134])); x[136]=S.factor((3-x[134])/2)
rows=[({134:u,136:w,142:a*u,152:2*a*w,398:a*u},398),({134:u,142:a*(p+2),398:a*(u+k),158:a*a,414:a*a*(1+k),926:a*a*k},926)]
res=[]
for row,K in rows:
    x[K]=S.factor(1+sum(v*(1-x[i]) for i,v in row.items() if i!=K)/row[K])
    res.append(S.factor(sum(v*d[i]*x[i] for i,v in row.items())))
F,G=[S.factor(S.fraction(f)[0]/p) for f in res]
assert S.Poly(F,a,p).total_degree()>0 and S.Poly(G,a,p).total_degree()>0
factors=S.factor_list(S.resultant(F,G,p),a)[1]
assert sorted((S.degree(f,a),m) for f,m in factors)==sorted([(1,12),(1,5),(1,20),(1,2),(1,2),(1,1),(2,1),(25,1)])
Q=next(f for f,m in factors if S.degree(f,a)==25)
for f,m in factors:
    if f==Q:continue
    if S.degree(f,a)==1:
        aa=S.solve(f,a)[0]
        if aa>0:
            assert aa in (S.Rational(1,2),1)
            g=S.Poly(S.gcd(F.subs(a,aa),G.subs(a,aa)),p).monic()
            assert g.as_expr()==p-1 or S.expand(g.as_expr()-(p-1)**2)==0
    else: assert S.Poly(f,a).count_roots(0,S.oo)==0
lin=next(f for f in S.subresultants(F,G,p) if S.degree(f,p)==1)
L=S.rem(S.Poly(lin,p).coeff_monomial(p),Q,a)
C=S.rem(S.Poly(lin,p).coeff_monomial(1),Q,a)
assert S.gcd(L,Q)==1
def mul(A,B):
    P=[i*j for i in A for j in B];return (min(P),max(P))
def add(A,B):return (A[0]+B[0],A[1]+B[1])
def horner(f,I):
    A=(S.Integer(0),S.Integer(0))
    for coeff in S.Poly(f,a).all_coeffs():A=add(mul(A,I),(coeff,coeff))
    return A
def div(A,B):
    assert B[0]*B[1]>0
    return mul(A,(1/B[1],1/B[0]))
positive=[]
for I,m in S.Poly(Q,a).intervals(eps=S.Rational(1,10**40)):
    assert I[0]*I[1]>0
    if I[0]<0:continue
    pb=div(horner(-C,I),horner(L,I))
    assert pb[0]>min(1,I[1]),(I,pb)
    positive.append((I,pb))
assert len(positive)==3 and S.Poly(Q,a).count_roots(0,S.oo)==3
for I,pb in positive:print('a and forced p intervals:', tuple(float(x) for x in I), tuple(float(x) for x in pb))
print('PASS: no p!=0 with a>0, -1<p<min(1,a)')
