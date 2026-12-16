#!/usr/bin/env python3
"""Exact restricted no-period-two base for the five-type later-band theorem.
Uses the pinned, independently reviewed Agent14 verifier with only literal
changes to the target, initial minimum, and additional positive cyclic words.
"""
from pathlib import Path
import hashlib

base = Path(__file__).with_name('verify_through_k7_agent14.py')
b = base.read_bytes()
assert hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest() == 'ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6'
s = b.decode()

def replace_once(old,new):
    global s
    assert s.count(old)==1, old
    s=s.replace(old,new)

replace_once('    if k <= 2:', '    if k == 5: return Q(6637,5610)\n    if k <= 2:')
replace_once('for a in range(2,bmax):','for a in range(3,bmax):')
d={'__name__':'__not_main__'}
exec(compile(s,str(base),'exec'),d)
# Agent27's two prior one-hole words, and a new full cyclic certificate.
d['HOLES'] += [(((3,1),(4,2),(5,1)), 'RABBCABBAC'),
               (((3,2),(4,1),(7,1)), 'RAABAACAABAA')]
d['FULL'] += [(((3,1),(5,1),(8,4),(10,1)), 'ACDABCACCABC')]
d['verify'](5)
