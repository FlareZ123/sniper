#!/usr/bin/env python3
"""Reconstruct the exact frozen coefficient arrays and optional warm hints.
The recipe is compressed by deterministic integer-kernel and exact LLL row
indices. SHA-256 checks ensure the output matches the actual replayed arrays.
The independent verifier, not the generator, establishes the proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import hashlib,json
from gen13_91 import matrix,kernel,reduce_at
@lru_cache(None)
def basis(b,h,m,u,v,w):
    mons,M=matrix((h,m,u,v,w),b);B=kernel(M,len(mons));assert B is not None
    return mons,B
@lru_cache(None)
def rows(b,h,m,u,v,w,S):
    mons,B=basis(b,h,m,u,v,w);out=[]
    for z in reduce_at(B,mons,b,S):
        H=[[0]*(max(i for i,jj in mons if jj==j)+1) for j in range(max(j for i,j in mons)+1)]
        for (i,j),c in zip(mons,z):H[j][i]=c
        out.append({'hs':[h,m,u,v],'H':H})
    return out

def main():
    recipe=json.loads(Path('q13_recipe91.json').read_text());rr=[]
    for rec in recipe['rows']:
        b,h,m,u,v,w=rec['plan'];rr.append(rows(F(b),h,m,u,v,F(w),rec['scale'])[rec['row']])
    cert={'cutoff_bits':recipe['cutoff_bits'],'denominator':recipe['denominator'],'intervals':[]}
    for z in recipe['intervals']:
        cert['intervals'].append({'lo':z['lo'],'hi':z['hi'],'rows':[rr[i] for i in z['rows']],'p':z['p'],'deg':z['deg']})
    raw=(json.dumps(cert,separators=(',',':'))+'\n').encode();assert hashlib.sha256(raw).hexdigest()==recipe['certificate_sha256'];Path('q13_cubic91.json').write_bytes(raw)
    warm=[str(len(recipe['warm']))]
    for i in recipe['warm']:
        z=rr[i];warm.append(' '.join(map(str,z['hs']+[len(z['H'])])))
        for r in z['H']:warm.append(' '.join(map(str,[len(r)]+r)))
    raw=('\n'.join(warm)+'\n').encode();assert hashlib.sha256(raw).hexdigest()==recipe['warm_sha256'];Path('warm13.txt').write_bytes(raw)
    print('RECONSTRUCTED',len(rr),len(cert['intervals']),len(recipe['warm']),flush=True)
if __name__=='__main__':main()
