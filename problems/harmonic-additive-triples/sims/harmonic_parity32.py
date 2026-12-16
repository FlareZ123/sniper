"""Exact finite weighted parity certificate; Python standard library only."""
from fractions import Fraction
from math import exp, log

SCALE = 10**6
WEIGHTS = {
    4:322134, 5:-157011, 6:159473, 7:-111855, 8:64351,
    9:-36574, 10:36573, 11:-18392, 12:18391, 13:-5572,
    14:5571, 15:3952, 16:-51923, 17:59275, 18:-59276,
    19:65123, 20:-65124, 23:3952, 24:-3953, 29:2463,
    30:-2464,
}

def check():
    n_edges=0
    for a in range(4,31):
        for d in range(1,a):
            if a*a % d: continue
            b,c = a+d,a+a*a//d
            assert a<b<c and b*c==a*(b+c)
            cost = sum(Fraction((-1)**v,v) for v in (a,b,c))
            weight = Fraction(sum(WEIGHTS.get(v,0) for v in (a,b,c)),SCALE)
            assert weight<=cost, (a,b,c,weight,cost)
            n_edges+=1
    s=Fraction(sum(WEIGHTS.values()),SCALE)
    assert s>=Fraction(2291,10000)
    print(f'{n_edges} exact inequalities; sum {s} = {float(s):.6f}')
    D=5/6-log(2)
    q=(exp(2*(float(s)-D))-1)/4
    print(f'liminf fraction of all integers >= {q:.9f}; of odd integers >= {2*q:.9f}')
    delta=0.01
    imbalance=.5*delta*(1+log(1/delta))+.5*log(1+delta)
    print('unbalanced boundary bound',imbalance,'balanced min density',(exp(2*(float(s)-D-imbalance))-1)/4)
if __name__=='__main__': check()
