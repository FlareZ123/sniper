#!/usr/bin/env python3
"""Exact rational constants, residual selection, and complete small-core replay."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import subprocess
import tempfile

P = F(632121, 10**6)
assert sum(F(1, factorial(j)) for j in range(11)) + F(12, 11*factorial(11)) < 1/(1-P)
assert F(5,12)>P**2 and F(1,3)>P**3 and F(2,3)>P
b=F(7409,10000); K=F(2,3)/b; g=F(19,18)
q1=F(5,9); q2=F(8,15); x=F(1,3)
A=x+(1-x)*q1*q1+x*F(16,81)
B=x+(1-x)*q1*q2+x*F(16,135)
C=x+(1-x)*q2*q2
assert (A,B,C)==(F(49,81),F(77,135),F(353,675))
assert B>=b*b and C>=b*b*K and A*C>=b**4 and F(7,9)*C>=b**3
assert A>=g*B and B>=g*C and F(19,27)>=g*F(2,3) and F(7,9)>=g*g*F(2,3)
assert K<1 and K*K>b and K*g<1 and K*g**4>=1
assert b**4*K>P**3 and (b**4*K)**21>P**60
assert F(13,27)>P**2
for a,c,loss in [(F(1),F(1,8),F(8,27)),(F(2,3),F(3,7),F(7,15))]:
    d=F(1,3)-F(2,3)*c
    assert 0<=c<=F(1,2) and d>=0
    assert 1-a<=loss
    assert (1-a+F(1,3))<=loss*(1+c)
    assert (1-a+F(2,3))<=loss*min(F(9,4),1+2*c+6*d)
res=[]
for n in range(3,21,2):
    for D in range(1,n+1,2):
        avg=b**(4*n)*K**n*(K*g**4)**D>=P**(3*(n-1))
        a=(n+2)//3
        di=max(0,a-(n-D))
        t=2*a-F(n,2)+F(D,2)-di
        assert t.denominator==1
        cardinal=b**(n-a)*K**int(t)*g**(D-di)>=P**((n-1)//2)
        if not (avg or cardinal):res.append((n,D))
expected = {
 (3,1):(0,0), (3,3):(1,19), (5,1):(1,123), (5,3):(5,117), (5,5):(1,121),
 (7,1):(6,765), (7,3):(50,759), (7,5):(36,795),
 (9,1):(57,4959), (9,3):(652,4905), (9,5):(748,5007),
 (11,1):(702,31131), (11,3):(9925,31779), (11,5):(15704,32373),
 (13,1):(10368,202419), (13,3):(174250,203715), (15,1):(178304,1348083)
}
assert res==list(expected)
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/"ternary_core"
    subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra",str(Path(__file__).with_suffix(".cpp")),"-o",str(exe)],check=True)
    lines=subprocess.check_output([str(exe)],text=True).splitlines()
seen={}
for line in lines:
    n,D,count,minimum,*witness=map(int,line.split())
    assert (n,D) not in seen
    seen[n,D]=count,minimum
    if count:
        assert F(minimum,3**n)>P**((n-1)//2)
        assert len(witness)==n
    print(n,D,count,minimum)
assert seen==expected and sum(c for c,m in seen.values())==390810
print("PASS: exact constants, all residual cases and 390810 BFS labelings.")
