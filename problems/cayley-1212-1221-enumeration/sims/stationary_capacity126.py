"""Exact certificate for the four-state stationary conservative cascade.
No numerical optimization or floating point is used in the proof inequalities.
Run: python3 stationary_capacity126.py
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

P = (F(19,50), F(31,50))
R = (P[1]/P[0], P[0]/P[1])
D = 10**7
B = 4
O = [F(n,D) for n in (285157,145414,696954,385417)]
Y = [F(n,D) for n in (2235268,2406526,1435736,1610670)]
Zraw = (353973,1008136,2065874,3586334,754885,752933,828842,984143,
        334196,996209,2110519,3769880,682413,661168,716637,844639,
        571435,1070562,1762468,2516369,904391,1203417,1557300,2006186,
        563462,1147056,1969431,2897745,938701,1159506,1398673,1702430)
Craw = (10395,46256,126419,101171,389811,897124,
        5336,23762,64656,113876,436203,989732,
        46839,192130,453597,76072,264319,577074,
        26234,105870,252401,90951,314084,669693)

def sid(t,s):
    return 2*t+s

def child(parent,a):
    t,s=divmod(parent,2)
    return sid(0,s) if a==0 else sid(1,t)

private=[1-o-y for o,y in zip(O,Y)]
assert min(O+Y+private)>=0
C={}; Z={}; M0={}
for parent,a in product(range(4),range(2)):
    S=child(parent,a); i=2*parent+a
    total=(O[parent] if a==0 else Y[parent])/P[a]-O[S]
    C[parent,a]=[F(n,D) for n in Craw[i*(B-1):(i+1)*(B-1)]]
    C[parent,a].append(total-sum(C[parent,a]))
    Z[parent,a]=[F(n,D) for n in Zraw[i*B:(i+1)*B]]
    M0[parent,a]=private[S]-sum(C[parent,a])-sum(Z[parent,a])
    assert min(C[parent,a]+Z[parent,a]+[M0[parent,a]])>=0
for parent in range(4):
    assert sum(P[a]*(M0[parent,a]+Y[child(parent,a)]+sum(Z[parent,a]))
               for a in range(2))==private[parent]

# Terms of the stationary stage. Each term is (weight, marker at left,
# marker increment, product of the two neighboring transfer coefficients).
terms=[[] for b in range(B)]
for g,tau,t,a in product(range(2),repeat=4):
    sigma=tau if t==0 else g
    parent=sid(t,sigma); S=child(parent,a)
    neighbor=sid(t,1-sigma) if a==0 else sid(1-t,g if t==0 else tau)
    weight=P[g]*P[tau]*P[t]*P[a]
    marker=M0[parent,a]
    for b in range(B):
        inc=C[parent,a][b]+Z[parent,a][b]
        factors=Z[parent,1-a][b]*R[a]*C[neighbor,a][b]*R[S%2]
        terms[b].append((weight,marker,inc,factors))
        marker+=inc
    assert marker==private[S]
assert all(sum(row[0] for row in phase)==1 for phase in terms)

# Exact integer downward roots. Start Newton above the real cube root.
def icbrt(n):
    assert n>=0
    if n==0: return 0
    x=1<<((n.bit_length()+2)//3)
    while True:
        y=(2*x+n//(x*x))//3
        if y>=x:
            assert x**3<=n<(x+1)**3
            return x
        x=y

# The integrand of each phase is nondecreasing; left rectangles are lower.
Q=10**12
N=4096
cap=0
for phase in terms:
    for j in range(N):
        root_sum=F(0)
        for weight,marker,inc,factors in phase:
            val=(marker+inc*F(j,N))*factors
            r=icbrt(val.numerator*Q**3//val.denominator)
            root_sum+=weight*r
        scaled=root_sum.numerator//root_sum.denominator
        cap+=isqrt(scaled**3//Q)
capacity=F(cap,N*Q)

# Upper log via positive atanh series and geometric tail.
def log_upper(x,n=80):
    assert x>=1
    z=(x-1)/(x+1)
    return 2*sum(z**(2*k+1)/F(2*k+1) for k in range(n))+2*z**(2*n+1)/((2*n+1)*(1-z*z))
entropy=sum(p*log_upper(1/p) for p in P)
# A coarser rational entropy upper makes the final comparison inspectable.
H=F((entropy.numerator*Q+entropy.denominator-1)//entropy.denominator,Q)
assert H>=entropy>0
G=27*(capacity/H)**2
assert G>F(198,100)
print('stationary four-phase cascade: exact finite-state certificate PASS')
print('capacity >=',capacity,'entropy <=',H)
print('27 (capacity/entropy)^2 > 99/50; diagnostic:',float(G))
