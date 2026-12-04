#!/usr/bin/env python3
"""Replay or regenerate the six remaining three-private clutter censuses.

Use --certdir to identify the certificate archive directory. Without --generate
no numerical optimization is used. Completeness is asserted by default; an
unresolved case is never silently counted as an exclusion.
"""
from pathlib import Path
import argparse,json
import order26_three_cardinality_agent17 as A
import order26_three_explicit_agent17 as E
import order26_three_fullcolours_agent17 as F

HARD={(0,11,0,4),(0,11,2,2)}
CLUTTERS=(0,1,2,3,5,6)
EXPECTED={0:136,1:676,2:676,3:676,5:556,6:556}

def replay(k,d,generate=False):
    p=d/f'p3totals_{k}.jsonl'
    if not p.exists():
        assert generate,p
        A.generate_census(k,d)
    n,closed,ts,pending,basecuts=A.verify_census(k,[json.loads(s) for s in p.read_text().splitlines()])
    assert n==EXPECTED[k] and pending==0
    ct={'affine':closed,'restricted':0,'explicit':0,'individual':0};unresolved=[];prior=[]
    for T in ts:
        key=f'{k}_'+'_'.join(map(str,T))
        pc=d/f'p3cutcert_{key}.json'
        if pc.exists():c=json.loads(pc.read_text())
        elif generate and not (k==0 and T in HARD):
            c=A.generate_cut(k,T,basecuts,prior[-160:]);pc.write_text(json.dumps(c))
        else:c=None
        if c and c.get('status')=='EXCLUDED':
            gap=A.verify_cut(k,T,basecuts,c);ct['restricted']+=1
            prior.extend(c['cuts'][-32:]);prior=prior[-160:]
            print('RESTRICTED',k,T,gap,flush=True);continue
        pe=d/f'p3fixedtotalcert_{key}_2.json'
        if pe.exists():e=json.loads(pe.read_text())
        elif generate and not (k==0 and T in HARD):
            e=E.generate(k,T,2)
            if e:pe.write_text(json.dumps(e))
        else:e=None
        if e:
            gap=E.verify(k,T,e);ct['explicit']+=1
            print('EXPLICIT',k,T,gap,flush=True);continue
        if k==0 and T in HARD:
            if F.verify_total(T,d,generate):
                ct['individual']+=1;continue
        unresolved.append(T)
    print('CLUTTER',k,'TOTAL',n,'COUNTS',ct,'OPEN',unresolved,flush=True)
    assert sum(ct.values())+len(unresolved)==n
    assert not unresolved,(k,unresolved)
    return ct

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('clutters',nargs='*',type=int,default=list(CLUTTERS))
    ap.add_argument('--certdir',type=Path,default=Path('.'))
    ap.add_argument('--generate',action='store_true')
    a=ap.parse_args();a.certdir.mkdir(exist_ok=True,parents=True)
    totals={k:replay(k,a.certdir,a.generate) for k in a.clutters}
    print('ALL REQUESTED CLUTTERS CLOSED',totals,flush=True)
