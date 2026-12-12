#!/usr/bin/env python3
"""Generate and/or exactly replay Agent107's complete (n,r,q)=(23,12,9) cover.
Requires golden_mark_family_v2107.py. Replay uses only Python stdlib.
"""
import argparse, json, pathlib
from collections import Counter
import golden_mark_family_v2107 as F

def cases():
    # Low edge ranges previously certified (all labelled exterior count vectors).
    for e in range(2):
        for lo,hi in [(0,6),(7,7)]:
            yield dict(r=12,q=9,d=2,edges=e,lo=lo,hi=hi)
    # Higher ranges use mark symmetry a<=b; both degrees <=8 since omega(H-K)=9.
    for e in range(2):
        for a in range(9):
            for b in range(a,9):
                if a+b<8:continue
                common=dict(r=12,q=9,d=2,edges=e,lo=a+b,hi=a+b,degrees=[a,b])
                cs=[c for c in F.exterior_types(9,2,a+b,a+b,e) if [F.mB(c,1),F.mB(c,2)]==[a,b]]
                if not cs:continue
                # The single hard numerical branch is partitioned by exact type.
                if (e,a,b)==(0,7,8):
                    for c in cs:yield dict(common,counts=list(c))
                else:yield common

def key(rec):
    return tuple(rec[k] for k in ('r','q','d','edges','lo','hi'))+tuple(rec.get('degrees',[]))+tuple(rec.get('counts',[]))

def selected(c):
    cs=list(F.exterior_types(c['q'],c['d'],c['lo'],c['hi'],c['edges']))
    if 'degrees' in c:cs=[t for t in cs if [F.mB(t,1<<j) for j in range(c['d'])]==c['degrees']]
    if 'counts' in c:cs=[t for t in cs if list(t)==c['counts']]
    return cs

def check_cover(want):
    # Directly enumerate all possible exterior count vectors, modulo swapping the marks.
    for e in range(2):
        alltypes=set(F.exterior_types(9,2,0,18,e))
        covered=set()
        for c in want:
            if c['edges']!=e:continue
            for t in selected(c):
                assert t in alltypes
                covered.add(t);covered.add((t[0],t[2],t[1],t[3]))
        assert covered==alltypes,(e,len(covered),len(alltypes),alltypes-covered)
        print('Exterior type coverage',e,len(alltypes),flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('--check',nargs='*');p.add_argument('--generate',type=pathlib.Path);p.add_argument('--timeout',type=int,default=120);a=p.parse_args()
    want=list(cases());check_cover(want);wanted={key(c):c for c in want};assert len(wanted)==len(want)
    files=[]
    if a.generate:
        F.load_solver();a.generate.mkdir(parents=True,exist_ok=True)
        for i,c in enumerate(want):
            fn=a.generate/f'case{i:03d}.json';files.append(fn)
            if fn.exists():
                try:
                    old=json.loads(fn.read_text());assert key(old)==key(c) and F.verify_record(old);continue
                except (AssertionError,ValueError,KeyError):pass
            cs=selected(c);assert cs
            M,idx,L,U,nt,nf,ns=F.build_family(c['r'],c['q'],c['d'],c['lo'],c['hi'],c['edges'],types=cs)
            out=F.project_model(M,idx,L,U,c['r'],12,a.timeout,False)
            rec=dict(c,types=nt,full=nf,sub=ns,**out);fn.write_text(json.dumps(rec));assert F.verify_record(rec),c
            print('Generated',i,c,len(rec['trace']),flush=True)
    elif a.check is not None:files=a.check
    else:p.error('use --check FILE... or --generate DIR')
    done=set();nb=0;ends=Counter()
    for fn in files:
        rec=json.loads(pathlib.Path(fn).read_text());k=key(rec)
        if k not in wanted:continue
        assert k not in done and F.verify_record(rec),fn
        done.add(k);nb+=len(rec['trace']);ends[rec['status']]+=1
    assert done==set(wanted),(set(wanted)-done)
    print('EXACT COMPLETE q9',len(done),'branches',nb,'bounds',dict(ends),flush=True)
if __name__=='__main__':main()
