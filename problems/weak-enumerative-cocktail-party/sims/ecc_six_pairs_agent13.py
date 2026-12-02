from fractions import Fraction as F
from math import comb, perm, factorial, ceil

def P(m,k):
    return sum(comb(m,j)*perm(k,m+j) for j in range(min(m,k-m)+1)) if k>=m else 0

def phi(a,t):
    j=t.numerator//t.denominator
    return a**j*(1+(t-j)*(a-1))

def bounds(m,k,c,x):
    r=m-1; d=k-c; N=k*k-c; R=F(P(r,k-1),P(r,k-2)); a=F(k,k-2)
    mono=c*R*phi(F(k,k-1),F(x,c)) if c else F(0)
    allsplit=N*phi(a,F(2*r*k*d+(k-2)*x,2*N))
    Y=max(0,2*r*d-x)
    strat=F(0)
    if c>1: strat+=c*(c-1)*phi(a,F(x,c))
    if c*d: strat+=2*c*d*phi(a,F(2*d*x+c*Y,4*c*d))
    if d: strat+=d*d*phi(a,F(Y,2*d))
    return mono+max(allsplit,strat), k*R+k*(k-1)

small=0
for m in range(2,7):
    for k in range(m+1,2*m+1):
        for c in range(k+1):
            if (m,k)==(6,7) and c<=2: continue # disjoint trimming
            for x in range(2*c,2*(m-1)*c+1):
                b,t=bounds(m,k,c,x); assert b>=t,(m,k,c,x,b,t)
                small+=1

r=6
D=ceil(min(F(r**(2*r)*factorial(2*r+h),(2*r+h)**(2*r+h)) *
           (F(h**h,factorial(h))*F(r,r-1)**h if h else 1)
           for h in range(2*r*r-2*r+1)))
assert D==49184 and D>P(6,7)==35280

ratios=0; exc=[]
for m in range(7,14):
    for k in range(2*m-5,2*m+1):
        r=m-1; R=F(P(r,k-1),P(r,k-2))
        if R>1+F(2*r*k,k-2): exc.append((m,k))
        ratios+=1
assert exc==[(7,9),(8,11)]
exceptional=0
for m,k in exc:
    for c in range(k+1):
        for x in range(2*(m-1)*c+1):
            if (m,k)==(7,9) and c in (7,8) and x==0: continue # common core
            b,t=bounds(m,k,c,x); assert b>=t,(m,k,c,x,b,t)
            exceptional+=1
print(f'PASS: {small} small-range exact rational checks, {ratios} ratio checks, {exceptional} exceptional checks; D6={D}; P6(7)={P(6,7)}')
