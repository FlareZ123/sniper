"""Exact certificate for the uniform IRDCS bound 12328/12500 = 0.98624.
The profile is fixed data; optimization is not a premise of any assertion.
"""
from fractions import Fraction as F
from math import floor

N, scale = 160, 100000
Y = [0,2040,4079,6119,8158,10198,12237,14277,16312,18061,19869,
     21736,23662,25647,27692,29796,31960,34182,36464,38806,41206,
     43666,46185,48763,51401,54097,56854,59669,62544,65477,68471,
     71523,74635,77806,81036,84326,87674,90810,93946,97082,100218,
     103354,106490,109627,112763,115899,119035,122171,125307,128443,
     131579,134715,137851,140987,144123,146931,149566,152011,154396,
     156721,158988,161195,163343,165382,167422,169462,171501,173541,
     175580,177620,179655,180781,181789,182678,183448,184100,184634,
     185049,185345,185523,185582]
Y += Y[-2::-1]
assert len(Y) == N+1
A = F(sum(Y), N*scale)
S = [F(N*(b-a),scale) for a,b in zip(Y,Y[1:])]
J = [S[0]] + [b-a for a,b in zip(S,S[1:])] + [-S[-1]]
V = sum(max(0,d) for d in J)
T = F(1,20)
assert A == F(12407,12500) and V == F(7292,625)
assert A+V*T*T/8 == F(498103,500000) < 1

def fnum(q,b):
    """Integer scale*b*f(q/(N*b)), including zero extension."""
    if q <= 0 or q >= N*b:
        return 0
    i,r = divmod(q,b)
    return Y[i]*b+(Y[i+1]-Y[i])*r

def mmax(t):
    a,b = t.numerator,t.denominator
    if 2*a <= b:
        L = b//a
        return F(max(sum(fnum(i*b+N*j*a,b) for j in range(-L,L+1))
                     for i in range(N//2+1)),scale*b)
    return F(max(fnum(i*b,b)+fnum(i*b+N*a,b)
                 for i in range(N//2+1) if i*b+N*a <= N*b),scale*b)

def envelope():
    K = sorted({T,F(1,2),F(1)}
               | {F(j,1000) for j in range(1001) if F(j,1000) >= T}
               | {F(d,N*l) for d in range(1,N+1) for l in range(1,21)
                  if T <= F(d,N*l) <= 1})
    Q = []
    for i,t in enumerate(K):
        e = max((t-(t+K[j])/2)**2/(t*((t+K[j])/2)**2)
                for j in (i-1,i+1) if 0 <= j < len(K))
        Q.append(F(-floor(-10**8*max(0,mmax(t)-1/t+e)),10**8))
    assert Q[0] == Q[-1] == 0
    K.insert(0,F(0)); Q.insert(0,F(0))
    L = [(b-a)/(v-u) for u,v,a,b in zip(K,K[1:],Q,Q[1:])]
    JJ = [L[0]] + [b-a for a,b in zip(L,L[1:])] + [-L[-1]]
    I = sum((v-u)*(a+b)/2 for u,v,a,b in zip(K,K[1:],Q,Q[1:]))
    return I,sum(max(0,d) for d in JJ),len(K)

# Exact all-n midpoint correction, from the hinge identity in the manuscript.
E = [-sum(d*(floor(F(r*j,N)+F(1,2))-F(r*j,N))**2
          for j,d in enumerate(J))/2 for r in range(N)]
assert min(E) == 0
I,VQ,k = envelope()
assert (I,VQ,k) == (F(20196928349,3200000000000),F(906487081,52500000),1864)
L,C = A-I,VQ/8
assert L == F(3155995071651,3200000000000)
target = F(12328,12500)
assert L-C/506**2 >= target
assert L-C/505**2 < target
print('tail: knots',k,'area',A,'penalty integral',I,'positive variation',VQ)
print('tail: limiting lower bound',L,'quadratic loss coefficient',C)
print('tail: all n >= 506 satisfy',target,'margin at 506',L-C/506**2-target)

def finite(n):
    w = [fnum(N*(2*i+1),2*n) for i in range(n)]
    den = scale*2*n
    q = F(0)
    for m in range(2,n):
        q += max(0,F(max(sum(w[r:n:m]) for r in range(min(m,n-m))),den)-F(n,m))
    return (F(sum(w),den)-q)/n


# Length 9 is excluded combinatorially in the manuscript. This independent
# small exact-cover recursion provides a second check of that exclusion.
full = (1<<9)-1
classes = [(m,sum(1<<j for j in range(r,9,m)))
           for m in range(2,9) for r in range(min(m,9-m))]
nodes = 0
def search(mask,used):
    global nodes
    nodes += 1
    if mask == full:
        return True
    p = (full^mask)&-(full^mask)
    return any(search(mask|c,used|{m}) for m,c in classes
               if c&p and not c&mask and m not in used)
assert not search(0,set()) and nodes == 46
assert finite(9) < target
for n in range(2,506):
    if n != 9:
        assert finite(n) >= target, n
print('PASS: all 503 required short lengths; n=9 impossible (46 search nodes).')
print('PASS: every IRDCS has heft >=',target)
