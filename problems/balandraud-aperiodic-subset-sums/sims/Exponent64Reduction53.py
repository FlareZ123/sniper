#!/usr/bin/env python3
from HigherPowerFast53 import run,cutoff32,census_args
def cutoff64():
    cutoff32()
    D=10**6
    assert 2*998796**2>D*(D+995185)
    assert 998796<998800
    assert 995185*10000**2<10**6*9988**2
    for m in range(22000,22005):
        z=4*m//5
        assert (m+2)**2*9988**z<2*10000**z
    assert 22007**2*9988**4<22002**2*10000**4
if __name__=='__main__':
    cutoff64()
    bad=run(6,22000)
    assert len(bad)==48 and all(x[3][0]>0 and x[2]<=2048 for x in bad)
    for x in bad:print('census args',*census_args(x))
