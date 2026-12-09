#!/usr/bin/env python3
"""Exact dual certificates for near-core repair; SciPy is only a certificate finder.
Run: python overlap_edit_distance_agent49.py [--output DIRECTORY]
Then: python overlap_edit_distance_agent49.py --verify DIRECTORY
The verify path is standard-library-only; no solver result is trusted.
"""
from collections import Counter
from pathlib import Path
import argparse, base64, hashlib, itertools, json, zlib
D0=((1,0,0),(0,1,0),(0,0,1),(1,6,0),(0,7,1))
D=((1,0,0),(0,1,0),(0,0,1),(1,4,0),(0,5,1))
ENCODED='eNrVkjEKg0AQRUcW1kaxDQjxClZWCV5Fe9MnjVkRUglexTSp9RaCjZALmM5CQv4oC+lsYpFt3u7sn/+HZd2WeLltLQOQURlcYSSR4C3gsoxRS1pktLK0sjdDNgTGxuEkIIATISnKvYllyptwz0mAHmgtQEt+N7qv5na/yuwIBBYXdUoE1XTjY4eUIoYbwjJb7Iged3sJhXw2gWy2syJtrAxrgXMmNnTSQey5Z3p6CUk/GcprKw/9q8BDHMemvBx6o0OxiklUTfiO0VWLdMhNdMlBmdaX7aajb//qf/BhPk6MnNw='
def add(p,d,s=1):return tuple(x+s*y for x,y in zip(p,d))
def near_core():
    raw=zlib.decompress(base64.b64decode(ENCODED,validate=True))
    assert hashlib.sha256(raw).hexdigest()=='4203389f1b0ceee671cd66a0bf449f4d3b7a7b99bfc027190ad4bcb6eca44932'
    grid=list(itertools.product(range(-4,5),range(-32,33),range(-5,6)))
    assert len(raw)==(len(grid)+7)//8
    assert all(not(raw[i//8] & (1<<(i%8))) for i in range(len(grid),8*len(raw)))
    original={p for i,p in enumerate(grid) if raw[i//8] & (1<<(i%8))}
    assert len(original)==1248
    adj={p:[] for p in original}
    for d,e in zip(D0,D):
        remaining=set(original)
        for p in sorted(original,key=lambda p:(sum(x*y for x,y in zip(p,d)),p)):
            if p not in remaining:continue
            q=add(p,d);assert q in remaining
            remaining.remove(p);remaining.remove(q)
            adj[p].append((q,e));adj[q].append((p,tuple(-v for v in e)))
        assert not remaining
    root=min(original);pos={root:root};stack=[root]
    while stack:
        p=stack.pop()
        for q,d in adj[p]:
            t=add(pos[p],d)
            if q in pos:assert pos[q]==t
            else:pos[q]=t;stack.append(q)
    assert set(pos)==original
    mult=Counter(pos.values());assert Counter(mult.values())=={1:1212,2:18}
    C=set(mult);U=C|{add(p,d,s) for p in C for d in D for s in (-1,1)}
    assert len(C)==1230 and len(U)==3053
    return C,U
def edges(U,restricted):
    for k,d in enumerate(D):
        for p in sorted(U if restricted else U|{add(q,d,-1) for q in U}):
            q=add(p,d)
            if restricted and q not in U:continue
            assert p in U or q in U
            yield k,p,q
def verify(C,U,obj,restricted):
    m=obj['scale'];assert type(m) is int and m>0
    lam={}
    for row in obj['potentials']:
        assert len(row)==5 and all(type(i) is int for i in row)
        k,x,y,z,v=row;p=(x,y,z)
        assert 0<=k<5 and p in U and (k,p) not in lam and v!=0
        lam[k,p]=v
    B=len(C)*m+sum(min(0,(-m if p in C else m)+sum(lam.get((k,p),0) for k in range(5))) for p in U)
    E=list(edges(U,restricted))
    B+=sum(min(0,-lam.get((k,p),0)-lam.get((k,q),0)) for k,p,q in E)
    ceil=-(-B//m);even=ceil+ceil%2
    if 'lower_numerator' in obj:assert B==obj['lower_numerator']
    if 'lower_bound' in obj:assert ceil==obj['lower_bound']
    assert len(E)==(13000 if restricted else 17530)
    assert even>=(162 if restricted else 106),(B,m,even)
    print(f'restricted={restricted}: {len(lam)} potentials, {len(E)} edges, exact {B}/{m}, even bound {even}: PASS')
    return B,ceil
def discover(C,U,restricted):
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.optimize import linprog
    V=sorted(U);idx={v:i for i,v in enumerate(V)};n=len(V)
    E=list(edges(U,restricted));rows=[];cols=[];vals=[]
    def entry(r,j,v):rows.append(r);cols.append(j);vals.append(v)
    for i,p in enumerate(V):
        for k in range(5):entry(k*n+i,i,-1)
    for j,(k,p,q) in enumerate(E,n):
        if p in U:entry(k*n+idx[p],j,1)
        if q in U:entry(k*n+idx[q],j,1)
    N=n+len(E);A=coo_matrix((vals,(rows,cols)),shape=(5*n,N)).tocsc()
    obj=np.zeros(N);obj[:n]=[-1 if p in C else 1 for p in V]
    res=linprog(obj,A_eq=A,b_eq=np.zeros(5*n),bounds=(0,1),method='highs-ipm')
    assert res.success,res.message
    m=1000000;y=np.rint(res.eqlin.marginals*m).astype(np.int64)
    cert={'radius':1,'scale':m,'potentials':[[k,*p,int(y[k*n+idx[p]])] for k in range(5) for p in V if y[k*n+idx[p]]]}
    B,ceil=verify(C,U,cert,restricted)
    cert.update(lower_numerator=B,lower_bound=ceil)
    return cert
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path);parser.add_argument('--verify',type=Path)
    args=parser.parse_args();C,U=near_core()
    print('near-core 1230; one-step region 3053: PASS')
    for restricted,name in [(False,'unrestricted-dual.json'),(True,'one-neighborhood-dual.json')]:
        if args.verify:verify(C,U,json.loads((args.verify/name).read_text()),restricted)
        else:
            cert=discover(C,U,restricted)
            if args.output:
                args.output.mkdir(parents=True,exist_ok=True)
                (args.output/name).write_text(json.dumps(cert,separators=(',',':'))+'\n')
if __name__=='__main__':main()
