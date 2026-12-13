#!/usr/bin/env python3
"""Independent exact replay of Agent 68's twelve-facet construction.
The independently developed check function is in SchneiderReview130.py.
Agent 68 manuscript blob 95850b544d3f871044614db83a0b2d8d852b5749,
author certificate blob 536bbab88e2cde1207a9269b3cd460a8ce89f310.
"""
from SchneiderReview130 import check,Q
N=[(2000,0,0),(0,2000,0),(0,0,2000),(-518,-499,-1999),(324,1901,-416),(681,418,1789)]
a=list(map(Q,[0,0,0,2035,2283,-1372]))
s=[2000*Q(x) for x in ['1.00002075277067507317466447107','0.998641059296705357130439539794','1.00040743627929054615715035037','0.999393656381729357323930450242','0.999701992890950315876726244386','0.99282318780521511313451941561']]
eta,C,ms,me=check('A68 twelve facets',N,a,s,Q(1,5_000_000),Q(1,1000),(160,20,140))
assert eta<Q(1,10**20) and C<Q(1,10)
assert ms>Q(1,1000) and me>Q(1,1000)
