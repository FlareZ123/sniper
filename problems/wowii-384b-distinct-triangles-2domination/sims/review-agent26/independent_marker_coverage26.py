#!/usr/bin/env python3
"""Independent bounded coverage audit for WOWII384b marker simplification.

This verifies the exact compact partition and theorem predicates, not the
upstream integer certificates or the graph-theoretic lemmas themselves.
"""
from pathlib import Path
from itertools import product
from math import comb, ceil
from collections import Counter
import argparse, base64, gzip, hashlib, importlib.util, re, json

HERE = Path(__file__).resolve().parent
PINS = {2:'1c95422fc79e4c44f1b25cb584dd38ed021325d5',
        3:'c0b91ccb66f0d9d508b3f069405e3ca3c164164f'}
VERIFY_PIN = '2df7e5a924ac95660ee5f5ad46cd53dcd2da77fb'
LEAF_PIN = 'de7393cee3ea7e5d14a23ad96f99167bbd6fb04d'
DATA = HERE.parent / 'odd-matching-switch-agent3'
LEAF = HERE.parent.parent / 'im-results' / 'leaf-matching-agent36.txt'
inherited = None

def configure(sources=None, directory=None):
    """Use canonical problem/sims sources, or a transported marker directory."""
    global DATA, LEAF, inherited
    if directory is not None:
        DATA = Path(directory).resolve()
        LEAF = DATA / 'leaf-matching-agent36.txt'
    else:
        root = Path(sources).resolve() if sources is not None else HERE.parent
        DATA = root / 'odd-matching-switch-agent3'
        LEAF = root.parent / 'im-results' / 'leaf-matching-agent36.txt'
    inherited = None

