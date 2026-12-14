#!/usr/bin/env python3
"""Exact signed-offset base closures for negative chain saturation."""
import argparse,hashlib,json
from collections import deque
from pathlib import Path

def legal(w,S):
    A=[i for i,c in enumerate(w)if c&1];D=[i for i,c in enumerate(w)if c&2]
    E=[(a,d)for a in A for d in D if a-d in S]
    return all(sum(x==a for x,d in E)<=1 for a in A)and all(sum(y==d for a,y in E)<=1 for d in D)

def generate_case(r,u):
    S=tuple(sorted({0,*[3**j for j in range(r)],u}));W=max(S)-min(S)
    seen={(3,)};q=deque([(3,)])
    while q:
        w=q.popleft();assert not legal(w+(3,),S)
        for c in(1,2):
            if not legal(w+(c,),S):continue
            nxt=(w+(c,))[-W:]
            if nxt not in seen:seen.add(nxt);q.append(nxt)
    return {'r':r,'extra':u,'offsets':list(S),'width':W,'states':[list(w)for w in sorted(seen)]}

def verify(obj):
    cases=[(1,-1)]+[(2,-v)for v in(1,2,3,4,5,7)]
    assert obj['version']==1 and [(x['r'],x['extra'])for x in obj['cases']]==cases
    reports=[]
    for x in obj['cases']:
        S=tuple(x['offsets']);W=x['width'];r=x['r'];u=x['extra']
        assert S==tuple(sorted({0,*[3**j for j in range(r)],u})) and W==max(S)-min(S)
        states={tuple(w)for w in x['states']};assert len(states)==len(x['states']) and (3,)in states
        edges=0
        for w in states:
            assert 1<=len(w)<=W and w[0]in(1,2,3) and all(c in(1,2)for c in w[1:])
            assert legal(w,S) and not legal(w+(3,),S)
            for c in(1,2):
                if legal(w+(c,),S):assert (w+(c,))[-W:]in states;edges+=1
        reports.append({'r':r,'extra':u,'states':len(states),'binary_transitions':edges,'terminal_states':0})
    # These are genuine finite-word exceptions; do not silently exclude them.
    assert legal((3,2,1,3),(0,1,-2))
    for u in(-6,-8):assert legal(tuple(map(int,'3212211213')),(0,1,3,u))
    return {'status':'PASS','cases':reports,'total_states':sum(x['states']for x in reports),
            'total_binary_transitions':sum(x['binary_transitions']for x in reports),
            'finite_word_exceptions':{'r1':[-2],'r2':[-6,-8]}}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');ap.add_argument('--certificate',type=Path,
        default=Path(__file__).with_name('negative_chain_saturation113_base.json'));args=ap.parse_args()
    if args.generate:
        obj={'version':1,'cases':[generate_case(1,-1)]+[generate_case(2,-v)for v in(1,2,3,4,5,7)]}
        args.certificate.write_text(json.dumps(obj,separators=(',',':'))+'\n')
    raw=args.certificate.read_bytes();report=verify(json.loads(raw));report['certificate_sha256']=hashlib.sha256(raw).hexdigest()
    Path(__file__).with_name('negative_chain_saturation113_checks.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
