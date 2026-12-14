#!/usr/bin/env python3
"""Independent literal audit of the two-tile strict-five extension.

Reconstructs the base legal words and tight set, joins every compatible
tight pair, checks all merged graph edges, then checks the exact zero-set
potential and a global range bound.  No optimizer or prefiltered list is
used to establish coverage.
"""
import argparse
from base64 import b64decode
from fractions import Fraction
import hashlib
import json
from pathlib import Path
from struct import unpack
from zlib import decompress

MOVES=((0,0),(1,0),(0,1),(2,2))


def pack(state):
    return sum(v<<(2*i) for i,v in enumerate(state))


def edges(shape):
    pos={x:i for i,x in enumerate(shape)}
    return [(i,pos[(x+dx,y+dy)]) for i,(x,y) in enumerate(shape)
            for dx,dy in MOVES if (x+dx,y+dy) in pos]


def legal_masks(left,right,ed):
    incoming=0;outgoing=0
    for r,l in ed:
        if (right>>r)&1 and (left>>l)&1:
            if (incoming>>l)&1 or (outgoing>>r)&1:
                return False
            incoming|=1<<l;outgoing|=1<<r
    return True


def decode(word,n):
    return tuple((word>>(2*i))&3 for i in range(n))


def audit(base_path,extension_path,report_path):
    base=json.loads(base_path.read_text())
    ext=json.loads(extension_path.read_text())
    P=[(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
       (1,-1),(1,0),(1,1),(2,0),(2,1)]
    assert list(map(tuple,base['shape']))==P
    assert (base['scale'],base['factor'],base['local_allowance'])==(100000000,5,0)
    L=base['scale'];pos={p:i for i,p in enumerate(P)}
    base_faces=[]
    for item in base['potential_faces']:
        dx,dy=item['shift']
        face=[p for p in P if (p[0]+dx,p[1]+dy) in pos]
        lo=[pos[p] for p in face]
        hi=[pos[(p[0]+dx,p[1]+dy)] for p in face]
        assert lo==item['lower_indices'] and hi==item['upper_indices']
        raw=decompress(b64decode(item['signed_int32_zlib_base64']))
        assert len(raw)==4*4**len(face)
        table=unpack('<'+'i'*(len(raw)//4),raw)
        base_faces.append((lo,hi,table))
    ed=edges(P);assert len(ed)==25
    tight=[];legal_count=0
    for left in range(1<<len(P)):
        for right in range(1<<len(P)):
            if not legal_masks(left,right,ed):
                continue
            s=tuple(((left>>i)&1)+2*((right>>i)&1) for i in range(len(P)))
            v=s[pos[(0,0)]];q=(v&1)+(v>>1)-1
            B=L*(int(v==3)-5*q)
            for lo,hi,table in base_faces:
                B-=table[pack(s[i] for i in lo)]-table[pack(s[i] for i in hi)]
            assert B>=0,(left,right,B)
            legal_count+=1
            if B==0:tight.append(s)
    assert legal_count==109536 and len(tight)==869

    origins=[(0,0),(1,0)]
    assert list(map(tuple,ext['origins']))==origins
    shape=sorted(set(P)|{(x+1,y) for x,y in P})
    assert shape==list(map(tuple,ext['shape'])) and len(shape)==13
    bigpos={p:i for i,p in enumerate(shape)}
    indices=[[bigpos[(x+dx,y+dy)] for x,y in P] for dx,dy in origins]
    common=sorted(set(indices[0])&set(indices[1]))
    overlap=[[I.index(j) for j in common] for I in indices]
    buckets={}
    for s in tight:
        key=tuple(s[i] for i in overlap[1])
        buckets.setdefault(key,[]).append(s)
    big_edges=edges(shape);joined=set();compatible=0
    for a in tight:
        key=tuple(a[i] for i in overlap[0])
        for b in buckets.get(key,[]):
            compatible+=1
            s=[-1]*len(shape)
            for I,t in zip(indices,(a,b)):
                for j,v in zip(I,t):
                    assert s[j] in (-1,v)
                    s[j]=v
            assert all(v>=0 for v in s)
            left=sum((v&1)<<i for i,v in enumerate(s))
            right=sum((v>>1)<<i for i,v in enumerate(s))
            if legal_masks(left,right,big_edges):joined.add(pack(s))
    assert len(joined)==1000
    assert set(ext['words'])==joined and len(ext['words'])==len(joined)

    faces=[];ranges=[]
    potential=ext['potentials']
    assert all(type(v) is int for v in potential)
    for face,mapping in zip(ext['faces'],ext['maps']):
        shift,lo,hi=face;dx,dy=shift
        domain=[p for p in shape if (p[0]+dx,p[1]+dy) in bigpos]
        assert lo==[bigpos[p] for p in domain]
        assert hi==[bigpos[(p[0]+dx,p[1]+dy)] for p in domain]
        m={int(k):v for k,v in mapping.items()}
        assert all(0<=k<4**len(lo) and 0<=v<len(potential) for k,v in m.items())
        values=[0]+[potential[i] for i in m.values()]
        ranges.append(max(values)-min(values))
        faces.append((lo,hi,m))
    assert len(faces)==3
    H=1+sum(ranges)
    assert H==ext['H']==26 and ranges==[9,8,8]
    max_reward=None
    for word in joined:
        s=decode(word,len(shape));v=s[bigpos[(0,0)]]
        R=(v&1)+(v>>1)-1
        for lo,hi,m in faces:
            a,b=pack(s[i] for i in lo),pack(s[i] for i in hi)
            R+=(potential[m[a]] if a in m else 0)-(potential[m[b]] if b in m else 0)
        assert R<=0,(word,R)
        max_reward=R if max_reward is None else max(max_reward,R)
    factor=5+Fraction(1,2*L*H)
    report={'status':'PASS','base_legal_words':legal_count,'base_tight_words':len(tight),
            'compatible_pairs':compatible,'joined_legal_words':len(joined),
            'merged_sites':len(shape),'merged_edges':len(big_edges),'ranges':ranges,
            'H':H,'maximum_zero_set_reward':max_reward,
            'uniform_factor':str(factor),'integer_consequence':'r_a>=5delta+1 for delta>0',
            'base_sha256':hashlib.sha256(base_path.read_bytes()).hexdigest(),
            'extension_sha256':hashlib.sha256(extension_path.read_bytes()).hexdigest()}
    report_path.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('base',type=Path)
    ap.add_argument('extension',type=Path)
    ap.add_argument('--report',type=Path,required=True)
    args=ap.parse_args();audit(args.base,args.extension,args.report)
