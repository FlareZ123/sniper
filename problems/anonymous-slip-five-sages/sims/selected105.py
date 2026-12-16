#!/usr/bin/env python3
"""Map A69 certified canonical IDs to exact full-anchor orbit codes.
Reject all mismatches with immutable bitmap and checked word receipts."""
import base64,zlib,hashlib,csv
from pathlib import Path
import numpy as np
from factor105 import *

def selected():
    marks,I,E,stab=raw_tables(20)
    a,b=marks
    # A69 interior tables enumerate base-3 digits least-significant first;
    # reconstruct the actual nested join order independently.
    def keyI(v,d):
        w=sorted({x for s in VS[v] for x in SV[s][1:4] if x!=v})
        return sum(d[x]*3**i for i,x in enumerate(w))
    def keyE(v,d):
        w=sorted({SV[s][j] for s in VS[v] for j in (0,4)})
        lo=min(d[x] for x in w);hi=max(d[x] for x in w)
        return (lo,hi,sum((d[x]==lo)*2**i for i,x in enumerate(w)) if lo!=hi else 0)
    I.sort(key=lambda d:(keyI(a,d),keyI(b,d)))
    E.sort(key=lambda d:(keyE(a,d),keyE(b,d)))
    vs=sorted(set(I[0])|set(E[0])|set(marks));ix={v:i for i,v in enumerate(vs)}
    assert (len(I),len(E),len(vs),len(stab))==(576,339,36,2)
    assert not (set(I[0])&set(marks) or set(I[0])&set(E[0]))
    N=len(I)*len(E)*9
    A=np.empty((N,36),dtype=np.uint8)
    for v in I[0]:A[:,ix[v]]=np.repeat(np.array([d[v] for d in I],dtype=np.uint8),len(E)*9)
    for v in E[0]:A[:,ix[v]]=np.tile(np.repeat(np.array([d[v] for d in E],dtype=np.uint8),9),len(I))
    A[:,ix[a]]=np.tile(np.repeat(np.arange(3,dtype=np.uint8),3),len(I)*len(E))
    A[:,ix[b]]=np.tile(np.arange(3,dtype=np.uint8),len(I)*len(E)*3)
    weights=np.array([3**i for i in range(35,-1,-1)],dtype=np.uint64)
    def code(x):return x@weights
    C=code(A);minimum=C.copy()
    for g in stab:
        B=A[:,[ix[g[v]] for v in vs]]
        for p in COL:
            minimum=np.minimum(minimum,code(np.array(p,dtype=np.uint8)[B]))
    A=A[C==minimum]; C=C[C==minimum]
    assert N==1757376 and len(A)==146916 and len(set(map(int,C)))==len(C)
    bad=np.zeros(len(A),dtype=bool)
    for l,r in PR:
        if all(v in ix for v in l+r):
            equal=np.ones(len(A),dtype=bool)
            for c in range(3):
                equal &= (A[:,[ix[v] for v in l]]==c).sum(axis=1)==(A[:,[ix[v] for v in r]]==c).sum(axis=1)
            bad|=equal
    assert int(bad.sum())==49241
    base=Path(__file__).resolve().parent.parent/'im-results'
    expected={7:"8e7ddb210690a3b98a01b03918022bae3fba66d1975c6fd10f9116a989724ded",14:"341f38e07beb24df862936c3f6a702574582c6f605a5e28954d9cbf48fdb2b9b",21:"17958ea87ee0a35d37c5adf3c50b4d1dc26aa1cba441862ba54322bb5cf97eb3"}
    receipts={int(r['b']):r for r in csv.DictReader(open(base/'mask20-selected-receipts105.csv'))}
    chosen=set()
    for start,h in expected.items():
        raw=zlib.decompress(base64.b64decode((base/'mask20-unknown69'/f'{start}-{start+7}.b64').read_text().strip(),validate=True))
        assert len(raw)==4375 and hashlib.sha256(raw).hexdigest()==h
        for b in range(start,start+7):
            ids=[i for i in range(5000*b,5000*(b+1)) if raw[(i-5000*start)//8]>>((i-5000*start)%8)&1]
            def line(i):
                w=['-']*100
                for v,c in zip(vs,A[i]):w[v]=str(c)
                return f'{i} '+''.join(w)+'\n'
            digest=hashlib.sha256(''.join(map(line,ids)).encode()).hexdigest()
            rr=receipts[b]
            assert len(ids)==int(rr['count']) and digest==rr['word_sha256'],(b,len(ids),digest,rr)
            assert not bad[ids].any()
            chosen.update(map(int,C[ids]))
    nonforced=set(map(int,C[~bad]));assert len(nonforced)==97675
    assert len(chosen)==20622 and chosen<=nonforced
    complement=nonforced-chosen
    assert len(complement)==77053
    print('CERTIFIED_SELECTED_MAP',len(chosen),'COMPLEMENT',len(complement),flush=True)
    return chosen,complement
if __name__=='__main__':selected()
