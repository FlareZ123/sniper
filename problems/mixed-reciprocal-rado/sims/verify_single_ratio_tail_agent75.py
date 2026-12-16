#!/usr/bin/env python3
"""Exact arithmetic checks for the single-ratio criterion and cap-213 tail."""
from fractions import Fraction as F
from math import gcd, isqrt

C4 = 2601116902725336483092863879030757424000
C5 = 21269332913585076422250347938834503456048000
L = 1749342047920660916901891145781670987072592322134428432000
w = {47:2,54:1,59:1,73:1,75:1,82:1,83:4,86:1,88:1,94:1,
     97:27,99:1,104:1,105:2,109:5,112:1,116:1,121:3,123:1,125:1,
     127:26,128:1,131:5,134:1,138:1,141:1,148:1,159:2,170:1,171:1,
     172:1,183:1,184:1,185:1,187:1,196:1,203:2,205:2,207:1,209:1,212:1,213:2}
assert sum(w.values()) == 112 and max(w) == 213
assert C5 == 8177*C4
assert 1-sum(F(m,x) for x,m in w.items()) == F(1,C5)
assert F(C5,426) > F(C4,213) > F(C4,268)
assert -(-213*L//(134*C4)) == 1069029448771119176

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

def ratio_check(q,p,u,v,t):
    D=v-u;d=gcd(v,p);k=v//d;g=gcd(u,p);h=u//g
    assert gcd(D,q)==1 and d >= (h*q-1)*D
    a=d*t*pow(D,-1,h*q)%(h*q);m=k*a
    if a==0:
        assert t%q==0
        return
    assert 0<m<t
    X=F(p//d*(d*t-a*D),q)
    Y=F((p//g)*k*(d*t-a*D),h*q)
    assert X.denominator==Y.denominator==1
    assert X>=F((t-1)*p,q) and Y>X
    assert F(t-m,X)+F(m,Y)==F(q,p)

pairs=[]
for q in range(3,31):
    # Find one explicit small example of the analytic family for each q.
    s=q+1
    while True:
        if prime(s):
            rs=[r for r in range(((2*s-1)//q+1)*q+1,
                                2*s+s//(q-1)+1,q)
                if r>2*s and prime(r)]
            if rs:
                r=rs[0];break
        s+=q
    assert s%q==r%q==1 and 2*s<r and (q-1)*(r-2*s)<=s
    for t in range(2*q+1,4*q+1):
        ratio_check(q,s*r,2*s,r,t)
    pairs.append((q,s,r))
print("PASS: cap213 residual, tail inequalities, all residues for q=3..30",pairs)
