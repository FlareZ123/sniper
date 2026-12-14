#!/usr/bin/env python3
"""Solver-free exact replay of strict factor-five representation and reserved budgets.

The factor-five premise is the separately checked uniform strict local certificate.
The positive-hole premise is A30: a coefficient-two relation precludes h_s=0
at every participating label.
The input is a finite list of target sets, not a census of all occupations.
The optional class-one extra premise is the separate Agent113 chain theorem.
"""
import json
from fractions import Fraction
from pathlib import Path
p=json.loads(Path(__file__).with_name('overlap_strict5_155_certificate.json').read_text())
n=p['order'];reports=[]
assert n==155 and len(p['classes'])==12
for rec in p['classes']:
    S=rec['targets'];assert len(S)==len(set(S))==6
    lower={s:1 for s in S}
    for a,b,c in rec['three_step_witnesses']:
        assert len({a,b,c})==3 and {a,b,c}<=set(S)
        assert (3*b-2*a-c)%n==0
        lower[b]=max(lower[b],3)
    for w in rec['sole_triple_witnesses']:
        a,b=w['a'],w['b'];rhs=w['rhs']
        labels=[a,b]+[s for s,c in rhs]
        assert len(labels)==len(set(labels)) and set(labels)<=set(S)
        assert all(c in (1,2)for s,c in rhs) and sum(c for s,c in rhs)==4
        assert (3*a+b-sum(s*c for s,c in rhs))%n==0
        lower[a]=max(lower[a],5)
    D=[]
    for t in rec['reserved_constraints']:
        a,b,c,d,e,f=t['mass_five_tuple']
        assert len({a,b,c,d,e,f})==6 and set([a,b,c,d,e,f])==set(S)
        assert (2*a+2*b+c-2*d-2*e-f)%n==0
        ds={S.index(s)for s in (a,b,d,e)}
        assert ds==set(t['double_indices']);D.append(ds)
    assert D, 'each class needs a literal coefficient-two relation for the hole premise'
    out=[]
    for cert in rec['certificates']:
        lo=[lower[s]for s in S]
        if cert['extra_root_chain_0139']:
            assert rec['class']==1 and {0,1,3,9}<=set(S)
            lo[S.index(1)]=max(lo[S.index(1)],9)
        assert lo==cert['lower_representations']
        offsets=[int(v in (1,5)) for v in lo]
        assert offsets==cert['coordinate_offsets']
        lam=list(map(Fraction,cert['reserved_weights']))
        mu=list(map(Fraction,cert['coordinate_weights']))
        assert len(lam)==len(D) and len(mu)==6
        assert all(t>=0 for t in lam+mu)
        assert all(mu[i]+sum(t for t,ds in zip(lam,D)if i in ds)==1 for i in range(6))
        T=10*sum(lam)+sum(t*v for t,v in zip(mu,lo))
        assert 2*T-1==Fraction(cert['density_factor'])
        K=2*sum(t*v for t,v in zip(mu,offsets))
        assert K==Fraction(cert['density_offset'])
        cap=int((Fraction(n)-K)//(2*T-1))
        assert cap==cert['max_delta_at_155']
        out.append({'extra_root_chain_0139':cert['extra_root_chain_0139'],'N_coefficient':str(2*T-1),'N_additive':str(K),'max_delta':cap})
    reports.append({'class':rec['class'],'bounds':out})
print(json.dumps({'status':'PASS','classes':len(reports),'reports':reports},indent=2))
