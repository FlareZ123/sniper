"""All balanced order-20 cut-two caps, without any restriction on other cuts."""
from __future__ import annotations
from itertools import combinations
from pathlib import Path
import json,time
import lowcut19 as q
from cap20_cut2_unbalanced import cross_exact
OUT_DIR=Path(__file__).resolve().parent

def run():
    start=time.time();counts={};exact=[];fail=[]
    for k in (2,4,6):
        roots=list(q.rooted_missing(10,k,2));free=list(q.free_missing(10,2))
        count=0;bad=0;best=None
        for R,rd in roots:
            er=[e for e in combinations(range(10),2) if e not in R]
            for A,ad in free:
                ea=[(u+10,v+10) for u,v in combinations(range(10),2) if (u,v) not in A]
                for X in q.cross_graphs(rd,ad):
                    E=er+ea+[(u,v+10) for u,v in X]
                    L=q.graph_check(20,k,0,E)
                    if not q.connected(20,E):bad+=1;continue
                    gap=q.target(20,k)-q.j0_upper(20,k,0,E,L)
                    if gap<=0:
                        value,j0=cross_exact(20,E);margin=q.target(20,k)-value
                        record=dict(k=k,J0=str(j0),Jcross=str(value),margin=str(margin),edges=E)
                        exact.append(record)
                        if margin<=0:fail.append(record)
                    if best is None or gap<best:best=gap
                    count+=1
        counts[str(k)]=dict(connected=count,disconnected=bad,rooted_shapes=len(roots),free_shapes=len(free),minimum_J0_gap=str(best))
        print('DONE20_BALANCED2',k,counts[str(k)],flush=True)
    out=dict(complete=True,scope='All order20 cuts of size2 with shores10 and10; no other-cut restriction',counts=counts,cross_certificates=exact,failures=fail,seconds=time.time()-start)
    (OUT_DIR/'cap20_cut2_balanced_results.json').write_text(json.dumps(out,indent=2)+'\n')
    assert not fail,fail
    print('PASS20_BALANCED2',sum(v['connected'] for v in counts.values()),'seconds',time.time()-start,flush=True)

if __name__=='__main__':run()
