"""Exact scalar margins for the t=4, d>=512 quartic-gamma theorem."""
from fractions import Fraction as F

def q(x): return F(str(x))
def exp_bounds(x):
    x=q(x); assert 0<=x<128
    term=F(1);total=term
    for k in range(1,257):
        term*=x/k;total+=term
    return total,total+term*x/257/(1-x/258)
def exp_lt(x,y): assert exp_bounds(x)[1]<q(y),(x,y)
def exp_gt(x,y): assert exp_bounds(x)[0]>q(y),(x,y)
M=2048;d=512;pi=F(22,7);pl=q('3.14');c=q('.8');a=q('.79');alpha=q('2.5')
# Seam and first pole.
assert q('45.25')**2<M
assert 1/(a*a+5*a/q('45.25')+F(1,d))>q('1.4')
exp_gt('1.4',4)
assert a-1/q('45.25')>q('.76')
assert q('.76')**4*16*d/24>1
assert 1/a**2+pi**2/M<q('1.27')**2
assert pi/(c*q('45.25'))<q('.087')
assert alpha/M<1  # shift parameter positive and small

def gbounds(R):
    R=q(R);U=q('.625')*R**2+q('1.5')*R**4;L=1-U/d
    S=q('.625')*R**2+q('.75')*R**4
    S1=q('1.25')*R+3*R**3
    S2=q('1.25')+9*R**2
    U1=q('1.25')*R+6*R**3
    assert L>0
    return S/L,S1/L,S2/L+U1*S1/d/L**2
G,G1,G2=gbounds(F(127,80))
assert G<q('6.5') and G1<q('14.4') and G2<26
assert gbounds(F(9,4))[2]<60
assert q('14.4')*q('.087')<q('1.26')
assert 13*q('.087')**2<q('.1')
assert q('.9')*(1-q('1.26')**2/2)-q('.001')>q('.18')
# AM-GM gamma tail and finite shift segment.
lam=q('1.8');mu=q('.625')*lam**2/d;nu=q('.75')*lam**4/d
assert mu<q('.004') and nu<q('.016')
assert F(1,16)-mu/2>0
assert F(1,8)*q('.2')-q('.24')*mu-nu>0
exp_lt(4,q('.988')**4/nu)
exp_lt(q('.8'),q('.988')**4/(c**4+mu*c**2+nu))
assert q('2.5')**4+q('2.5')*q('2.5')**2==q('54.6875')
exp_lt(4,q('.96')**4*16*d**2/(lam**4*(12*d+q('54.6875'))))
# For all M>=2048, the tails decrease after normalization by K>=.5 exp(-6.5).
assert q('.012')*M>1 and q('.04')*M>1
exp_gt(q('.012')*M-q('6.5'),2*c*M/q('.0005'))
exp_gt(q('.04')*M-q('6.5'),2*q('4.5')*46/q('.0005'))
# All near and far poles.
assert 30/(c*c*M)<q('.023')
assert 1/(2*lam**2)-q('.023')*F(9,8)>q('.12')
exp_gt(q('.96')*pl**2,10000)
assert q('1.001')/9999<q('.001')
assert d*(mu/c**2+nu/c**4)<23
exp_lt(q('.34'),lam/q('1.27'))
assert q('4.5')/q('45.25')<q('.1')
assert q('.24')*M-q('29.5')>100
assert F(13)*M/(2**100)<q('.001')
# Exact d=3 reciprocal cubic discriminant.
A,B,C,D=2,65,276,327
assert B*B*C*C-4*A*C**3-4*B**3*D-27*A*A*D*D+18*A*B*C*D==-5921160
print('PASS: exact quartic-gamma scalar margins, all d>=512; d=3 discriminant')
