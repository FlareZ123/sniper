"""Exact rational checks for mixed unrestricted/Gram-biased grid theorem."""
from fractions import Fraction as F
from itertools import product, combinations

# Pairwise independent law with means (1/3,6/13,1/2,1/2).
weights = {"0001":47,"0010":47,"0011":18,"0100":45,
           "0101":12,"0110":12,"0111":27,"1000":18,
           "1001":19,"1010":19,"1100":15,"1111":33}
law = {tuple(map(int,k)):F(v,312) for k,v in weights.items()}
p = [F(1,3),F(6,13),F(1,2),F(1,2)]
assert sum(law.values()) == 1 and min(law.values()) > 0
for i in range(4):
    assert sum(w for x,w in law.items() if x[i]) == p[i]
for i,j in combinations(range(4),2):
    assert sum(w for x,w in law.items() if x[i] and x[j]) == p[i]*p[j]
alpha = law[(1,1,1,1)]
beta = alpha + law[(0,1,1,1)]
assert (alpha,beta) == (F(11,104),F(5,26))
C = 12/(F(13,6)*4)*(2/(3*alpha)+1/beta)
assert C == F(876,55) and 16/C-1 == F(1,219)
# 3x3x3 mixed-skew budget with Gram off-diagonals in [-11/18,-7/18].
gamma=F(18,11); mu=F(2,27); H=1+2/(1+gamma)
r=16/(9*H)-1-gamma*mu**2
assert H==F(51,29) and r==F(29,15147)>0
assert 16/(6*(1+F(3,2)))-1 == F(1,15)
assert 16/(8*(1+F(2,2)))-1 == 0
print('PASS: 4 marginals, 6 pair marginals, alpha/beta, all 4 exact reserve budgets')
