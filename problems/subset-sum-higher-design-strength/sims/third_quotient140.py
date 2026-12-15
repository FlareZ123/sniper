"""Exact arithmetic support: third coefficient, four rational elimination certificates."""
from fractions import Fraction as R
from math import gcd,lcm

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,c): return [x*c for x in a]
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    r=[R(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): r[i+j]+=x*y
    return r
def prim(a):
    while a and not a[-1]: a.pop()
    d=lcm(*(R(x).denominator for x in a))
    z=[int(x*d) for x in a]
    g=gcd(*z)
    z=[x//g for x in z]
    return z if z[-1]>0 else [-x for x in z]
def P(j): return 28*j**3-240*j*j+738*j-929
def G(j): return 1344*j*j-10464*j+41256
B5=[R(0),R(1,2),-R(1,2),R(3,2),-R(23,4),R(99,4)]
f=add(add([0,-1,R(1,2)],mul([2,-4],B5)),scale(mul(B5,B5),10))
assert f==[0]*6+[R(457,2),-420,R(8585,8),-R(11385,4),R(49005,8)]
assert sum(abs(c)*R(1,50)**i for i,c in enumerate(f[6:]))<250
assert R(23,6)**2-R(99,6)==-R(65,36)
for j in range(1,101):
    for e in (1,3,7):
        s=e*j; C=4*e-2*s; L=2*s-e; T=R(8*L-C,s)
        hJ=-R(455*C,108*s*s)+R(17*L,18*s*s)-R(14,s)
        hK=-R(65,108*s*s)*T-R(23*L,18*s**3)+R(2,s*s)
        hU=3*hJ; hV=s*hK
        assert hU==-R(199*s+961*e,18*s*s)
        assert hV==R(-205*s+153*e,18*s*s)
        A=82-37*j-2*j*j; B=-6*j*j+17*j+2
        assert (19*j-45)*A-(25*j+13)*B==4*P(j)
        assert (19*j-45)*hU-(25*j+13)*hV==R(G(j),18*e*j*j)
assert 10464**2-4*672*41256==-1400832
assert R(5625,10)*R(5,4)/R(99,100)**5<750
assert R(99,2)*4*R(17,10)/R(99,100)**4/100**2<1
assert R(23,6)*200+R(99,6)*7+R(800,3)<1500
assert R(4500+386,1)/R(99,100)<5000
assert R(25000)/R(99,100)<26000
assert R(5500+463)/R(99,100)<7000
assert R(28000)/R(99,100)<30000
assert 26*15000+38*7000<700000
assert 26*78000+38*30000<3300000
assert R(700000,8)<87501
assert R(3300000*18,672)<90000
assert R(232,10**6)+R(167,10**12)<R(1,2)
assert 1000**14>88**3*(2*10**6)**5
assert 1000**5>352*10**12
assert 10**81>(88*2*10**6)**2*(2*10**20)
assert 10**45>352*10**40
expected=[
[5698176258068143276032,6893994306973616259072,1526798588702958014464,-418837204724637570560,-147693865591187094368,-19684281098876636,2763138917735763400,182503323464752471],
[-188424886607888,20683682073696,311206594088,-71597990160,10749355,62935530],
[-11668100926199797867988377840572,4890100024590156904971457668420,56232948335826121247529200664,-15551678504792968342818087000,-310120805550178366449792125,11908388830372694926758125,403422700774825905603125,3164869852326486146875],
[-100180002724321110212108373466003200,216745216956581883333951750285714432,-3595960363288571338805622306327584,-318851745150632385106708670371904,113046878723801375745741952057,153347550237397469273946438436,2125309535282188451876415541,8683184704978242650889022]]
bounds=[37776,2993937,3686755372,24961488709]
for j in range(1,5):
    c=4-2*j; l=2*j-1; A=82-37*j-2*j*j
    y=R(-72*j*j*P(j),G(j)); u=R(25*j+13,3*j); v=R(19*j-45,3*j)
    h=-R(199*j+961,18*j*j)
    u0=u*y; v0=v*y; yc=-y*(A+h*y)/u
    n1=R(c,j)*y; n0=R(c,j)*yc+2*c*l*y+R(l,j*j)*y*y
    d=(103,17,305,871)[j-1]
    assert 0<y<4 and d%u0.denominator==0
    assert d*d%n1.denominator==0 and d*d%n0.denominator==0
    J=[u0/3,R(7*c,3)]; K=[v0/j,R(6*j-4,j)]
    N=[n0,n1]; RR=[(j*l)**2-49*j**3,2*j*l,1]
    Ln=add(mul(RR,J),mul([2*j*j-8*j,8],N)); Ld=scale(N,7*j)
    Rn=add(mul(add(Ln,scale(Ld,2*j)),N),mul(add(mul(K,Ld),scale(Ln,8*c)),RR))
    Rd=scale(mul(Ld,N),8); L2=scale(mul(N,Ln),8)
    left=sub(add(sub(mul(Rn,Rn),scale(mul(Rn,Rd),j)),scale(mul(L2,Rd),j)),mul([0,1],mul(Rd,Rd)))
    right=mul(mul(L2,sub(add(scale(Rn,c),scale(L2,l)),scale(mul([0,1],Rd),2))),RR)
    z=prim(sub(mul(N,left),right))
    assert z==expected[j-1]
    maxlower=max(map(abs,z[:-1])); lead=z[-1]
    bound=1+(maxlower+lead-1)//lead
    assert bound==bounds[j-1]<3*10**10
    print("j=",j,"degree=",len(z)-1,"root bound=",bound)
print("PASS: exact third coefficient, all four rational polynomial identities, and listed margins")
