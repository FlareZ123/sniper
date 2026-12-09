#!/usr/bin/env python3
"""Regenerate ONLY degree-four residual coverage from the existing exact A4 screen.
The closed S<=3 cases are not run. New SAT work uses the remaining S=4 roots."""
from pathlib import Path
import sys,json,subprocess
from collections import Counter
from fractions import Fraction as F
here=Path(__file__).resolve().parent
old=here.parent/'rank5_multi_agent4';sys.path.insert(0,str(old))
import multi_rank5_agent4 as a
import multi_dual as d
def main():
    source=here/'m2.txt'
    with source.open('w') as f:subprocess.run([str(old/'enumerate'),'2','7'],stdout=f,check=True)
    stats=Counter();bad=[]
    for line in source.open():
        w=line.split();k=w.index('0');ids=list(map(int,w[:k]));rank1mask,q1=map(int,w[k+1:k+3])
        base=[a.decode(i) for i in ids];types=[(v.count('a'),v.count('b')) for v in base]
        if any(n>1 for (i,b),n in Counter(types).items() if 1<=i<=2):continue
        stats['bases']+=1
        rows=a.automaton(tuple(v for v in base if v.count('b')==1));y=a.certify(rows,F(2,3))
        gap=1-F(1,3)/y;assert gap>0
        if 1-F(a.g(4,4))/(3**4*F(3,2)**4)<gap:
            stats['cutoff']+=1;continue
        B=a.g(4,4)-sum(a.cost(i,4,4-b) for i,b in types)-1
        if B<0:raise RuntimeError(('base score violation',ids,B))
        classes=[]
        for i,cap,n,*masks in (list(map(int,u.split(':'))) for u in w[k+3:]):classes.append((i,cap,n,tuple(masks)))
        cls=a.compact(classes,rank1mask,q1,2,4,4,2)
        U=a.direct(cls,4,4)
        if U<=B:stats['direct']+=1;continue
        passed=False
        for x in a.XS:
            y=a.certify(rows,x);ok,u,_=a.exact_dual(cls,4,4,types,x,y,B)
            if ok:passed=True;break
        if passed:stats['pressure']+=1;continue
        bad.append([ids,4,4,B,U]);stats['screen_residual']+=1
    assert stats['bases']==4500
    assert stats['bases']==sum(stats[k] for k in ('cutoff','direct','pressure','screen_residual'))
    print('FIRST SCREEN',dict(stats),flush=True)
    pro=subprocess.Popen([str(old/'multi_graph')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    roots=[]
    for k,(ids,j,s,B,U) in enumerate(bad):
        status,ub,_=d.solve(pro,2,4,4,2,B,ids)
        stats['second_'+status]+=1
        if status=='witness':raise RuntimeError(('possible witness',ids,B))
        if status=='unresolved':roots.append([ids,B,str(ub)])
        elif status not in ('collision','color','dual'):raise RuntimeError(status)
        if k%100==0:print('GRAPH',k,len(bad),'roots',len(roots),flush=True)
    pro.stdin.close();assert pro.wait()==0
    assert len(bad)==sum(stats['second_'+s] for s in ('collision','color','dual','unresolved'))
    print('DONE',dict(stats),'ROOTS',len(roots),'prior reported 396',flush=True)
    (here/'roots_s4.json').write_text(json.dumps({'stats':dict(stats),'roots':roots},sort_keys=True))
if __name__=='__main__':main()
