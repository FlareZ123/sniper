from fractions import Fraction as Q
from math import factorial

def atan_sum(x, last):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(last+1))

# Machin identity pi/4=4 atan(1/5)-atan(1/239), odd/even alternating truncation.
pi4lo = 4*atan_sum(Q(1,5),11)-atan_sum(Q(1,239),12)
pi4hi = 4*atan_sum(Q(1,5),12)-atan_sum(Q(1,239),11)
assert Q(8862269,10000000)**2 < pi4lo < pi4hi < Q(8862270,10000000)**2

def moment_bounds(a):
    b = a/2
    x = b*b
    assert 0 <= x < 1
    p = sum(x**j/factorial(j) for j in range(9))
    eupper = p + x**9/(factorial(9)*(1-x/10))
    lo = sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(8))
    hi = sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(9))
    lower = [p*(Q(8862269,10000000)+lo)]
    upper = [eupper*(Q(8862270,10000000)+hi)]
    for arr in (lower,upper):
        arr.append((a*arr[0]+1)/2)
        for k in range(1,4):
            arr.append((a*arr[k]+k*arr[k-1])/2)
    return lower, upper

def box_bound(l,r):
    L,_ = moment_bounds(l)
    _,U = moment_bounds(r)
    w = min(r,Q(1))
    S = max(Q(0), U[0] - l*L[1])
    main = Q(1,2)+(r+2*w)*S/4
    err = w*max(Q(0), -L[0]+U[2]/2+Q(2,3)*U[4]+w*max(Q(0),(r+2*w)*U[2]/2-L[1]))
    return main + err/63 + Q(1,100000)

assert Q(3072,63**5)<Q(1,100000)
den=1000
n=37*den//25
assert Q(n,den)==Q(37,25)
bounds=[(box_bound(Q(j,den),Q(j+1,den)),j) for j in range(n)]
val,j=max(bounds)
assert len(bounds)==1480 and val < Q(22,25)
print("exact 1480-cell certificate PASS, max box", j, "upper approx", float(val))

a=Q(3,4)
L,_=moment_bounds(a)
F_lower=a*((1-a*a/2)*L[0]-a/2)
assert F_lower > Q(49,100)
assert Q(1,2)+Q(3,4)*Q(49,100)==Q(347,400)
assert Q(1,2)+Q(79,116)*Q(49,100)==Q(9671,11600)>Q(39,50)
print("exact lower asymptotic certificates PASS")
