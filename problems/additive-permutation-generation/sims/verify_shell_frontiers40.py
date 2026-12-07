"""Exact scalar and finite certificates for real powers and sharp stop-loss.
All inequalities use rational arithmetic; run without -O.
"""
from fractions import Fraction as Q

def log_unit(y):
    assert Q(1,2)<=y<=1
    z=(1-y)/(1+y);t=20
    h=2*sum((z**(2*i+1)/(2*i+1) for i in range(t)), Q(0))
    tail=2*z**(2*t+1)/((2*t+1)*(1-z*z))
    return -h-tail,-h
L2,U2=log_unit(Q(1,2))
def log_bounds(y):
    if y>1:
        l,u=log_bounds(1/y);return -u,-l
    assert y>0
    k=0
    while y<Q(1,2):y*=2;k+=1
    l,u=log_unit(y);return l+k*L2,u+k*U2
for x,l,u in [(Q(2),'.69','.69315'),(Q(5),'1.60','1.60944'),
              (Q(7),'1.9459','1.946'),(Q(7,2),'1.25','1.26'),
              (Q(7,5),'.33','.34'),(Q(14),'2.6','2.64'),
              (Q(10),'2.3',str(Q(7,3)))]:
    L,U=log_bounds(x);assert Q(l)<L<=U<Q(u)
assert Q(69,2)*Q('1.9459')-48*Q('.69315')-21*Q('1.60944')>0
assert Q(5,7)**5>Q(3,5)**4 and Q(12,5)**4<35
assert 105*Q(5,4)**2+135*Q(69,100)**2+42*Q(3,5)*Q(13,5)**2>70*Q(7,3)**2
assert 105*Q(12,5)*Q(5,4)**2>70*Q(7,3)**2
assert 5*Q('1.60')-14*Q('.70')+13*Q(5,7)*Q('.33')-Q(2,7)*Q('1.26')>0
assert 5*Q('1.60')**2-14*Q('.70')**2-13*Q(5,7)*Q('.34')**2>0
assert 7**5<12**4 and 5*Q('.7')**4>1
assert 7-6*Q('1.61')+(21*Q('1.9')-1)/12>0
assert 7-6*Q('1.61')*Q('.7')>0
# Exact 49-row non-dominance witness (second coordinate in first-coordinate order).
y=[3,14,18,2,23,5,-2,7,10,21,-3,8,16,-11,24,22,-4,-16,-18,17,6,-13,20,1,-1,0,-17,19,-22,11,13,-10,12,15,-21,-24,-20,-15,9,-6,-23,4,-7,-9,-12,-14,-5,-8,-19]
x=list(range(-24,25));z=[-a-b for a,b in zip(x,y)]
assert sorted(y)==sorted(z)==x
S=[max(abs(a),abs(b),abs(c)) for a,b,c in zip(x,y,z)]
ref=[0]+[v for h in [3]+list(range(18,25)) for v in [h]*6]
assert sum(max(0,s-3) for s in S)==759
assert sum(max(0,s-3) for s in ref)==756
assert sum(s*s for s in S)<sum(s*s for s in ref)
# Check the analytic finite error calculation on a range of exact grids.
checks=0
for r in range(500,700):
    n=2*r+1
    for h2 in range(144,(3*n)//14+1):
        h=Q(h2,2);m0=2*h/3-Q(1,2)
        m=r%12+12*((m0-r%12)//12)
        assert 0<=m<=m0 and m0-m<12
        assert (r-m)%12==0 and (r-m)//3>=2*m+1
        assert m<=h<2*(m+1)
        k=2*m+1
        obj=h*k-Q(3,2)*m*(m+1)
        assert Q(2,3)*h*h-Q(432,2)<=obj<=Q(2,3)*h*h+Q(3,8)
        checks+=1
print('PASS: exact logarithm bounds, real-power scalar estimates, 49-row witness,',checks,'finite low-threshold arithmetic checks')
