#!/usr/bin/env python3
"""Independent literal-graph audit of the four-label clean-word theorem.

No solver and no import from the certificate generator. A state remembers the
last nine symbols, the last position modulo three, and whether a previous
symbol violated the proposed substitution. The reachable set is closed under
both binary extensions. Any legal terminal 3 must have zero phase and no old
violation. Integer membership and literal degree counts are the only checks.
"""
import json
from collections import deque
from pathlib import Path

S=(0,1,3,9)

def matching(word):
    left=[i for i,c in enumerate(word) if c in (1,3)]
    right=[i for i,c in enumerate(word) if c in (2,3)]
    edges=[(a,b) for a in left for b in right if a-b in S]
    return (all(sum(a==x for a,b in edges)<=1 for x in left)
            and all(sum(b==y for a,b in edges)<=1 for y in right))

def next_state(state,c):
    word,phase,bad=state
    new_phase=(phase+1)%3
    new_bad=bad or (new_phase==1 and c!=2) or (new_phase==2 and c!=1)
    return ((word+(c,))[-9:],new_phase,int(new_bad))

def generate():
    start=((3,),0,0)
    seen={start};queue=deque([start]);transitions=0;terminals=[]
    while queue:
        state=queue.popleft();word,phase,bad=state
        assert matching(word)
        if matching(word+(3,)):
            assert phase==2 and not bad
            terminals.append(state)
        for c in (1,2):
            if not matching(word+(c,)):continue
            transitions+=1
            nxt=next_state(state,c)
            if nxt not in seen:
                seen.add(nxt);queue.append(nxt)
    return {'version':1,'offsets':list(S),'width':9,
            'states':[[list(w),p,b] for w,p,b in sorted(seen)],
            'transition_count':transitions,'terminal_count':len(terminals)}

def verify(obj):
    assert obj['version']==1 and obj['offsets']==list(S) and obj['width']==9
    states={(tuple(w),p,b) for w,p,b in obj['states']}
    assert len(states)==len(obj['states']) and ((3,),0,0) in states
    edges=ends=0
    for state in states:
        w,p,b=state
        assert 1<=len(w)<=9 and p in range(3) and b in range(2)
        assert all(c in (1,2,3) for c in w) and w.count(3)<=1
        assert 3 not in w or w[0]==3
        assert matching(w)
        for c in (1,2,3):
            if not matching(w+(c,)):continue
            if c==3:
                assert p==2 and b==0
                ends+=1
            else:
                assert next_state(state,c) in states
                edges+=1
    assert obj['transition_count']==edges and obj['terminal_count']==ends
    return {'states':len(states),'binary_transitions':edges,
            'terminal_states':ends,'claim':'every clean word is sigma(v)3',
            'status':'PASS'}

def cyclic_matching(word,offsets):
    n=len(word)
    A={i for i,c in enumerate(word) if c in (1,3)}
    D={i for i,c in enumerate(word) if c in (2,3)}
    return (all(sum((a-s)%n in D for s in offsets)<=1 for a in A)
            and all(sum((d+s)%n in A for s in offsets)<=1 for d in D))

def base_word(a,b):
    return (3,2,1)+(2,2,1)*a+(2,2,1,1)*(b+1)+(2,1)

def substitution(word):
    return tuple(c for x in word for c in (x,2,1))

def construction_checks():
    # Representative endpoints of the elementary construction; the proof is
    # the explicit run grammar, not this finite list.
    checked=0
    for a,b in [(0,0),(1,0),(0,1),(2,0),(1,1),(0,2),(4,3)]:
        w=base_word(a,b)
        assert len(w)==9+3*a+4*b and w.count(3)==1
        for r in range(2,7):
            offsets=(0,)+tuple(3**i for i in range(r))
            assert cyclic_matching(w,offsets)
            checked+=1
            w=substitution(w)
    # Concatenation has no new edges across the anchor boundaries.
    w=base_word(0,0)+base_word(1,1)+base_word(0,1)
    assert cyclic_matching(w,(0,1,3)) and w.count(3)==3
    return checked+1

if __name__=='__main__':
    path=Path(__file__).with_name('sigma113_independent_certificate.json')
    obj=generate();path.write_text(json.dumps(obj,separators=(',',':'))+'\n')
    report=verify(json.loads(path.read_text()))
    report['construction_checks']=construction_checks()
    Path(__file__).with_name('sigma113_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report))
