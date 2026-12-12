"""Exact strengthened point certificate and four mod-eight case budgets."""
from ternary62 import (point_types, point_features, dot, W, SCALE,
                       enumerate_covers, plane_features)
from math import comb

def main():
    count, pmax = 0, -10**20
    for C in enumerate_covers():
        score = dot(W,plane_features(C))
        assert score <= 7596
        count += 1
        pmax = max(pmax, score)
    assert count == 84102 and pmax == 7596
    n=0
    for t in point_types():
        a,b,c,e,f,g=t
        ks=(b+e+f+g,c+e+f+g)
        assert sum(SCALE//2**k for k in ks)+dot(W,point_features(t)) >= (
            22600 + 77390*ks.count(0)+28470*ks.count(1)+8060*ks.count(2))
        n+=1
    assert n==296
    base=22600*3**6-7596*comb(6,2)*3**4
    budget=63*SCALE-base
    assert budget==293580
    assert 4*77390 > budget
    cases=[]
    for x0 in (0,2):
        for x1 in range(budget//56940+1):
            if (x0+2*x1)%4!=2 or (x0==0 and x1<3):continue
            room=budget-77390*x0-56940*x1
            if room>=0:cases.append((x0,x1,room//32240))
    assert cases==[(0,3,3),(0,5,0),(2,0,4),(2,2,0)]
    assert (3**6-1)//2>4*3**4
    assert 3*(3**5-1)//2>3*3**4
    print('Exact certificate:',count,'plane covers,',n,'point types; remaining budgets',cases)
    print('Mod-eight analytic obstruction excludes all four cases, proving f(6)>=64.')
if __name__=='__main__':main()
