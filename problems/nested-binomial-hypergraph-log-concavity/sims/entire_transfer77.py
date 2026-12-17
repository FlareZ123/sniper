#!/usr/bin/env python3
"""Exact scalar and endpoint-margin replay for the effective finite-odd transfer.
The analytic coefficient/critical-point and inherited bulk argument is in the
corresponding proof. No floating point arithmetic is used.
"""
from fractions import Fraction as Q
from pathlib import Path
import sys
from entire_threshold77 import LogCert, min_ratio_log_bounds, params, exp_bounds


def scalars():
    # d>=64, L=ceil(2 log d)+2>=11; T0=8*d*L^2.
    assert Q(1,4)+Q(1,64*11**4)<Q(26,100)
    assert exp_bounds(Q(26,100))[1]<2
    assert Q(1,2)+Q(1,8*64*11)<Q(3,5)
    assert Q(3,5)**64<Q(1,16)
    q=Q(1,16)
    assert 2*(1+q/(1-q)+q/(22*(1-q)**2))<3
    # q_j<=1/16 for j<=m+1: d/(2*(2 log d+3))>=64/(2*(2*4.2+3)).
    assert exp_bounds(Q(64)/(2*(2*Q(21,5)+3)))[0]>16
    assert 1+2*q/(1-q)+q/(1-q)**2<Q(5,4)
    # The k=1 term is suppressed even when its relative coefficient grows.
    assert Q(1,16*11**2)<Q(1,1000)
    assert 2*Q(21,5)*Q(11,10)<Q(15,100)*64
    assert exp_bounds(Q(11,10))[0]>3
    assert Q(1,2)-Q(15,100)-Q(1,1000)>Q(1,3)
    assert Q(3,10)-Q(1,1000)>Q(1,4)
    assert exp_bounds(16)[0]>1000
    assert exp_bounds(Q(64,3))[0]>2000*12
    # e^(-d/3)<1/(2000 L): L<=2log d+3, compare at 64 then differentiate.
    # Critical bracket and normalized coefficient perturbation.
    assert Q(24,12000)==Q(1,500)
    assert Q(1,500)+Q(1,2000)==Q(1,400)
    assert Q(8,25)+Q(5,400)<Q(34,100)
    assert exp_bounds(Q(34,100))[1]<Q(3,2)
    assert 8*Q(1,200)+5*Q(1,400*11)<Q(1,6)
    assert (Q(3,2))*3<Q(5)
    assert Q(5,400)<Q(1,50)
    # Uniform margin from log gap 0.03 and (1) of entire theorem.
    assert Q(4,5)*(1-1/exp_bounds(Q(3,100))[0])>Q(1,50)
    assert exp_bounds(Q(3,100))[0]-1>Q(1,50)
    assert Q(4,5)-Q(1,2)>Q(1,50)
    assert 2-Q(7,5)>Q(1,50)
    assert Q(4,3)**64/(9*64**2)>2
    assert Q(11,12)**64<Q(1,2)
    # rho_4 has constant dominance for all d>=64.
    assert Q(50,3)*Q(11,4)/64<Q(3,4)
    assert exp_bounds(Q(1,1000))[1]*5<6
    assert 2*Q(3,4)**64+Q(6)*Q(11,4)/64<1
    # Strictly log-concave tail k>=2, inherited curvature 1.42.
    assert Q(142,100)*(1-Q(2,1000))/(1+Q(2,1000**2*64))>Q(140,100)
    assert 1-2/exp_bounds(Q(70,100))[0]>Q(6,1000)
    assert Q(1,2)**64+Q(51,100)**64<Q(1,1000)
    assert exp_bounds(Q(1,1000))[1]/2<Q(51,100)
    print('PASS transfer scalar inequalities')


def margins(path):
    rows=[tuple(map(int,l.split())) for l in Path(path).read_text().splitlines() if l and l[0].isdigit()]
    assert [n for n,_ in rows]==list(range(1,102,2))
    assert rows[:2]==[(1,64),(3,64)]
    best=Q(10)
    loc=None
    count=0
    for n,d in rows[2:]:
        b,_=params(n)
        assert d-1>2*b
        ctx=LogCert(max(128,2*d.bit_length()+80))
        for x,s in [(d-1,1),(d,-1)]:
            lo,hi=min_ratio_log_bounds(x,n,ctx)
            gap=lo if s==1 else -hi
            assert gap>Q(3,100), (n,x,gap)
            count+=1
            if gap<best:
                best,loc=gap,(n,x)
    print('PASS',count,'strict rational endpoint log margins > 3/100')
    print('Smallest certified margin exceeds',best.numerator*100000//best.denominator,'/100000 at',loc)


if __name__=='__main__':
    scalars()
    margins(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('results.txt'))
