#!/usr/bin/env python3
"""Independent exact verifier/packer for the safe-prime coverage chain.

Usage: python verify_safe_chain.py pack search.tsv certificate.b64
       python verify_safe_chain.py verify certificate.b64
Only trial division, exact modular exponentiation, gcd, and integer arithmetic
are used for primality. No probabilistic primality test is called.
"""
import argparse
import base64
import hashlib
import math
import struct
import textwrap
import zlib
from pathlib import Path

START = 1_999_998_383
RECORD = struct.Struct('<HIBB')


def prime_trial(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    return all(n % d for d in range(3, math.isqrt(n)+1, 2))


def seeds():
    ans = []
    for k in range(4, 32):
        n = (1 << k) + 1
        while not prime_trial(n): n += 2
        ans.append(n)
    q = (START-1)//2
    if not (prime_trial(q) and prime_trial(START)): raise ValueError('bad initial pair')
    return ans + [q, START]


def next_hi(p):
    return 6*((p+1)//4+1)-5


def certify(n, r, a):
    # r has been certified earlier. The Pocklington large-prime criterion.
    if not (n > 2 and r*r > n and (n-1) % r == 0 and 1 < a < n):
        raise ValueError(f'bad certificate shape for {n}')
    if pow(a,n-1,n) != 1 or math.gcd(pow(a,(n-1)//r,n)-1,n) != 1:
        raise ValueError(f'failed modular witness for {n}')


def pack(source, target):
    known = seeds()
    rows = Path(source).read_text().splitlines()
    if rows[:28] != [f'S\t{r}' for r in known[:28]] or rows[28] != f'P\t{START}':
        raise ValueError('seed mismatch')
    prev = START
    raw = bytearray()
    for row in rows[29:]:
        tag,p,r,a,b=row.split('\t')
        if tag != 'C': raise ValueError('unknown row')
        p,r,a,b = map(int,(p,r,a,b))
        q = (p-1)//2
        assert (p-3) % (4*r) == 0 and prev < p <= next_hi(prev)
        off = (next_hi(prev)-3)//(4*r) - (p-3)//(4*r)
        raw += RECORD.pack(known.index(r),off,a,b)
        known.extend([q,p])
        prev=p
    enc=base64.b64encode(zlib.compress(raw,9)).decode('ascii')
    Path(target).write_text('\n'.join(textwrap.wrap(enc,76))+'\n')
    print(f'packed {len(raw)//RECORD.size} steps; {len(enc)} base64 characters')


def verify(path):
    known=seeds()
    raw=zlib.decompress(base64.b64decode(''.join(Path(path).read_text().split()),validate=True))
    if len(raw)%RECORD.size: raise ValueError('partial record')
    prev=START
    for ix,off,a,b in RECORD.iter_unpack(raw):
        if ix>=len(known): raise ValueError('forward prime reference')
        r=known[ix]
        s=(next_hi(prev)-3)//(4*r)-off
        p=4*r*s+3
        q=(p-1)//2
        if not (s>0 and prev<p<=next_hi(prev)):
            raise ValueError('nonincreasing prime or coverage gap')
        if (p+5+5)//6 > (prev+1)//4+1: raise ValueError('integer interval gap')
        certify(q,r,a)
        certify(p,q,b)
        known.extend([q,p])
        prev=p
    n=(prev+1)//4
    print('PASS: exact large-prime certificates and gap-free interval coverage')
    print('extension steps:',len(raw)//RECORD.size)
    print('initial coverage endpoint:',(START+1)//4)
    print('final endpoint:',n)
    print('endpoint digits:',len(str(n)))
    print('raw certificate SHA-256:',hashlib.sha256(raw).hexdigest())
    return n


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    sub=ap.add_subparsers(dest='cmd',required=True)
    p=sub.add_parser('pack');p.add_argument('source');p.add_argument('target')
    v=sub.add_parser('verify');v.add_argument('path')
    a=ap.parse_args()
    if a.cmd=='pack': pack(a.source,a.target)
    else: verify(a.path)
