"""Exact replay of the rich-collision seven-fraction frontier."""
import argparse
from collections import Counter
import sympy as sp
from seven_fraction_algebra_agent7 import geom,classify
from seven_fraction_support_agent7 import check

REPS=[6,8,9,11,12,13,15,16,17,18,20,21,24,26,27,29,33,35,41]
def mirror(n,m,E,mask):
    lookup={frozenset((a,b)):v for (a,b,_),v in zip(E,mask)}
    def rev(a):return n-1-a[0],m-1-a[1]
    return tuple(lookup[frozenset((rev(a),rev(b)))] for a,b,_ in E)
def main():
    p=argparse.ArgumentParser();p.add_argument('--index',type=int);a=p.parse_args()
    _,_,E,M=geom(2,5)
    assert Counter(map(sum,M))=={0:1,1:10,2:20,3:10,4:1}
    _,_,E34,M34=geom(3,4)
    assert Counter(map(sum,M34))=={0:1,1:18,2:72,3:76,4:27,5:13,6:4,8:1}
    assert len({min(x,mirror(2,5,E,x)) for x in M})==26
    assert len({min(x,mirror(3,4,E34,x)) for x in M34})==116
    assert {M[i] for i in REPS}|{mirror(2,5,E,M[i]) for i in REPS}=={x for x in M if sum(x)>=2}
    assert len(REPS)==len({min(M[i],mirror(2,5,E,M[i])) for i in REPS})
    ids=REPS if a.index is None else [a.index]
    nodes=leaves=tuples=0
    print('SymPy',sp.__version__,flush=True)
    for i in ids:
        r=classify(2,5,i);assert not r['unknown'],r
        for h,v in r['candidates']:
            ok,_=check(2,5,i,h,v);assert not ok,(i,h,v)
        nodes+=r['stats']['nodes'];leaves+=r['leaves'];tuples+=len(r['candidates'])
        print('PASS',i,'nodes',r['stats']['nodes'],'leaves',r['leaves'],'tuples',len(r['candidates']),flush=True)
    if a.index is None:assert (nodes,leaves,tuples)==(12093,62,11),(nodes,leaves,tuples)
    print('PASS',len(ids),'representatives',nodes,'nodes',leaves,'leaves',tuples,'tuples',flush=True)
if __name__=='__main__':main()
