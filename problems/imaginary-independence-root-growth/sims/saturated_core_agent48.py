from fractions import Fraction as Q
from math import comb, isqrt
from itertools import combinations, product

def require(condition, label):
    if not condition:
        raise RuntimeError(label)

def sqrt_interval(x, scale=10**14):
    x=Q(x)
    lo=isqrt(x.numerator*scale**2//x.denominator)
    return Q(lo,scale),Q(lo+1,scale)

alpha,beta,gamma=Q(287,100),Q(623,100),Q(1153,100)
rt3lo,rt3hi=sqrt_interval(3)
a_lo,a_hi=1/(3*rt3hi),1/(3*rt3lo)
for q in range(4,7):
    E=Q(comb(q,2))
    el,eu=sqrt_interval(E)
    upper=Q(comb(q,3))-alpha*comb(q,4)/eu+beta*comb(q,5)/E-gamma*comb(q,6)/(E*eu)-a_lo*E*el
    require(upper<0,('balanced support',q,upper))
    print('balanced support',q,'upper margin',float(upper))
q=Q(113,25)
require(3*q*q-Q(2,3)*q-q**3/341-24/(341*q*q)>Q(346,6),'triangle root cap')
s=Q(346)
t=90-36/s
E=t/s+s/6
el,eu=sqrt_interval(E)
G_lower=t-a_hi*E*eu-15*alpha/el+6*beta/E-gamma/(E*el)
require(G_lower>0,'s=346 contradiction')
print('s=346 exact lower margin',float(G_lower))
patterns=[frozenset(c) for k in range(3) for c in combinations(range(6),k)]
count=0
for p in product(patterns,repeat=3):
    if any(len(p[i]&p[j])>1 for i,j in combinations(range(3),2)) or p[0]&p[1]&p[2]:
        continue
    for w in ((1,1,1),(1,2,3),(4,1,2),(4,4,4),(1,1,0)):
        e=sum(w[i]*len(p[i]) for i in range(3))+sum(w[i]*w[j] for i,j in combinations(range(3),2))
        t=sum(w[i]*(len(p[i])==2) for i in range(3))+sum(w[i]*w[j]*len(p[i]&p[j]) for i,j in combinations(range(3),2))+w[0]*w[1]*w[2]
        require(27*(1+t)**2<=(3+e)**3,('core bound',p,w))
        count+=1
print('full-class attachment cases',count,'PASS')
print('ALL EXACT CHECKS PASS')
