#!/usr/bin/env python3
"""Two exact counterexamples to categorical radical-rank exclusions."""
from common_kernel_probe117 import parameters,common_components
from literal_radical_rank117 import pullback_data
from test_radical143 import restriction_rank

CASES=(
    ((5,4,3,7,2,1,0,6),207,(6,2,1,0,4,4,'oo',6)),
    ((10,1,2,0,5,4,11,6,7,8,9,3),531,(10,2,2,0,4,4,'oo',10)),
)

for pi,mask,expected in CASES:
    observed=parameters(pi,mask);data=pullback_data(pi,mask)
    assert observed==expected,(observed,expected)
    d,r,a,s,l,o,cat,C=observed
    assert tuple(data[k] for k in ('d','r','a','s'))==(d,r,a,s)
    assert data['cR']==0 and data['alternating']
    assert restriction_rank(data['H'],data['Z'])==0
    free,active,marka,markb,solitary,favored=common_components(pi,mask)
    assert free==s==0 and active==l and not solitary
    print('PASS N',len(pi),'pi',pi,'mask',mask,'metadata',observed,
          'cR',data['cR'],'favored',favored,
          'D rows',data['D'],'H rows',data['H'],'Z basis',data['Z'],flush=True)
