#!/usr/bin/env python3
"""Extension of A86's exact pure two-pivot census: allow retained-order gauge.
Imports pinned TwoSidedPivot86.py and BoundaryRankCensus86.py.
"""
from TwoSidedPivot86 import *
from BoundaryRankCensus86 import evaluate, TEST, broad_ok2, rank

def shifted_ok(tL,tR,cLR,cRL):
    def A(t,endpoint,pivot,y):
        x,X=t[:2] if pure_left(t) else t[2:4]
        r=(pivot>endpoint)+(pivot>y)
        return (0,x,x-X)[r] if endpoint<y else (0,-x,X-x)[r]
    R=[]
    for labels,cs in [('12',cLR),('21',cRL)]:
        rows={}
        for order,C in zip(chambers(2),cs):
            a,c,b1,b2=(order.index(k) for k in ('a','c',labels[0],labels[1]))
            v=C-A(tL,a,b1,b2)-A(tR,c,b2,b1)
            key=(a<c,(b1>a)+(b1>c),(b2>a)+(b2>c))
            assert key not in rows;rows[key]=v
        R.append(rows)
    L,R=R;both=L.keys()&R.keys();assert len(both)==6
    diffs={L[k]-R[k] for k in both}
    if len(diffs)!=1:return False
    g=diffs.pop();rows=dict(L);rows.update({k:v+g for k,v in R.items()})
    assert len(rows)==18
    if not all(rows[s,i,j]+rows[s,0,0]==rows[s,i,0]+rows[s,0,j]
               for s in (False,True) for i in range(3) for j in range(3)):return False
    return g

def main():
    retained=Counter()
    for w,c in TEST:retained[rank(w[1:-1])]+=c
    assert all(v==0 for v in retained.values())
    S=Solver();L=[];R=[];T=[(ZERO,ZERO,e) for e in e_solutions([])]
    for t in product(range(-2,3),repeat=5):
        if pure_left(t) and max(width(table(t)))<=2:L.append(t)
        if pure_right(t) and max(width(table(t)))<=2:R.append(t)
    for t in L:T.extend((t,ZERO,e) for e in e_solutions([table(t)]) if moment2(groups((t,),e)[0],(F(1,3),F(2,3)))==F(7,6))
    for t in R:T.extend((ZERO,t,e) for e in e_solutions([table(t)]) if moment2(groups((t,),e)[0],(F(1,3),F(2,3)))==F(7,6))
    for t,u in product(L,R):T.extend((t,u,e) for e in e_solutions([table(t),table(u)]))
    assert len(T)==186
    before=Counter();count=Counter();gauge=Counter();image=Counter()
    for t,u,e in T:
        k=(bool(t!=ZERO),bool(u!=ZERO));ll=S.solve((t,u),e);rr=S.solve((u,t),e);before[k]+=len(ll)*len(rr)
        for x,y in product(ll,rr):
            g=shifted_ok(t,u,x,y)
            if g is False:continue
            law=(t,u,e,x,y);count[k]+=1;gauge[g]+=1;z=sum(c*evaluate(law,w) for w,c in TEST);image[z]+=1
            if g==0:assert broad_ok2(t,u,e,x,y)
    assert before=={(False,False):25434,(True,True):1736,(True,False):1250,(False,True):1250}
    assert count=={(False,False):210,(True,False):90,(False,True):90,(True,True):72}
    assert gauge=={0:462} and image=={0:346,-2:58,2:58}
    print('retained functional zero; before',before,'after',count,'gauge',gauge,'parity image',image,'PASS')
if __name__=='__main__':main()
