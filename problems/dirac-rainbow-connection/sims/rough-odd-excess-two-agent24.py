from fractions import Fraction as Q

def moments(A):
    z=Q(1,2**A)
    return 2*z,(2*A+2)*z,(2*A*A+4*A+6)*z

def quad_tail(A,a,b,c):
    m0,m1,m2=moments(A)
    return a*m2+b*m1+c*m0

rank_tail=quad_tail(32,256,1120,864)
hinge_tail=quad_tail(65,64,304,0)/4
assert rank_tail==Q(4955,33554432)
assert hinge_tail==Q(9343,2305843009213693952)
err=Q(1,1000)
assert rank_tail+2*hinge_tail<err
for q in (3,4):
    C=Q(2 if q==3 else 4,3)
    P=lambda k: 2*q*k+Q(8,3)*k*k-Q(4,3)*k+C
    even=quad_tail(1,Q(8,3),2*q-Q(4,3),C)/4
    odd=quad_tail(1,Q(8,3),2*q-Q(4,3),0)/4+Q(1,12)+Q(7,64)
    if q==3:
        zero=even/8+odd/16+err
        anchor=(even-P(1)/8)/8+odd/16+err
        noanchor=(even-P(1)/8-P(2)/16)/8+odd/16+err
        assert zero==Q(469009,384000)<Q(5,4)
        assert anchor==Q(421009,384000)<Q(9,8)
        assert noanchor==Q(359009,384000)<1
        print('q=3 upper bounds:',zero,anchor,noanchor)
    else:
        bound=even/16+odd/32+Q(1,4)+err
        assert bound==Q(247131,256000)<1
        print('q=4 upper bound:',bound)
W=lambda x: (2-Q(x)%1)/2**(int(x)+1)
for r,removed,actual in [(1,1,Q(1,2)),(2,2,Q(1,4)),(3,2,Q(1,4))]:
    x=Q(r,2)
    w=W(x)-sum(Q(1,2**(k+1))*max(0,k-x) for k in range(1,removed+1))
    assert w>=actual,(r,w,actual)
P=lambda a: Q(a*a,2)-a-5
assert [max(0,P(a)) for a in range(0,7,2)]==[0,0,0,7]
assert 4*P(6)-P(8)>0
# 4P(a)-P(a+2)=3a^2/2-5a-15 increases for a>=6.
print('exact rational certificate passed:',rank_tail,hinge_tail)
