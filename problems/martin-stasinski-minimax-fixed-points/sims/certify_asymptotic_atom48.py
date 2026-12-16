from fractions import Fraction as Q
from math import gcd, lcm
from functools import reduce

c, d, e = Q(138,100), Q(-35,100), Q(-33,100)
D = [Q(1),2*c+4*d,c*c-2*d+4*e,2*c*d-4*e,d*d]
R0, R = Q(21,20), Q(26,25)
assert D == [Q(1),Q(34,25),Q(3211,2500),Q(177,500),Q(49,400)]
assert 1<R<R0<d/e and 1+c+3*d+2*e>0 and 1+c+d==Q(203,100)
q = list(reversed([D[k]*R0**k for k in range(5)]))
rows = []
while len(q)>1:
    a0, an = q[0], q[-1]
    assert abs(a0)<abs(an)
    den=lcm(*(x.denominator for x in q))
    ints=[int(x*den) for x in q]
    g=reduce(gcd,ints)
    rows.append([x//g for x in ints])
    q=[an*q[i]-a0*q[-i-1] for i in range(1,len(q))]
    den=lcm(*(x.denominator for x in q))
    q=[x*den for x in q]
    g=reduce(gcd,[int(x) for x in q])
    q=[x/g for x in q]
assert q[0] != 0
print("Schur rows",rows)
Alo=R*(abs(d)-abs(e)*R)
Ahi=R*(abs(d)+abs(e)*R)
Bhi=1+c*R+abs(d)*R**2
Dhi=Bhi**2+4*Ahi*(1+R)
assert Alo>0 and Dhi<25
Slo=(1-R/R0)**2
Wlo=2*Alo*(R-1)/(Bhi+5)
Dprimehi=sum(k*abs(D[k])*R**(k-1) for k in range(1,5))
Bprimehi=c+2*abs(d)*R
Wprimehi=(Bprimehi+Dprimehi/(2*Slo))/2
C=Wprimehi/Wlo
assert Slo>0 and Wlo>0 and C==Q(12055021813469,55250) and C<R**490
M,S,L=[1],[1],[0]
for n in range(1,491):
    m=-(100 if n==1 else 0)-138*M[n-1]+35*S[n-1]+(3500*M[n-2]+3300*S[n-2] if n>=2 else 0)
    M.append(m)
    S.append(sum(M[j]*M[n-j] for j in range(n+1)))
    L.append(-n*m-sum(L[k]*M[n-k] for k in range(1,n)))
    assert L[-1]>0,(n,L[-1])
assert min(Q(L[n],100**n) for n in range(1,491))==Q(1,10000)
print("C",C,"< R^490; exact positivity through 490; first F coefficients", [Q(L[n],100**n*n) for n in range(1,9)])
