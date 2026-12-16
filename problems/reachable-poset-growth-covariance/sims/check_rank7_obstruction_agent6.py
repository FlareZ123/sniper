"""Exact rank-seven nonextension of the fixed rank-four witness.
Python 3 + SymPy; no floating optimizer or algebraic-field elimination.
"""
import sympy as S
from collections import defaultdict, Counter
from itertools import combinations
import check_rank6_witness_agent6 as V
R=V.R; F,q,qS,P,lo,hi,x,z,u,v,w,k,s=V.F,V.q,V.qS,V.P,V.lo,V.hi,V.x,V.z,V.u,V.v,V.w,V.k,V.s
# Check the sparse row combinations establishing uniqueness of normalized rank-five M=3 ratios.
W5={h:{i:F(S.cancel(e.subs(V.sub))) for i,e in row.items()} for h,row in R.W.items() if h[-1]=='3'}
def check(combo,target):
    for i in x:
        assert sum((F(r)*W5[h].get(i,F.zero) for h,r in combo.items()),F.zero)==F(target.get(i,0))
Q=S.Rational
check({'12343':Q(1,30)},{132:1})
check({'11233':Q(1,18),'12233':-Q(1,18),'12333':Q(1,54)},{158:1})
check({'12323':Q(1,15)},{132:1,140:2,396:5})
check({'11223':Q(1,12),'12223':-Q(1,24)},{142:1,158:1,414:6})
check({'12333':Q(1,3)},{134:6,136:2,140:10})
check({'12233':Q(1,2),'12333':-Q(1,3)},{142:12,152:1,156:5})
check({'11123':Q(1,6)},{134:u,142:V.p+2,158:1,398:6*(u+k),414:6*(1+k),926:36*k})
check({'12223':Q(1,2)},{134:6*u,136:w,140:5*v,142:6*u,152:2*w,156:5*v,398:36*u,404:5*(w+v),412:25*v})
check({'12123':Q(1,5)},{132:1,140:2*(v+1),156:2*v,396:5*(s+1),404:2*v,412:10*(s+v),924:25*s})
for i,j in [(140,396),(142,414),(134,136),(152,156),(398,926),(404,412)]:
    J=V.bound(F(V.d[i]-V.d[j]).as_expr());assert J[0]*J[1]>0
print('PASS: forced rank-five M=3 ratios')
# All rank-six M=4 histories, pruning only irreversible deficit >2.
code,maxima,restrict,ideals=R.code,R.maxima,R.restrict,R.ideals
r4={70:u,76:v,72:w,206:k,204:s}
H={():('',1)}
for n in range(1,7):
    N={}
    for C,(h,wt) in H.items():
        for I in ideals(C):
            D=C+(I,);m=maxima(D).bit_count()
            if n-m>2:continue
            j=I.bit_count();assert j<=2
            factor=1 if j<=1 else 5 if restrict(C,I)==(0,0) else 6
            N[D]=(h+str(m),wt*factor)
    H=N
rows=defaultdict(Counter);reps={}
for C,(h,wt) in H.items():
    if h[-1]!='4':continue
    i=code(C);reps[i]=C
    rows[h][i]+=F(wt)*r4.get(code(C[:4]),F.one)*(x[code(C[:5])] if h[-2]=='3' else F.one)
cs=sorted(reps);hs=sorted(rows)
assert len(cs)==27 and len(hs)==14
D={}
for i,C in reps.items():
    M=[j for j in range(6) if maxima(C)>>j&1]
    D[i]=sum((z.get(code(restrict(C,63^(1<<j)^(1<<l))),F.zero) for j,l in combinations(M,2)),F.zero)
assert list(rows['123454'])==[260] and D[260]==F.zero
A=[]
for h in hs:
    if h=='123454':continue
    row=[rows[h].get(i,F.zero) for i in cs];ss=sum(row,F.zero);row=[e/ss for e in row]
    A.append([D[i]*e for i,e in zip(cs,row)])
    B=row[:];B[cs.index(260)]-=F.one;A.append(B)
assert len(A)==26 and hs[:-1]==['111234','112234','112334','112344','121234','122234','122334','122344','123234','123334','123344','123434','123444']
supp=[cs.index(i) for i in [262,270,286,798,1822]];comp=[i for i in range(len(cs)) if i not in supp]
piv=[25,1,23,19,9,17,3,7,5,11,21,8,13,18,24,14,15,10,16,20,0,12]
assert len(set(piv))==len(comp)==22
y0=[Q(n,10**12) for n in [5501249456886,541106503956,0,-197396057074,0,19638885803,0,-273138210,0,0,0,92665078156,0,-19638885803,0,409707316,1226206466324,-276035311740,-1339772138557,149552009098,732971811890,117931004515,257517780229141,-19279153761288,-44282580621354,16436986693366]]
# Refine the isolated real algebraic root, then bound all rational functions exactly.
for _ in range(100):
    mid=(lo+hi)/2
    if P.eval(lo)*P.eval(mid)<0:hi=mid
    else:lo=mid
assert P.eval(lo)*P.eval(hi)<0
def mul(A,B):
    out=[a*b for a in A for b in B];return min(out),max(out)
def add(A,B):return A[0]+B[0],A[1]+B[1]
def scale(A,b):return mul(A,(b,b))
def maxabs(A):return max(abs(A[0]),abs(A[1]))
def horner(P,I):
    out=(S.Integer(0),S.Integer(0))
    for c in S.Poly(P,qS).all_coeffs():out=add(mul(out,I),(c,c))
    return out
def bound(f):
    num,den=S.fraction(S.cancel(f));A=horner(num,(lo,hi));B=horner(den,(lo,hi))
    assert B[0]*B[1]>0
    return mul(A,(1/B[1],1/B[0]))
AI=[[bound(e.as_expr()) for e in row] for row in A]
BI=[[AI[i][j] for i in piv] for j in comp]
B0=S.Matrix([[Q(round((J[0]+J[1])/2*10**12),10**12) for J in row] for row in BI])
M=B0.inv();rr=len(comp)
errB=max(sum(maxabs(add(BI[i][j],(-B0[i,j],-B0[i,j]))) for j in range(rr)) for i in range(rr))
normM=max(sum(abs(M[i,j]) for j in range(rr)) for i in range(rr))
rho=errB*normM
assert rho<Q(1,2)
def combination(j):
    f=(S.Integer(0),S.Integer(0))
    for i in range(len(A)):f=add(f,scale(AI[i][j],y0[i]))
    return f
E=normM*max(maxabs(combination(j)) for j in comp)/(1-rho)
for j in supp:
    lower=combination(j)[0]-E*sum(maxabs(AI[i][j]) for i in piv)
    assert lower>0,(cs[j],lower)
    print('strict certified lower bound',cs[j],float(lower))
print('PASS: nonnegative rowspace vector, zero on complement by exact invertible-system correction')
