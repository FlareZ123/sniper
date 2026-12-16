"""Exact F17 scalar checks accompanying seventeen-weighted-boundary-agent56.md."""
from itertools import product
p=17
assert {a*pow(x,4,p)%p for a in (1,2,3,6) for x in range(1,p)} == set(range(1,p))
for a,b,c,d in product((1,2,3,6),range(p),range(p),range(p)):
    assert sum((a*x**4+b*x*x+c*x+d)%p for x in range(p))>34
for sgn in (1,-1):
    assert [(d,sum((d+sgn*9*pow(x,8,p))%p for x in range(p))) for d in range(p) if sum((d+sgn*9*pow(x,8,p))%p for x in range(p))<=34] == [(9,17),(10,34)]
sol=[]; count=0
def go(a,E,M):
    global count
    i=len(a)+1
    if i<9:
        c=i*(9-i)
        for b in range((126-E)//c+1):
            go(a+[b],E+c*b,M+i*b)
        return
    count+=1
    if M>350 or (350-M)%9 or (350+E)%17:return
    F=(350-M)//9; I=sum(a)
    if any(ai and (2*(10-i)%17)*(19-I)>F for i,ai in enumerate(a,1)):return
    for J in range(0,9,2):
        S=20+J-(350+E)//17
        if S>=0 and S%2==0:sol.append((a,F,E,J))
go([],0,0)
assert count==19919
assert sol==[([3,0,0,0,0,0,1,11],28,126,8),([12,0,0,0,0,0,1,2],35,126,8)]
assert 169+169*168//16==1943 and (17**4-1)//16==5220 and 170*169//2<5*(5220-1943)
print("F17 BOUNDARY SCALAR PASS: 19652 quartics, 19919 dual profiles (2 survivors, analytically excluded), projection budget")
