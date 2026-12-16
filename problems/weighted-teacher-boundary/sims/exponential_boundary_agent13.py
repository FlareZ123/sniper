"""Exact rational and integer certificates for the ordinary exponential q=4 theorem."""
from fractions import Fraction as F
from collections import defaultdict

lo, hi = F(75269,10000), F(75270,10000)
def poly(l): return l**4-16*l*l-272*l-256
assert poly(lo)<0<poly(hi)
u0,u1=16/hi,16/lo
v0,v1=1/hi,1/lo
A0,A1=u0*(1+u0),u1*(1+u1)
p=[A0/(1+A0), F(0), 1/(1+A1), F(0)]
M=[[F(0),u0/(1+u0),1/(1+u1),F(0)],
   [F(0),F(0),F(1),F(0)],
   [1/(1+v1),F(0),F(0),v0/(1+v0)],
   [F(1),F(0),F(0),F(0)]]
for _ in range(5):
    p=[sum(p[i]*M[i][j] for i in range(4)) for j in range(4)]
assert p[2]+p[3] > F(511,1000)
P=[[F(int(i==j)) for j in range(4)] for i in range(4)]
for _ in range(6):
    P=[[sum(P[i][t]*M[t][j] for t in range(4)) for j in range(4)] for i in range(4)]
assert sum(min(P[i][j] for i in range(4)) for j in range(4))>F(1,2)
rTlo,rThi=(lo+16)/hi**2,(hi+16)/lo**2
rlo=[rTlo,1/hi,F(1),16*rTlo/hi]
rhi=[rThi,1/lo,F(1),16*rThi/lo]
assert min(rlo)>F(1,8) and max(rhi)<=1
assert 4*rTlo+F(1,4)>1 and lo/4>F(15,8)
assert F(511,1000)-F(7,1024)-F(15,4)*F(8,9)**66>F(1,2)

D={(0,0,0,False):1}
neg=[]
for n in range(1,66):
    E=defaultdict(int)
    for (s,r,k,f),weight in D.items():
        for x in (1,-1):
            if x==s and r==2: continue
            E[x,r+1 if x==s else 1,k+(x==1),f or (n==6 and x==-1)] += weight*(16 if x==1 else 1)
    D=E
    if n>=7:
        a=sum(w for (s,r,k,f),w in D.items() if 2*k>n and f)
        b=sum(w for (s,r,k,f),w in D.items() if 2*k>n and not f)
        assert a+b>0 and a!=b
        if a>b: neg.append(n)
assert neg==[8,11,13,14,16,17]+list(range(19,66))
print("PASS: exact q=4 rational PF bound, terminal contraction, n>=66 tail, all 59 finite lengths 7..65")
