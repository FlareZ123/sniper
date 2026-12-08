"""Exhaustive exact rank-four/rank-five row certificates, Agent 6.
Run with Python 3 and SymPy. No numerical optimization."""
from itertools import permutations
from functools import lru_cache
from collections import defaultdict, Counter
from sympy import symbols, binomial, expand, factor, cancel, Integer, Rational as Q
a,b,t,p,q=symbols('a b t p q')
c=a+b; j=b+t; l=c+j
T=(Integer(1),a,b,t,symbols('t4'),symbols('t5'))
@lru_cache(None)
def code(P):
    n=len(P)
    return min(sum(1<<(n*r[i]+r[k]) for k in range(n) for i in range(k) if P[k]>>i&1) for r in permutations(range(n)))
def maxima(P):
    return ((1<<len(P))-1)^sum(1<<i for i in range(len(P)) if any(x>>i&1 for x in P))
def restrict(P,S):
    ii=[i for i in range(len(P)) if S>>i&1]
    return tuple(sum((P[k]>>i&1)<<v for v,i in enumerate(ii)) for k in ii)
def ideals(P):
    for I in range(1<<len(P)):
        if all(not(I>>i&1) or P[i]&I==P[i] for i in range(len(P))): yield I
def weight(P):
    n=len(P);m=maxima(P).bit_count()
    return sum(binomial(n-m,k)*T[m+k] for k in range(n-m+1))
def histories(n):
    H={():('',Integer(1))}
    for _ in range(n):
        H={P+(I,):(h+str(maxima(P+(I,)).bit_count()),expand(v*weight(restrict(P,I)))) for P,(h,v) in H.items() for I in ideals(P)}
    return H
H4=histories(4); H5=histories(5)
assert [len(histories(n)) for n in range(6)]==[1,1,2,7,40,357]
columns=[68,70,72,76,78,204,206]
R4=defaultdict(Counter)
for P,(h,v) in H4.items():R4[h][code(P)]+=v
expected={
'1112':[0,a*c,0,0,a*a*c,0,a*c*c],
'1122':[0,a*c,a*a,a*b,2*a*a*c,0,0],
'1212':[b,0,0,2*a*b,0,b*b,0],
'1222':[0,2*a*c,2*a*a,2*a*b,0,0,0],
'1232':[3*b,0,0,0,0,0,0]}
one={ '1111':[0,0,0,0,a*c*l], '1121':[0,a*j,a*a*j,0,0],
'1211':[0,0,0,b*l,0], '1221':[0,2*a*j,0,0,0], '1231':[t,0,0,0,0]}
for tab,cols in [(expected,columns),(one,[2184,2186,2190,2252,2254])]:
    for h,row in tab.items():
        assert all(expand(R4[h][k]-v)==0 for k,v in zip(cols,row))
        assert set(R4[h])<=set(cols)
y=dict(zip(columns,[0,p,-(c*p+b*q)/a,q,0,-2*a*q/b,-p/c]))
for h in expected: assert cancel(sum(v*y[k] for k,v in R4[h].items()))==0
W=defaultdict(Counter); reps={};m4={code(P):maxima(P).bit_count() for P in H4}
for P,(h,v) in H5.items():
    if int(h[-1])<2:continue
    k=code(P);reps[k]=P
    W[h][k]+=v*(1+y.get(code(P[:-1]),0))
for h in W: W[h]={k:factor(v) for k,v in W[h].items()}
def check(rows,target,sub={}):
    for k in reps:
        v=sum(r*W[h].get(k,0) for h,r in rows.items())-target.get(k,0)
        assert cancel(v.subs(sub) if hasattr(v,'subs') else v)==0,(rows,k,factor(v))
check({'11232':1,'12232':-1,'12332':Q(1,3)},{8478:3*a*a*a*j})
check({'11212':1,'12212':-Q(1,2),'11232':-Q(1,3),'12232':Q(1,3),'12332':-Q(1,9)}, {8462:a*a*j,8990:2*a*a*j*c,25374:a*a*j*j})
check({'11222':1,'12222':-Q(1,2)},{8606:2*a*a*c*l,8734:2*a*a*c*c,8990:2*a*a*c*j})
check({'11233':1,'12233':-1,'12333':Q(1,3)},{158:3*a*a*a*c})
def deletions(k):
    P=reps[k];S=(1<<len(P))-1;M=maxima(P)
    return Counter(code(restrict(P,S^(1<<i))) for i in range(len(P)) if M>>i&1)
for k,vs in {8478:[14,2190],8462:[6,2190],8990:[2190,78],
25374:[2190,2190],8606:[78,2254],8734:[78,78],158:[14,78,78]}.items():
    assert deletions(k)==Counter(vs)
def support(h,active,sub):
    return {k:factor(v.subs(sub)) for k,v in W[h].items() if cancel(v.subs(sub))!=0 and set(deletions(k))&set(active)}
assert set(support('12123',[70,72,206],{q:0}))=={404}
assert deletions(404)=={72:1,76:2}
assert factor(W['12123'][404].subs(q,0))==2*a*a*b
assert set(support('12343',[70,72,206],{q:0}))==set()
assert cancel(sum(W['12343'].values())-6*b)==0
active=[72,76,204];cs=[8592,8600,8604,8730,8988,9116]
for h in W:
    if h[-1]=='2':assert set(support(h,active,{p:0}))<=set(cs)
v=1+q; w=1-b*q/a; s=1-2*a*q/b
rows={
'11122':[a*a*c,0,0,a*b*c,0,0],
'11212':[0,a*a*j,0,0,a*b*j,0],
'12112':[0,0,2*a*b*l,0,0,b*b*l],
'12122':[0,0,2*a*b*v*l,2*a*b*c*v,2*a*b*j*v,2*b*b*s*l],
'11222':[a*(3*a-2*b*q)*c,2*a*(a-b*q)*j,a*b*v*l,a*b*c*(q+2),a*b*j*v,0]}
for h,row in rows.items():
    assert all(cancel(W[h].get(k,Integer(0)).subs(p,0)-z)==0 for k,z in zip(cs,row))
assert deletions(8604)[76]==1 and not ({72,204}&set(deletions(8604)))
assert expand(a*v*v-(-a+(a+2*b)*q)*(v-2*s)-2*q/b*((2*a*a+2*a*b+b*b)-(2*a*a+4*a*b+b*b)*q))==0
print('PASS: exhaustive counts, rank-four rows, signed rank-five isolations, deletion codes and both axis exclusions')
