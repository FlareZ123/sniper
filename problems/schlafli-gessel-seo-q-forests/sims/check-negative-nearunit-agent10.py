from fractions import Fraction as F

# Positive Taylor bounds. Tail ratio <= x/(n+2), valid for 0 <= x < n+2.
def exp_bounds(x,n=60):
    assert x>=0 and x<n+2
    term=F(1); total=term
    for k in range(1,n+1):
        term*=x/k; total+=term
    tail=term*x/(n+1)/(1-x/(n+2))
    return total,total+tail

def sin_cos_bounds(x,n=20):
    a=F(1); b=x; c=a; s=b
    for k in range(1,n+1):
        a*=-x*x/((2*k-1)*(2*k)); c+=a
        b*=-x*x/((2*k)*(2*k+1)); s+=b
    a1=a*(-x*x/((2*n+1)*(2*n+2)))
    b1=b*(-x*x/((2*n+2)*(2*n+3)))
    return min(s,s+b1),max(s,s+b1),min(c,c+a1),max(c,c+a1)

A=F(11,8); d=F(1,1000); W=F(159,200); Z=F(1,5); V=F(17,20); M=F(3,10); delta=F(4,25)
assert Z*exp_bounds(A+d)[1] < W < 1-Z
assert exp_bounds(F(3,5))[0]>1+W
assert exp_bounds(F(11,5))[0]>(1+W)/(1-W)
s0,s1,c0,c1=sin_cos_bounds(F(5,4)); assert c0>0 and s1/c0<F(31,10)
assert F(1,2)+A*F(31,10)/10 < F(99,100)
assert F(1,2)+A*F(11,5)/F(25,4)<F(99,100)
assert F(1,2)+A*F(11,5)/9<F(99,100)
assert M*M/(4*(1-V)) == F(3,20) < delta
assert A*V>1
cut=-2*A+F(3,5)+A*W/(1+W)-M
assert cut < -F(3,2) and exp_bounds(F(3,2))[0]>4
lowexp=2*A+M-A*W/(1+W)
assert exp_bounds(lowexp)[1]<F(25,2)
assert F(22,7)**2/12<F(824,1000)
margin=A*A/(1+W)+(F(2,25)-F(824,1000))/V-delta
assert margin>F(17,1000)
assert A-F(1,4)/V>1
assert exp_bounds(F(1))[1]<4
assert (F(1,2)-F(1,4))/V>0
print('all rational constants passed; cutoff margin >',float(margin))
