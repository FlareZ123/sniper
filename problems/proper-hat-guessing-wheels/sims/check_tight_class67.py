#!/usr/bin/env python3
"""Replay tight word criteria and literal new phase-class bridges."""
from tight_word67 import kind,word
from tight_class67 import class_kind,bridge
from sharp_pair_rounding67 import selected_templates,cols,complement,conjugate

# Exact restricted word examples, including both parities.
for s,w,d,D in [(48,128,72,77),(60,160,90,96),(60,144,100,103),(150,360,250,257)]:
    assert kind(s,w,d,D)=='even_merge'
    assert word(s,w,d,D) is not None
    print('PASS tight merged word',s,w,d,D,flush=True)
for s,w,d,D in [(20,50,32,34),(15,36,25,26),(35,98,50,55)]:
    assert kind(s,w,d,D) is None
    print('PASS restricted period obstruction',s,w,d,D,flush=True)

# Transpose once, not once per row; the check is still literal and exact.
for s,w,d,D in [(54,144,81,87),(140,350,224,234),(70,175,112,117),(130,373,181,200),(154,425,223,242),(340,827,559,578)]:
    q=4*s;t=q-1-d
    F,O=selected_templates(q,[w,D])
    cert=class_kind(s,w,d,D);assert cert is not None
    A,p=bridge(s,w,d,D,F,O,False)
    assert all(v.bit_count()==t and not v>>i&1 for i,v in enumerate(A))
    assert all(v.bit_count()==t for v in cols(A))
    Bc=cols(complement(A))
    assert max((x&y).bit_count() for x in F[w] for y in Bc)<=s
    DD=conjugate(F[D],p)
    assert max((x&y).bit_count() for x in A for y in DD)<=s
    print('PASS literal phase-class bridge',s,w,d,D,cert,flush=True)
