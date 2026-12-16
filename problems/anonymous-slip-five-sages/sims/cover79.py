#!/usr/bin/env python3
"""Exhaustive exact orbit coverage of a fresh-certified core disjunction.
Uses independently constructed full marked-star tables from factor105.
A core is trusted only after its disjunction has a checked UNSAT certificate."""
from factor105 import raw_tables,PR,COL
from itertools import product
from pathlib import Path
import sys,hashlib,numpy as np

def census(mask):
    marks,I,E,stab=raw_tables(mask)
    wi=sorted(I[0]);we=sorted(E[0]);W=sorted(set(wi)|set(we)|set(marks));ix={v:i for i,v in enumerate(W)}
    assert len(I)==576 and len(E)==339 and len(W)==36 and len(wi)==16
    assert not(set(wi)&set(we) or set(marks)&(set(wi)|set(we)))
    A=np.empty((len(I)*len(E)*9,36),dtype=np.uint8)
    A[:,[ix[v] for v in wi]]=np.repeat(np.array([[d[v] for v in wi] for d in I],dtype=np.uint8),len(E)*9,axis=0)
    A[:,[ix[v] for v in we]]=np.tile(np.repeat(np.array([[d[v] for v in we] for d in E],dtype=np.uint8),9,axis=0),(len(I),1))
    A[:,[ix[v] for v in marks]]=np.tile(np.array(list(product(range(3),repeat=2)),dtype=np.uint8),(len(I)*len(E),1))
    weights=np.array([3**i for i in range(35,-1,-1)],dtype=np.uint64)
    C=A@weights;minimum=C.copy()
    for g in stab:
        T=A[:,[ix[g[v]] for v in W]]
        for p in COL:minimum=np.minimum(minimum,np.array(p,dtype=np.uint8)[T]@weights)
    A=A[C==minimum];C=C[C==minimum]
    assert len(A)=={18:73692,20:146916}[mask] and len(np.unique(C))==len(C)
    bad=np.zeros(len(A),dtype=bool)
    for l,r in PR:
        if set(l+r)<=set(W):
            bad|=(np.sort(A[:,[ix[v] for v in l]],axis=1)==np.sort(A[:,[ix[v] for v in r]],axis=1)).all(axis=1)
    assert int(bad.sum())=={18:43777,20:49241}[mask]
    A=A[~bad];C=C[~bad]
    assert len(A)=={18:29915,20:97675}[mask]
    print('CENSUS',mask,len(A),'sha256',hashlib.sha256(np.sort(C).astype('<u8').tobytes()).hexdigest())
    return W,A,C,stab

def coverage(mask,paths):
    W,A,C,stab=census(mask);N=len(A);ix={v:i for i,v in enumerate(W)};allbits=(1<<N)-1
    B={(v,c):int.from_bytes(np.packbits(A[:,ix[v]]==c,bitorder='little').tobytes(),'little') for v in W for c in range(3)}
    covered=0;seen=set()
    for path in paths:
        before=covered.bit_count();nn=0
        for w in Path(path).read_text().splitlines():
            assert len(w)==100 and set(w)<=set('-012')
            if w in seen:continue
            seen.add(w);nn+=1;vals=[(v,int(c)) for v,c in enumerate(w) if c!='-'];assert all(v in ix for v,c in vals)
            for g in stab:
                for q in COL:
                    hits=allbits
                    for v,c in vals:
                        hits&=B[g[v],q[c]]
                        if not hits:break
                    covered|=hits
        print('CORE_COVER',path,nn,'added',covered.bit_count()-before,'union',covered.bit_count())
    result={int(C[i]) for i in range(N) if covered>>i&1}
    print('COVERED',len(result),'of',N,'sha256',hashlib.sha256(np.array(sorted(result),dtype='<u8').tobytes()).hexdigest())
    return result

if __name__=='__main__':
    mask=int(sys.argv[1]);paths=sys.argv[2:];prior='--prior' in paths
    if prior:paths.remove('--prior')
    result=coverage(mask,paths)
    if prior:
        assert mask==20
        from selected105 import selected
        old,complement=selected()
        assert result<=old|complement
        print('EXACT_UNION_WITH_A105',len(result|old),'overlap',len(result&old),'new',len(result-old),'remaining',97675-len(result|old))
