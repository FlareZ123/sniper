"""Exact certificate for the all-order best nonpath theorem.
Inputs: CSVs from fort_pareto_agent1.cpp through 95 and
fort_diameter_review_agent1.cpp through 81.  No floating point decisions.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import defaultdict
from math import comb
import csv
import sys

lo=F(132471795724474,10**14); hi=F(132471795724475,10**14)
assert lo>1 and lo**3-lo-1<0<hi**3-hi-1
h=1/lo; r=h*h; s=h**3
path={1:(1,1,0)}
for j in range(2,96):
    a,b,c=path[j-1]; path[j]=(b+c,c,a)

def agg(L):
    P,Q,S,E=1,0,0,0
    for l in L:
        a,b,c=path[l]
        P,Q,S,E=P*c,Q*c+P*b,S+a,E+S*a
    return P,Q,S,E

def gamma(L):
    P,Q,S,E=agg(L); m=1+sum(L)
    return max(S+hi*P+h*Q,s*S+hi*(P+Q))*h**m

rows={int(x[0]):tuple(map(int,x[1:4])) for x in csv.reader(open(sys.argv[1]))}
dia={int(x[0]):int(x[2]) for x in csv.reader(open(sys.argv[2]))}
for n in range(2,96): assert rows[n][1]==path[n][0]

# A nonexceptional bush excludes k=4 arms all of length one.
# For a required minimum total size, one arm must reach the specified tail.
# Positive multiaffinity and convex domination reduce each tail to 3 lengths.
for bound,minm in [(F(975,1000),None),(F(926,1000),6),(F(70,100),11)]:
    count=0
    for k in range(2,9):
        if minm is None and k!=4:
            for L in combinations_with_replacement((1,2,3),k):
                assert gamma(L)<bound; count+=1
        else:
            j=2 if minm is None else max(1,(minm-1+k-1)//k)
            for L in combinations_with_replacement((1,2,3),k-1):
                for ell in range(j,j+3):
                    assert gamma(L+(ell,))<bound; count+=1
    assert 10*h<9 and 10*r<9 and 9*h**10+r**9+9*h*r**8<bound
    print('gamma',bound,'cases',count)
for k in range(2,9): assert comb(k,2)*h**(k+1)<F(9,4)
assert 9*h<7
for j in (25,26,27): assert F(545,1000)*hi**j<path[j][0]<F(546,1000)*lo**j

# A spider with at least four arms: product component bound.
for k in range(4,9):
    for L in combinations_with_replacement((1,2,3),k):
        P,Q,S,E=agg(L); assert (P+Q)*h**(1+sum(L))<F(14,100)
assert 5*r<4 and h*r**9+9*h*h*r**8<F(14,100)
lam=4*F(545,1000)/hi**5
# Short spiders, n>=82, omitted-arm length >=n-49.
assert 82*h<80
assert F(14,100)+comb(81,2)*h**36<lam
# Short spiders, n=77..81: sharper saturation of pair sum at fixed k.
for n in range(77,82):
    for k in range((n-1+23)//24,n):
        q,e=divmod(n-1-k,23)
        L=[24]*q+([1+e] if e else [])+[1]*(k-q-bool(e))
        assert len(L)==k and sum(L)==n-1 and max(L)<=24
        S=sum(hi**l for l in L); S2=sum(hi**(2*l) for l in L)
        assert h**(n+2)*(S*S-S2)/2<F(1,1000)
assert F(141,1000)<lam

# Trunk regimes and long spiders.  Compare to lower bound for broom.
assert F(975,1000)*F(546,1000)+F(9,4)*h**25<lam
assert F(926,1000)*F(562,1000)+F(9,4)*h**72<lam
assert F(70,100)*F(65,100)+F(9,4)*h**41<lam
for n in range(41,74): assert rows[n][0]*h**n<F(65,100)
for n in range(72,84): assert rows[n][0]*h**n<F(562,1000)
print('PASS infinite-size constants')

def canonical(n):
    k=(n+3)//5; a=5*k-(n-1)
    return (3,)*a+(4,)*(k-a)

def height2(n):
    L=canonical(n); P=1
    for l in L: P*=l
    D=sum(comb(l,2) for l in L)
    return P,D

def candidate(n):
    if n in (77,78,79,80,81,85,86): return sum(height2(n))
    return 4*path[n-5][0]+6

for n in range(77,96):
    assert candidate(n)==rows[n][2]
    assert candidate(n)>=4*path[n-5][0]+6
    if n in (77,78,79,80,81,85,86): assert candidate(n)>4*path[n-5][0]+6

# Enumerate only peripheral path-bush partitions, not all trees.
def arms(j,lower=1):
    if j==0: yield ()
    else:
        for l in range(lower,j+1):
            for tail in arms(j-l,l): yield (l,)+tail

expected={77:[3,4],78:[3,4],79:[3,4],80:[3,4],81:[4],82:[4],83:[4],84:[4],85:[3,4],86:[4]}
exceptions=defaultdict(list); cnt=defaultdict(int)
for m in range(3,44):
    for L in arms(m-1):
        if len(L)<2: continue
        P,Q,S,E=agg(L)
        for n in range(max(77,2*m),87):
            N=n-m
            u,v,w=[rows[N+t][0] for t in (0,1,2)]
            if S>=Q: U=(S-Q)*u+P*v+Q*w+E
            else: U=(P+Q-S)*v+S*w+E
            target=candidate(n); cnt[n]+=1
            if U>=target:
                k=len(L); assert L==(1,)*k
                exceptions[n].append(k)
                if n in (82,83,84):
                    assert k==4 and N in (77,78,79)
                    assert u==path[N][0] and U==target
                else:
                    assert k in (3,4) and N in (72,73,74,75,76,80,81)
                    P0,D0=height2(N)
                    assert u==P0+D0
                    assert target==k*P0+D0+comb(k,2)
                    assert tuple(sorted(canonical(N)+(k,)))==canonical(n)
                    assert U-target==(k-1)*D0
                    # If T attains target, f(R) is within ((k-1)D0)/k of M_N.
                    # Any noncanonical R of diameter >=5 is ruled out by the
                    # existing exact diameter-restricted certificate.
                    assert k*(u-dia[N])>(k-1)*D0
                    # Any other radius<=2 R is ruled out by the product gap.
                    assert k*(F(P0,81)-comb(N-1,2)+D0)>(k-1)*D0
                    # Root at a noncentral leaf yields A <= 3+P0/3 < P0;
                    # root at a branch center yields A=0. Thus D>D0.
                    assert 3+F(P0,3)<P0
for n in range(77,87):
    assert exceptions[n]==expected[n]
    print(n,'nonpath value',candidate(n),'partitions',cnt[n],'exceptional star-bush leaf counts',exceptions[n])
print('PASS finite peripheral-bush classification; total',sum(cnt.values()))
