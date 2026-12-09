#!/usr/bin/env python3
"""Replay necessary affine-coefficient bounds for nine remaining Kneser pairs.

The compressed JSON consists solely of rational PSD row and cross plans.
No numerical optimization or third-party dependency is used during replay.
"""
from fractions import Fraction as Q
import base64,zlib,json,importlib.util
from pathlib import Path
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('loc',HERE/'local-retention-kneser-agent17.py')
l=importlib.util.module_from_spec(spec);spec.loader.exec_module(l)
j=l.j;psd=l.psd
DATA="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"
plans=json.loads(zlib.decompress(base64.b64decode(DATA)))
for key,p in plans.items():
    k,n=map(int,key.split(','));g=l.KDeep(k,n,p['row']);L=g.target()
    edge=g.p*g.sparse(L-1);delta=(edge-(g.p*g.p-g.r*g.p*(1-g.p)))/g.gap
    q=Q(k*(n-k),n*(n-1))
    E=psd.KPSD(k,n-1,{str(L-1):p['restricted']}).sparse(L-1)
    rp=Q(k,n-k-1);A=((rp+E)/(1+rp)-g.p)*Q(n-1,k)
    assert A<=Q(p['A_milli'],1000)
    if 'B' in p:
        B=Q(*p['B']);t=j.ceilq(g.N*(g.p*(1-g.p0)-q*B))
        for _ in range(100):
            loss=min([g.sparse(2*t)/g.r]+[psd.cross(g,t,r) for r in p['cross']])
            nxt=psd.next_t(g,L,edge,delta,t,loss)
            for z,rec in p['local']:
                if z<=t and l.local_bound(g,L,z,rec)<1-loss:nxt=min(nxt,z-1)
            if nxt==0:break
            assert nxt<t
            t=nxt
        assert nxt==0
    print(k,n,L,p['A_milli'],p.get('B'))
