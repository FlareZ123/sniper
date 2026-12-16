#!/usr/bin/env python3
from modular_endpoint18 import *
from quotient_exact18 import binary16,binary18,R,parity
from pathlib import Path
# All rows checked for incidence cancellation over their relevant fields.
B=[list(a+b) for a,b in trades()[:40]]+list(map(list,binary16()))+list(map(list,binary18()))
Z=R+[[parity(p)*int(p[0]==a) for p in P] for a in range(5)]
assert all(all(sum(s in ss for s in row)%2==0 for ss in VS) for row in B)
assert all(all(sum(row[s] for s in ss)%3==0 for ss in VS) for row in Z)
def arr(x):return '{'+','.join(arr(i) if isinstance(i,(list,tuple)) else str(int(i)) for i in x)+'}'
with open('projection_data18.hpp','w') as f:
 for typ,n,x in [('vector<array<int,5>>','PS',P),('vector<array<int,3>>','VV',V),('vector<array<int,5>>','SS',SV),('vector<array<int,6>>','VS',VS),('vector<array<int,3>>','HH',T),('vector<array<int,100>>','ACT',acts),('vector<array<int,2>>','FF',F),('vector<array<int,2>>','EE',E),('vector<int>','TV',[VI[t] for t in TR]),('vector<long long>','MASKS',reps(2)),('vector<vector<int>>','BR',B),('vector<vector<pair<int,int>>>','ZR',[[[s,k] for s,k in enumerate(r) if k] for r in Z])]:
  print('const',typ,n,'=',arr(x)+';',file=f)
