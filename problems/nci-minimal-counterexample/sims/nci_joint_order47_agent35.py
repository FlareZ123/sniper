from math import comb
from fractions import Fraction
from functools import lru_cache

q=47;k=r=48;v=b=2257;w=11;scale=4096;N=120;S={120,121,122}
D=comb(k,w);P=D**scale

def C(n,m):return comb(n,m) if 0<=m<=n else 0
@lru_cache(None)
def score(n):
    assert 0<n<=D
    return (P//n**scale).bit_length()-1
single=(-7042,7042,-1148,3)
joints=[(-168270,168270,168270,-76133,-76133,61524,66),(-18392,18392,18392,-3373,-3373,-4598,6),(-36430,36430,36430,-10119,-10119,4952,18)]
a=[C(k-j,w) for j in range(k+1)]
for j in range(k+1):
    A,B,E,d=single
    assert A+B*j+E*j*(j-1)<=d*(score(D-a[j]) if j>=2 else 0)
for x in range(k+1):
    for y in range(k+1-x):
        n=D
        if x>=2 and y>=2:n=D-a[x]-a[y]+a[x+y]
        elif x>=2:n=D-a[x]
        elif y>=2:n=D-a[y]
        elif x==y==1:n=D-a[2]
        z=score(n)
        for A,B,Cc,E,F,G,d in joints:
            assert A+B*x+Cc*y+E*x*(x-1)+F*y*(y-1)+G*x*y<=d*z,(x,y,z)

def powupper(z):
    m=z.numerator//z.denominator
    u=z-m
    return (1-u/2)*(Fraction(1,2**m) if m>=0 else Fraction(2**(-m)))
A,B,E,d=single
es=lambda t:Fraction(A*b+B*r*t+E*t*(t-1),d*scale)

def ej(s,t):
    return max(Fraction(A*b+B*r*s+Cc*r*t+E*s*(s-1)+F*t*(t-1)+G*s*t,d*scale) for A,B,Cc,E,F,G,d in joints)
sc=sum(comb(v,t)*powupper(es(t)) for t in S)
pairs=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s not in S and t not in S and s+t not in S]
jc=sum(comb(v,s+t)*comb(s+t,s)*powupper(ej(s,t)) for s,t in pairs)
print('local inequalities',k+1,3*(k+1)*(k+2)//2)
print('single cost',float(sc),'joint cost',float(jc),'sum',float(sc+jc),'residual splits',len(pairs))
assert sc+jc<Fraction(3,4)
# 8 disjoint triangles in AG(2,3) on the first 9 of 11 marks.
triangles=[tuple(sorted(3*x+(a*x+b)%3 for x in range(3))) for a in range(3) for b in range(3)][:8]
from itertools import combinations
removed=[e for tr in triangles for e in combinations(tr,2)]
assert len(set(removed))==24
h=comb(w,2)-3*len(triangles)+len(triangles)
assert h+len(triangles)==k-1
assert v+b*(h+1)+2==92539
print('PASS: exact expectation < 3/4; order',v+b*(h+1)+2)
