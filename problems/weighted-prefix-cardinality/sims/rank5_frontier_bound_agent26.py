"""Exact uniform lower bound for the thirteen unresolved sparse H5[4] roots."""
from rank5_singleton_dual_agent26 import *
import rank5_singleton_dual_agent26 as dual
from rank5_candidate_pressure_agent26 import pool_automaton

FRONTIER=[([3,34,72,80,96],253),([3,34,65,72,80],253),([3,65,66,68,72,80],239),([3,65,68,72,80],266),([3,65,66,72,80],266),([3,65,72,80],293),([3,66,68,80],293),([3,65,66,68,80],266),([3,65,68,80],293),([3,65,66,80],293),([3,65,66,68,72],266),([3,65,68,72],293),([3,65,66,72],293)]

def check(exe):
    dual.SPARSE=True;pro=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1);worst=0
    for ids,B in FRONTIER:
        case=(ids,5,4,B);ok,bound,k,num,info=dual.solve(case,pro)
        if ok:continue
        R,E,r,L=info;base=list(map(decode,ids));scale=10**9
        for h in (2,3,4):
            pool=tuple(sorted(w for w in base+R.words if w.count('b')<=h));rows=pool_automaton(pool,h,cap=10000)
            if rows is None:continue
            for x in [F(2,3),F(3,5),F(7,10),F(3,4),F(4,5),F(17,20),F(1,2)]:
                y=certify(rows,x);budget=1-sum(x**w.count('a')*y**w.count('b') for w in base)
                R.add([int(scale*x**a*y**t) for a,t in R.types],int(scale*budget),'pool')
            r,bound,L=R.lp();assert bound is not None
        assert bound<B+10,(ids,B,bound)
        gap=max(0,bound.numerator//bound.denominator-B);worst=max(worst,gap)
        print(ids,'B',B,'exact bound',bound,'negative tail bound',gap,flush=True)
    pro.stdin.close();assert pro.wait()==0;assert worst==9
    print('All 13 root bounds PASS: H5[4]>=-9',flush=True)
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5');subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_name('rank5_singleton_graph_agent26.cpp')),'-o',exe],check=True);check(exe)
