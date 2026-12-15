"""Exact arithmetic for the six-cut reserve theorem. No graph census."""
from fractions import Fraction as F
from itertools import product
from nb_cap8_highcut_series_complete_agent57 import g, co, ss, TAU, C, D1, LAM, D7, P0, P4, DLEAF

# Contract the two shores outside the endpoints and solve a 2-by-2 Dirichlet system.
def port_floor(i,j):
    c=5-i-j
    A=7-i+j+c; B=7-j+i+c
    det=A*B-c*c
    x=F((7-i)*B+c*i,det)
    y=F(A*i+c*(7-i),det)
    return 1/(1+(7-i)*(1-x)+i*(1-y))

ports=[port_floor(i,j) for i,j in product(range(2),repeat=2)]
assert ports==[F(17,52),F(52,171),F(52,171),F(13,46)]
gamma=F(23,1560)
assert F(1,12)-F(14,260)==2*gamma
assert min(ports)-TAU-D7>gamma
# A small unmarked chain block cannot be adjacent to a selected six-cut.
for t in (1,2):
    assert F(6-8+t*(9-t),2)>2*t
# Affine combination used in the weighted skeleton packing.
assert F(5,12)+F(7,12)==1
assert 6*(F(5,12)+3*F(7,12))==13
assert 6*4*F(7,12)==14

def P(i):
    return ((8-i*TAU-(8-i)*C)/7)**7

assert P(0)==P0 and P(4)==P4
P5=P(5)
D5=max((min(F(1),((8-i*TAU-(8-q-i)*C)/7)**7)-P(i))/q
       for i in range(6) for q in range(1,9-i))
gn={
    4:g[4]-gamma,
    6:g[6]-(F(2,5)*(P5-P0)-F(1,2)*(P4-P0))/20,
    8:g[8]-(1-TAU)*(LAM+(D1-LAM)/6)
         -(F(2,3)*(P5-P0)-F(3,4)*(P4-P0))/20,
}
sn=ss-max(0,D5-DLEAF[8])/10
gm={d:g[d]-(1-TAU)*LAM/3-(gamma if d==4 else 0) for d in (4,6,8)}
assert min(gn.values())==gn[8]>0 and sn>0
assert min(gm.values())==gm[8]>0 and ss>0
assert co+1026*gn[8]>0 and co+1025*gn[8]<=0
assert co+449*gm[8]>0 and co+448*gm[8]<=0
for name,slopes,S0 in [('multiplicity-two',gn,sn),('matching',gm,ss)]:
    print(name, 'coefficients', slopes, 'constant', co, 'path slope', S0)
    print('strict order threshold', int(-co//min(slopes.values()))+1)
print('PASS: exact port floors, weighted packing/charge arithmetic and positive affine tails')
