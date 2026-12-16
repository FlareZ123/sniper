from fractions import Fraction as F
from math import comb

def loglb(x):
    z=(x-1)/(x+1)
    return 2*(z+z**3/3+z**5/5)

rows=[(F(11,60),F(27,50),F(8,5),[12599,13733,14353,14738,14996,15179,15314,15416],F(4),5), (F(1,6),F(3,8),F(7,5),[12269,13062,13383],F(7,2),4),(F(1,8),F(1,5),F(6,5),[11554,11871],F(3),2),(F(1,10),F(7,50),F(8,7),[11184,11354],F(11,4),2),(F(1,12),F(109,1000),F(9,8),[10956,11063],F(5,2),3)]
for a,R,Z,nums,c,J in rows:
    C=1/(1-a*R); D=3*C/2+C*C; K=(R-C*a-D*a*a)/a**3
    assert K>=0 and a*R<1 and C*(Z-1)<1 and loglb(Z)>a*Z*Z
    zs=[F(i,10000) for i in nums]; prev=F(1)
    for z in zs:
        assert 1<z<=Z and loglb(z)>a*prev*z
        prev=z
    v=1/(1-C*(Z-1))
    for z in reversed(zs): v=1+C*(z-1)*v
    assert v-1<R
    # Q/alpha, h=J+2; independently expand using binomial
    P=[F(0)]*(J+3)
    for k in range(1,J+1):
        for i in range(J-k+1): P[k-1+i]+= c**k*comb(J-k,i)/(k+1)
    for k,b in enumerate([C,D,K]):
        for i in range(J+1): P[k+i]-=b*comb(J,i)
    h=len(P)-1
    coeff=[sum(P[k]*a**k*comb(h-k,i-k) for k in range(i+1)) for i in range(h+1)]
    assert min(coeff)>0
    print('moment/block',a,'upper',float(v-1),'certificate min',float(min(coeff)))
A,R,_,_,_,_=rows[0]; a,Rt,_,_,_,_=rows[3]; Ct=1/(1-a*Rt); Dt=3*Ct/2+Ct*Ct; Kt=(Rt-Ct*a-Dt*a*a)/a**3
Cs=1/(1-A*R); gamma=F(13,24)*Cs*Cs*(1+R)
assert 1-gamma*A>(1+A)*(Ct/2+Dt*A/4+Kt*A*A/8)
assert F(3,4)*Ct*Ct*(1+Rt)<F(9,10)
# new theorem inequalities
assert F(500,493)*F(7,5)*F(11,10)<F(8,5)
assert F(1)+F(8,5)*F(1,10)==F(29,25)
assert F(29,25)+F(7,50)+F(7,5)==F(27,10)
assert F(8,5)+F(27,10)+3==F(73,10)
assert F(500,493)*(F(117,10)+F(1,6)+F(7,5))<14
b=F(3,10)
assert 5*F(29,25)+10*((3-b)/(1-b)**2-3-5*b)<16
assert F(500,493)*8+F(700,493)*F(3,2)*F(1,10)<9
assert F(3,2)*(2*F(29,25)+2+F(7,50))<7
print('PASS: doubling, dilute, new constants')
# Original geometric interval certificate, independently rebuilt.
from math import factorial
f=[F(1)]
u=[F(0)]+[F((l+1)**(l-1),factorial(l)) for l in range(1,7)]
for l in range(1,6):
    f.append(2*u[l]+sum(u[i]*f[l-i] for i in range(1,l)))
assert [f[l]*factorial(l) for l in range(1,6)]==[2,10,80,878,12232]
assert all(f[l]<=F(5,6)*3**l for l in range(1,6))
assert 2*u[6]/3**6+F(5,6)*F(9,10)<F(5,6)
for a,Y in [(F(1,3),F(19,10)),(F(1,6),F(221,180))]:
    w=(Y-1)/(Y+1)
    assert 2*(w+w**3/3)>a*Y

def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return r
N=mul([1,-3],[0,5,11]); D=mul([1,-3,-3],[5,-15,-15,-33])
for c,d,J in [(5,6,6),(4,8,3),(3,13,3)]:
    L=[F(0)]*(J+1)
    for k in range(1,J+1):
        for i in range(J-k+1): L[k+i]+=F(c**k,k+1)*comb(J-k,i)
    Q=mul(D,L); rhs=mul(N,[comb(J,i) for i in range(J+1)])
    for i,v in enumerate(rhs): Q[i]-=v
    assert Q[0]==0
    P=Q[1:]; h=len(P)-1
    coeff=[sum(P[k]*d**(h-k)*comb(h-k,i-k) for k in range(i+1)) for i in range(h+1)]
    assert min(coeff)>0
    print('geometric block',c,d,'min',float(min(coeff)))
print('PASS: original geometric recursion/log/block')
