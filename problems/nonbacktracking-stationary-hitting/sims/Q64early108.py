#!/usr/bin/env python3
"""Replay nine exact early m=64 exclusions, selected by induced W adjacency."""
from Q63gate108 import *
EDGES=[(),((4,6),(6,8)),((4,6),(7,8)),((2,4),(6,8)),((2,4),(4,6),(7,8)),((2,4),(5,6),(6,8)),((2,4),(5,6),(7,8)),((0,8),(2,4),(6,9)),((0,8),(2,4),(5,6),(6,9))]
def main(rows):
    m=64;S,PP,VP=data((1,)*5,m);seen=set();st=Counter();unresolved=[]
    for m0,g,c,reason in rows:
        if m0!=m:continue
        e=tuple((x,y) for x in range(10) for y in g[x] if x<y)
        if e not in EDGES:continue
        seen.add(e)
        tag,cert,cuts=find_mask_relax(m,g,S)
        if tag in ('cert','entrywise'):st['mask_'+tag]+=1;continue
        ms,stat=discrete(m,g,S,cuts,limit=500000)
        if ms is None:unresolved.append([e,None]);continue
        if not ms:st['empty']+=1;continue
        autos=list(automorphisms(g));ms=sorted({canonical(a,autos) for a in ms})
        for ns in ms:
            lp=make_full(m,g,ns,S,PP,VP)
            if lp is None:st['local']+=1;continue
            r=lp.solve()
            if r.status==2 and lp.farkas():st['harmonic_cert']+=1;continue
            lp,xp,ei=gram_system(m,g,ns,S,PP,VP)
            if lp is None:st['gram_local']+=1;continue
            r=lp.solve()
            if r.status==2 and lp.farkas():st['gram_cert']+=1;continue
            ok,why=integer_gate(equalities(lp,len(xp)))
            if ok:st['integer_'+why]+=1;continue
            unresolved.append([e,ns])
    print('m=64 early',dict(st),'graphs',len(seen),'unresolved',unresolved)
    assert seen==set(EDGES) and not unresolved
if __name__=='__main__':
    import sys
    main(json.load(open(sys.argv[1])))
