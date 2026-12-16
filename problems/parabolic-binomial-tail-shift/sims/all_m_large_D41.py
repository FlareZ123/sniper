from fractions import Fraction as Q
from math import factorial
from functools import lru_cache

def atan_sum(x, last):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(last+1))
pi4lo = 4*atan_sum(Q(1,5),11)-atan_sum(Q(1,239),12)
pi4hi = 4*atan_sum(Q(1,5),12)-atan_sum(Q(1,239),11)
assert Q(8862269,10000000)**2 < pi4lo < pi4hi < Q(8862270,10000000)**2

@lru_cache(None)
def moments(a):
    b=a/2; x=b*b
    assert 0<=x<1
    p=sum(x**j/factorial(j) for j in range(9))
    eupper=p+x**9/(factorial(9)*(1-x/10))
    lo=sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(8))
    hi=sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(9))
    L=[p*(Q(8862269,10000000)+lo)]
    U=[eupper*(Q(8862270,10000000)+hi)]
    for arr in (L,U):
        arr.append((a*arr[0]+1)/2)
        for k in range(1,4):
            arr.append((a*arr[k]+k*arr[k-1])/2)
    return L,U

assert Q(120*8**5,20**9)<Q(1,100000)
assert Q(2,20)+Q(9,20)+Q(18,10*20**2)<1
vals=[]
for i in range(600):
    l,r=Q(i,1000),Q(i+1,1000)
    L,_=moments(l); _,U=moments(r)
    main=Q(1,2)+Q(3,4)*r*max(0,U[0]-l*L[1])
    err=max(0,-L[0]+U[2]/2+Q(2,3)*U[4]+r*max(0,3*r*U[2]/2-L[1]))/20
    vals.append((main+err+Q(1,100000),i))
v,i=max(vals)
assert v<Q(347,400)
print('PASS: all large D, worst cell',i,'upper approx',float(v))
