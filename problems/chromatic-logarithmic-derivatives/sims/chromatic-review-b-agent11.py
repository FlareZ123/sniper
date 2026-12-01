from fractions import Fraction as Q
from math import comb

# Independent closed form via deletion-contraction, as proved in review.
def theta(a,b,c):
    m=a+b+c
    H=[comb(m,i) for i in range(m+1)]
    for l in (a,b,c):
        for i in range(l+2): H[i]-=comb(l+1,i)
    H[0]+=2; H[1]+=3; H[2]+=1
    assert H[:2]==[0,0]
    return H[1:]

def diff(f):
    return [i*f[i] for i in range(1,len(f))]
def val(f,y):
    v=Q(0)
    for a in reversed(f): v=v*y+a
    return v
def jets(f,y):
    j=[]
    for i in range(4):
        j.append(val(f,y)); f=diff(f)
    return j
def logs(f,y):
    a,b,c,d=jets(f,y)
    assert a>0
    return c/a-(b/a)**2, d/a-3*b*c/a**2+2*(b/a)**3

f=theta(32,32,32)
v,_=logs(f,Q(1,11))
assert v>1
f=theta(20,20,20)
y=Q(1,500)
_,v=logs(f,y)
gap=-v+2/y**3+2*(len(f)-2)/(1+y)**3
assert gap<-1
for ls in [(29,32,33),(30,31,33),(30,32,32),(31,31,32)]:
    v,_=logs(theta(*ls),Q(23,260))
    assert v>0
print("PASS: original k=2, lower k=3 and four minimum-order theta witnesses")
