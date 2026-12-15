"""Exact arithmetic and direct finite tests for the small-order ideal-moment bridge."""
from fractions import Fraction as Q
from itertools import product

p0,p1=Q(397,1000),Q(619,1000)
assert 2**17*(p0+p0*p0)**20 < 1
assert p1+p1*p1 > 1
assert (1/(1+p1)+p1)**2 < 1+p0*(1+p0)
assert Q(3,2)**5 < 8
def K(p):
    return 1/(1+p)+Q(3,5)*(1-p-p*p)/(1+p)**3
assert K(p0)*(p0+K(p0)) < 1
assert Q(9,25)+Q(3,5)*Q(63,125)>Q(1,2)
assert Q(2,3)*(Q(3,5)+Q(2,3))<1
assert Q(31,20)*Q(25,24)<Q(1618,1000)
assert Q(1618,1000)**2-Q(1618,1000)<1
assert sum(Q(7,10)**i / (1,1,2,6)[i] for i in range(4))>2
assert Q(5,3)**2<3
assert Q(49,100)/(6*Q(5,3))<Q(1,20)
assert Q(1,40)*Q(17,20)**2<Q(1,25)
# Zhu polynomial: positive root < 31/20 follows by sign.
r=Q(31,20)
assert r**10-r**6-2*r**5-2*r**4-4*r**3-6*r**2-4*r-1>0
print("RAY/INTERPOLATION exact checks PASS; K(p_min)(p_min+K(p_min)) =", float(K(p0)*(p0+K(p0))))

def sets(d):
    return [frozenset([0]+[i+1 for i in range(d) if mask>>i&1]) for mask in range(2**d)]

conditional_checks=0
for d in range(1,8):
    ss=sets(d)
    for X in ss:
        sums=[0]*(d+1)
        misses=[0]*(d+1)
        cyclic_bad=0
        for Z in ss:
            S={x+z for x in X for z in Z}
            W=0
            sums[0]+=1
            for j in range(1,d+1):
                if j not in S:
                    W+=1
                    misses[j]+=1
                sums[j]+=2**W
            if len({s%(d+1) for s in S})<d+1:
                cyclic_bad+=1
        for j in range(1,d+1):
            want=0 if j in X else Q(1,2**sum(x<=j for x in X))
            assert Q(misses[j],2**d)==want
        for n in range(d+1):
            bound=sum((Q(2)**(2*(j+1-sum(x<=j for x in X))-j-1)
                       for j in range(n+1,d+1) if j not in X),Q(0))
            assert Q(sums[d]-sums[n],2**d)<=bound
            conditional_checks+=1
        assert Q(cyclic_bad,2**d)<=Q(d,2**len(X))
print("CONDITIONAL MISSING-SUM exact checks PASS",conditional_checks)

def valid(k,y):
    m=len(k)
    return all(y[(i+j)%m]<=y[i]+k[j]+(i+j)//m
               for i in range(m) for j in range(m))
high_checks=0
for d in range(1,6):
    for word in product((1,2,3),repeat=d):
        k=(0,)+word
        if not valid(k,k): continue
        X={0}|{i+1 for i,t in enumerate(word) if t==1}
        marks=word.count(3)
        high=0
        for tail in product(*(range(t+1) for t in word)):
            if max(tail)>=3 and valid(k,(0,)+tail): high+=1
        bound=d*Q(3,2)**marks*Q(2)**(d-(len(X)-1)-len(X))
        assert Q(high,2**d)<=bound
        high_checks+=1
print("HIGH IDEAL LEVEL direct Kunz checks PASS",high_checks)

# Negative-order depth cutoff: delta=19/120, alpha_min=-11/100.
delta=Q(19,120)
lamlo=Q(15315,10000)
assert Q(120)**120/(19**19*101**101)<Q(31,20)**120
assert 2**11*(lamlo*lamlo/(1+lamlo))**100<1
assert (Q(31,20)/lamlo)**12000<2**209
assert lamlo>Q(3,2)
assert (1-delta)/delta>2
print("NEGATIVE ORDER -11/100 exact entropy and pressure margin PASS")