def git_blob(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()

def verifier():
    global inherited
    if inherited is None:
        path = DATA / 'verify.py'
        assert git_blob(path.read_bytes()) == VERIFY_PIN
        spec = importlib.util.spec_from_file_location('marker_inherited_agent26',path)
        inherited = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(inherited)
    return inherited

def profiles(q):
    # Independent transcription of the mathematical inequalities in §§1–2.
    for a,u,z,b in product(range(3),range(2),range(4),range(3)):
        if a+u+b>2 or a+u+z>2 or (u==1 and z>1):
            continue
        for s in range(q-a-u-z+1):
            for t in range(q-b):
                delta=2*a+u+2*z-t
                if delta<0:
                    continue
                G=max(0,4-a-u-z-b)
                lower=a+u+z-b-1
                upper_u=min(1,G,delta)
                upper_z=min(2,G,delta)
                own_u=1-z
                own_z=3-u-z
                if u and (upper_u<lower or s>2*b+own_u+2*upper_u):
                    continue
                if z and (upper_z<lower or s>2*b+own_z+2*upper_z):
                    continue
                if u and upper_u==lower and s>t+1-lower:
                    continue
                if z and upper_z==lower and s>t+2-lower:
                    continue
                need_u=max(0,lower,ceil((s-2*b-own_u)/2))
                need_z=max(0,lower,ceil((s-2*b-own_z)/2))
                if u*need_u+z*need_z>delta:
                    continue
                if z==2 and a+u+b==2 and delta==0:
                    continue
                if z==1 and u==0 and a+b==2 and upper_z<=1 and s>2*b+2+upper_z:
                    continue
                p=max(0,s-2*b)
                edge_cap=max(min(p,comb(p,2)), (3*(p-1))//2 if p>=2 else 0,
                             2*p-4 if p>=2 else 0)
                if comb(p,2)-edge_cap>3*(9-a-u-z-b):
                    continue
                yield a,u,z,b,s,t

def residuals(m):
    binary=DATA/f'compact-m{m}.gz'
    blob=binary.read_bytes() if binary.exists() else base64.b64decode((DATA/f'compact-m{m}.gz.b64').read_text())
    assert hashlib.sha1(f'blob {len(blob)}\0'.encode()+blob).hexdigest()==PINS[m]
    data=gzip.decompress(blob)
    offset=0
    def integer():
        nonlocal offset
        n=shift=0
        while True:
            assert offset<len(data) and shift<=128
            v=data[offset];offset+=1
            n|=(v&127)<<shift
            if v<128:
                return n
            shift+=7
    result=[]
    counts=Counter()
    for h in range(13,24,2):
        q=(h+1)//2-m
        rows=list(profiles(q))
        assert rows==list(verifier().profiles(q)), (q,'profile mismatch')
        for p in rows:
            tag=integer(); counts['all']+=1
            if tag==1:
                result.append((h,p)); counts['residual']+=1
            elif tag==0:
                counts['cap']+=1
            elif tag==2:
                integer(); counts['certificate']+=1
            else:
                for _ in range(2*(tag-2)+3):
                    integer()
                counts['certificate']+=1
    assert offset==len(data)
    return result, dict(counts), len(data)

def three_rule(p):
    a,u,z,b,s,t=p
    if u==0 and a+b==2 and s<7:
        return 'main'
    if p==(0,0,2,1,3,4):
        return 'exceptional'
    return 'finite'

def two_rule(p):
    a,u,z,b,s,t=p
    if a==u==0 and b==1 and (z==1 or (z==2 and (s<5 or t<3))):
        return 'z_exchange'
    if a==1 and u==b==0 and ((z==0 and t in [1,2]) or (z==1 and t==1)):
        return 'single_strict'
    if (a,u,z,b)==(1,0,1,0):
        return 'strict_tied'
    cases=[p==(0,0,1,0,2,2), (a,u,z,b,t)==(0,0,1,0,1) and s in [3,4],
           p==(0,0,2,0,3,2), p==(0,1,0,1,3,1),
           (a,u,z,b)==(0,1,1,1) and (s,t) in [(2,3),(3,2)],
           p==(1,1,0,0,2,2)]
    assert sum(cases)<=1
    if any(cases):
        return 'final_six'
    return 'finite'

def leaf_rows():
    h=m=None
    result=[]
    assert git_blob(LEAF.read_bytes()) == LEAF_PIN
    for line in LEAF.read_text().splitlines():
        if not line or line.startswith('#'):
            continue
        if re.fullmatch(r'\d+ \d+',line):
            h,m=map(int,line.split());continue
        for token in line.split():
            match=re.fullmatch(r'([0-9,]+)[zc]\d+',token)
            assert match and h and m
            p=match[1]
            p=tuple(map(int,p.split(','))) if ',' in p else tuple(map(int,p))
            assert len(p)==6
            result.append((h,m,p))
    assert len(result)==len(set(result))==194
    return result

def main():
    rows2,meta2,bytes2=residuals(2)
    rows3,meta3,bytes3=residuals(3)
    assert len(rows2)==463 and len(rows3)==59
    census3=Counter(three_rule(p) for h,p in rows3)
    assert census3=={'main':50,'exceptional':3,'finite':6}
    leaf=leaf_rows()
    early={(h,p) for h,p in rows2 if h<=15 and not (p[1]==0 and p[0]+p[3]==2)}
    assert early=={(h,p) for h,m,p in leaf if m==2}
    assert len(early)==80
    census2=Counter(two_rule(p) for h,p in early)
    assert census2=={'z_exchange':25,'single_strict':15,'strict_tied':12,'final_six':15,'finite':13}
    report={'m2_compact':meta2,'m3_compact':meta3,'decoded_bytes':[bytes2,bytes3],
            'm3_coverage':dict(census3),'early_m2_coverage':dict(census2),
            'm3_finite':[(h,''.join(map(str,p))) for h,p in rows3 if three_rule(p)=='finite'],
            'early_m2_finite':[(h,''.join(map(str,p))) for h,p in sorted(early) if two_rule(p)=='finite'],
            'leaf_remainder':{'m1':114,'m2':13,'total':127},
            'verdict':'PASS exact finite coverage; conditional on the mathematical proof and prior certificates'}
    print(json.dumps(report,indent=2))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    group=parser.add_mutually_exclusive_group()
    group.add_argument('--sources',type=Path,help='Canonical problem sims directory; default: parent of this script directory')
    group.add_argument('--directory',type=Path,help='Transported directory containing verify.py, compact-m*.gz and leaf manifest')
    args=parser.parse_args()
    configure(args.sources,args.directory)
    main()
