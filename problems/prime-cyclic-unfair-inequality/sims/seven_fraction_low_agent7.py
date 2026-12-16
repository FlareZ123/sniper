"""Replay the nine additional low-collision (2,5) exclusions."""
import sympy as sp
from seven_fraction_algebra_agent7 import geom,group,echelon_add,Search,classify,filter_leaf
from seven_fraction_support_agent7 import check
from seven_fraction_frontier_agent7 import mirror

REPS=[1,2,3,14,7]

def close(n,m,idx,unknown):
    A,B,E,M=geom(n,m);s=Search(n,m);s.A=A;s.B=B;s.rows=()
    for (_,_,e),b in zip(E,M[idx]):
        if b:s.rows=echelon_add(s.rows,e)
    Gs=group(n,m,E,M[idx]);s.choices=[s.init_choices(G) for G in Gs]
    for G in unknown:
        gb=s.gb([sp.sympify(p) for p in G]);s.visit(gb,tuple(range(len(Gs))))
    remaining=[];tuples=set()
    for G in s.leaves:
        k,rr=filter_leaf(G,s.vars)
        if k.startswith('UNRESOLVED'):remaining+=rr
        else:tuples.update(rr)
    s.possible.cache_clear();s.factors.cache_clear()
    return remaining,tuples,len(s.leaves),dict(s.stats)

def main():
    _,_,E,M=geom(2,5)
    assert {M[i] for i in REPS}|{mirror(2,5,E,M[i]) for i in REPS}=={x for i,x in enumerate(M) if sum(x)==1 and i!=4}
    totals=[0,0,0,0]
    for i in REPS:
        r=classify(2,5,i)
        for h,v in r['candidates']:assert not check(2,5,i,h,v)[0],(i,h,v)
        if r['unknown']:
            unknown,tuples,leaves,stats=close(2,5,i,r['unknown'])
            assert not unknown,unknown
            for h,v in tuples:assert not check(2,5,i,h,v)[0],(i,h,v)
            assert not leaves,(i,leaves)
            print('CLOSED terminal ideals',i,len(r['unknown']),stats,flush=True)
        a=[r['stats']['nodes'],r['leaves'],len(r['candidates']),len(r['unknown'])]
        totals=[x+y for x,y in zip(totals,a)]
        print('PASS',i,a,flush=True)
    assert totals==[23534,349,84,3],totals
    print('PASS nine low-collision masks,',totals,flush=True)
if __name__=='__main__':main()
