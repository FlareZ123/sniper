"""Rank-two far-profile certificate, classified degree-eleven leafed fan.
Uses A85's rank-two profile compression and A145's full-rank spine bound.
The defect threshold is -3 (a low-defect graph would require d(P)<=-4).
"""
from collections import Counter
import leafed_fan_rankone_spine145 as spine
from rank2_profiles85 import core,cores,profile_graph
from rank2_spine85 import skeleta,cliques

def run():
    spine.A=range(6)
    spine.RANK_CONSTANT=3
    spine.THRESHOLD=-3
    cnt=Counter();seen=set();idx=0;hist=Counter()
    for kind,lens in cores():
        base=core(kind,lens);p,g=profile_graph(base)
        for C in cliques(g,minsize=6):
            idx+=1;hist[len(C)]+=1
            assert len(C) in (6,7)
            assert max(lens)<16
            for K,Fset in skeleta(base,[p[i] for i in C]):
                cnt['spines']+=1
                for H,R in spine.initial_roles(K,Fset,cnt):
                    spine.search(H,R,cnt,seen)
    print('FINAL',idx,dict(hist),dict(cnt),flush=True)
    assert hist=={6:70,7:1}
    assert cnt['spines']==78 and cnt['states']==1363,cnt
    assert cnt['unresolved']==0,cnt

if __name__=='__main__':run()
