"""Exact two-column extension of A55, with previously classified subspaces removed.
Run from sims: python mak_two_column_agent52.py WORK 24 29
Inputs are the checked A7/A14/A55 generators. No numeric decisions are added.
"""
import math
import sys
from pathlib import Path
import sympy as sp

work=Path(sys.argv[1]).resolve(); work.mkdir(parents=True,exist_ok=True)
cols=sorted(map(int,sys.argv[2:]))
assert len(cols)==2 and len(set(cols))==2 and all(24<=i<30 for i in cols)
src=Path(__file__).with_name('mak_restricted_agent55.py').read_text()
def replace_exact(s,a,b):
    assert s.count(a)==1, a
    return s.replace(a,b)
src=replace_exact(src,"d=Y.cols;assert d== (8 if len(cols)==1 else 11)",
                        "d=Y.cols;assert d==9")
src=replace_exact(src,"qmax=min(1872,cap_bound(Y,Z,slopes))",
                        "qmax=min(1728,cap_bound(Y,Z,slopes))")
src=replace_exact(src,"    assert qmax==({24:1752,25:1656,26:1704,27:1848,28:1704,29:1728}[cols[0]] if len(cols)==1 else 1872)\n","")
ns={'__name__':'agent52_restricted_generator'}
exec(compile(src,'mak_restricted_agent55.py','exec'),ns)
if not (work/'filter.txt').is_file():ns['prep'](work)
ns['make'](cols,work)
# Remove directions belonging to either exactly classified one-column span.
# A55 shows the entire 17D kernel is contained in every one-column domain.
Y,_,_=ns['restrict'](ns['BASE']+cols)
assert Y.cols==9
clauses=[]
for i in cols:
    Y1,_,_=ns['restrict'](ns['BASE']+[i])
    assert Y1.cols==8 and Y.row_join(Y1).rank()==9
    rows=[]
    for a in Y1.T.nullspace():
        v=[int(x*sp.ilcm(*[t.q for t in a])) for x in a]
        g=math.gcd(*v);v=[x//g for x in v]
        assert max(map(abs,v))<10000
        assert sp.Matrix(1,15,v)*Y1==sp.zeros(1,8)
        rows.append(v)
    assert len(rows)==7 and sp.Matrix(rows).rank()==7
    # Retain exactly those annihilators nonzero on the 9D ambient span.
    live=[v for v in rows if sp.Matrix(1,15,v)*Y!=sp.zeros(1,9)]
    assert live
    expr='&&'.join('('+'+'.join(f'({a}LL)*y[{j}]' for j,a in enumerate(v) if a)+'==0)' for v in live)
    clauses.append('('+expr+')')
cpp=Path(__file__).with_name('mak_restricted_filter_agent55.cpp').read_text()
marker='++nonbase;'
assert cpp.count(marker)==1
cpp=cpp.replace(marker,'if('+ '||'.join(clauses)+')return;'+marker)
(work/'filter52.cpp').write_text(cpp)
print('Excluded both rank-27 spans exactly; ambient macro rank 9',cols,flush=True)
