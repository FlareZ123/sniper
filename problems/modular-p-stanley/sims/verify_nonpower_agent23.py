#!/usr/bin/env python3
"""Exact literal certificate, independent of the construction/search code."""
import argparse
import hashlib
import json
from pathlib import Path

def verify(w, slow=False):
    p,q,k=(w[x] for x in ('p','q','k'))
    M,N=p**k,q*p**k
    assert N==w['modulus']
    F={int(b):int(v,16) for b,v in w['fibers_hex'].items()}
    assert all(0<=b<q and 0<v<1<<M and v.bit_count()==(p-1)**k for b,v in F.items())
    A=0
    for b,v in F.items():
        while v:
            bit=v&-v; v-=bit
            A |= 1 << (b+q*(bit.bit_length()-1))
    shift=(A&-A).bit_length()-1
    assert shift==w['translation']
    A >>= shift
    mask=(1<<N)-1
    assert A&1 and A<=mask
    n=A.bit_count()
    assert n==w['cardinality']==len(F)*(p-1)**k
    z=n
    while z>1 and z%(p-1)==0:z//=p-1
    assert z>1
    assert hashlib.sha256(A.to_bytes((N+7)//8,'little')).hexdigest()==w['sha256_normalized_bitset']
    for d in range(1,N//2+1):
        R=rot=A
        for _ in range(p-1):
            rot=((rot<<d)|(rot>>(N-d)))&mask
            R&=rot
            if not R: break
        assert not R, ('forbidden modular AP',d)
    E=A
    for d in range(1,(N-1)//(p-2)+1):
        R=A<<d
        for j in range(2,p):
            R&=A<<(j*d)
            if not R: break
        E|=(R|(R>>N))&mask
    assert E==mask,('missing ordered cover',(mask^E).bit_count())
    if slow:
        S={x for x in range(N) if (A>>x)&1}
        for d in range(1,N):
            assert all(not all((x+j*d)%N in S for j in range(1,p)) for x in S)
        E2=set(S)
        for d in range(1,(N-1)//(p-2)+1):
            for x in S:
                if x+(p-2)*d<N and all(x+j*d in S for j in range(1,p-1)):
                    E2.add((x+(p-1)*d)%N)
        assert len(E2)==N
    print(f'PASS p={p} N={N} size={n} translation={shift} slow={slow}')
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('witnesses',type=Path)
    parser.add_argument('--slow',action='store_true')
    args=parser.parse_args()
    for witness in json.loads(args.witnesses.read_text()):verify(witness,args.slow)
