"""Exact Smith-form diagnostics for the near-half universal additive group."""
from itertools import product
from math import comb
from collections import Counter
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form
from importlib.machinery import SourceFileLoader
from pathlib import Path
_mod2=SourceFileLoader('nearhalf_mod2',str(Path(__file__).with_name('nearhalf-mod2-agent37.py'))).load_module()
local,mate=_mod2.local,_mod2.mate


def smith(h,k):
    b=2*h+1;D=b**k;Q=local(h);powers=[b**i for i in range(k)]
    def idx(x):return sum((v+h)*p for v,p in zip(x,powers))
    cols=set()
    for rr in product(Q,repeat=k):
        ps=list(zip(*rr))
        cols.add(tuple(sorted(idx(x) for x in ps)))
        cols.add(tuple(sorted(idx(tuple(mate(h,v) for v in x)) for x in ps)))
    A=[[0]*len(cols) for _ in range(D)]
    for j,c in enumerate(sorted(cols)):
        for i in c:A[i][j]+=1
    S=smith_normal_form(Matrix(A),domain=ZZ)
    a=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
    r=h*comb(k,2);delta=h*k+(h*h-h)*comb(k,2)
    assert D-len(a)==r,(h,k,'rank',D-len(a),r)
    t=Counter(x for x in a if x!=1)
    assert t==Counter({2:delta-1,6:1}) or (delta==1 and t==Counter({6:1})),(h,k,t,delta)
    return D,len(cols),r,t

if __name__=='__main__':
    for h,k in [(h,k) for k,maxh in ((1,12),(2,6),(3,3),(4,1)) for h in range(1,maxh+1)]:
        print(h,k,smith(h,k),flush=True)
