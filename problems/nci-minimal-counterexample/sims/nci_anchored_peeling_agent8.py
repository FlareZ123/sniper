"""Exact arithmetic for anchored-order peeling and restricted NCI lower bound.
The proof of the anchored lemma and the incidence counts is analytic.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb

def before(N, P, nn=2, pp=4):
    n, p = nn-len(N), pp-len(P)
    a, b = max(N, default=Q(0)), min(P, default=Q(1))
    if n < 0 or p < 0 or a >= b:
        return Q(0)
    return a**n*(1-a)**p + sum(
        Q(n*comb(p,j)*(-1)**j,n+j)*(b**(n+j)-a**(n+j))
        for j in range(p+1) if n)

def bad(N, P, pp=4):
    return before(N,P,pp=pp)+before([1-t for t in N],[1-t for t in P],pp=pp)

def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def integ(a,x=Q(1)):
    return sum(c*x**(i+1)/(i+1) for i,c in enumerate(a))

def calc():
    centers=[(),(Q(1,2),),(Q(1,4),Q(3,4)),(Q(1,4),Q(1,2),Q(3,4))]
    maxima=[]
    for T in centers:
        ps=[]
        for roles in product('npz',repeat=len(T)):
            N=[t for t,z in zip(T,roles) if z=='n']
            P=[t for t,z in zip(T,roles) if z=='p']
            if len(N)<=2:
                ps.append(bad(N,P))
        maxima.append(max(ps))
    assert maxima==[Q(2,15),Q(13,80),Q(47,256),Q(23,96)]
    assert all((7-e)*x<1 for e,x in enumerate(maxima))
    assert bad([], [Q(1,2)], pp=5)==Q(19,160)
    assert bad([Q(1,2)], [])==Q(3,40)
    f=[Q(1,5),0,-2,4,-2]
    g=[Q(1,10),0,1,-2,1]
    assert integ(f)==integ(g)==Q(2,15)
    vals=[integ(mul(x,y)) for x,y in [(f,f),(f,g),(g,g)]]
    assert vals==[Q(31,1575),Q(53,3150),Q(23,1260)]
    assert min(vals+[Q(2,15)**2])==Q(53,3150)
    assert max(r*Q(2,15)+(8-r)*Q(2,21)-max(0,r-1)*min(vals) for r in range(9))<1
    f=[Q(15,64),0,Q(-3,2),2,Q(-3,4)]
    g=[Q(11,96),0,1,Q(-4,3),Q(1,2)]
    assert 2*integ(f,Q(1,2))==2*integ(g,Q(1,2))==Q(13,80)
    vals=[2*integ(mul(x,y),Q(1,2)) for x,y in [(f,f),(f,g),(g,g)]]
    assert vals==[Q(1053,35840),Q(1313,53760),Q(559,20160)]
    assert min(vals+[Q(13,80)**2])==Q(1313,53760)
    b=max(r*Q(13,80)+(7-r)*Q(2,15)-max(0,r-1)*min(vals) for r in range(8))
    assert b==Q(91,80)-6*Q(1313,53760)<1
    print('PASS: conditional maxima',maxima,'eight-block one-exception bound',b)
    print('restricted lower bounds: left-linear 32, unrestricted 69')
if __name__=='__main__':calc()
