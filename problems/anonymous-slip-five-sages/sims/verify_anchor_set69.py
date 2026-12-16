#!/usr/bin/env python3
"""Independent exhaustive marked-anchor census by vectorized integer tables.
No reliance on core69.cpp's enumeration order or canonical IDs.
Usage: python verify_anchor_set69.py MASK [prefix.fails prefixes...]
For a complete exclusion, pass all the covered prefixes; exact set equality is checked.
"""
from itertools import permutations, product, combinations
from pathlib import Path
import hashlib, sys
import numpy as np
P=list(permutations(range(5))); V=sorted({((-1,)+p+(-1,))[i:i+3] for p in P for i in range(5)})
VI={v:i for i,v in enumerate(V)}; SV=[tuple(VI[((-1,)+p+(-1,))[i:i+3]] for i in range(5)) for p in P]
VS=[tuple(s for s,row in enumerate(SV) if v in row) for v in range(100)]
FF=sorted({(s,t) for ss in VS for s,t in combinations(ss,2)})
TR=list(permutations(range(5),3)); COL=list(permutations(range(3)))
ACT=[tuple(VI[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V) for g in P for rev in (0,1)]
assert len(V)==100 and len(FF)==1260 and all(len(ss)==6 for ss in VS)

def local_table(pairs, constant):
    W=sorted({v for pair in pairs for v in pair}); ix={v:i for i,v in enumerate(W)}
    # Independent exhaustive enumeration of all ternary words (even the endpoints).
    R=np.array(list(product(range(3),repeat=len(W))),dtype=np.uint8)
    code=np.stack([3*np.minimum(R[:,ix[a]],R[:,ix[b]])+np.maximum(R[:,ix[a]],R[:,ix[b]]) for a,b in pairs],axis=1)
    if constant:good=np.all(code==code[:,[0]],axis=1)
    else:good=np.all(np.diff(np.sort(code,axis=1),axis=1)>0,axis=1)
    return W,R[good]

def join(A,B):
    WA,a=A; WB,b=B; W=sorted(set(WA)|set(WB)); ix={v:i for i,v in enumerate(W)}
    common=sorted(set(WA)&set(WB)); out=[]
    for r in a:
        for s in b:
            if any(r[WA.index(v)]!=s[WB.index(v)] for v in common):continue
            z=np.empty(len(W),dtype=np.uint8)
            z[[ix[v] for v in WA]]=r;z[[ix[v] for v in WB]]=s
            out.append(z)
    return W,np.array(out,dtype=np.uint8)

def code(words):
    assert words.shape[1]<=40
    p=np.array([3**i for i in reversed(range(words.shape[1]))],dtype=np.uint64)
    return words.astype(np.uint64)@p

def main(mask,prefixes):
    marks=sorted(VI[t] for j,t in enumerate(TR) if mask>>j&1);assert len(marks)==2
    stab=[g for g in ACT if {g[v] for v in marks}==set(marks)]
    # Separate local endpoint and residual tables, then independent joins.
    I=[];E=[]
    for m in marks:
        I.append(local_table([tuple(v for v in SV[s][1:4] if v!=m) for s in VS[m]],False))
        E.append(local_table([(SV[s][0],SV[s][4]) for s in VS[m]],True))
    wi,ri=join(*I);we,re=join(*E)
    W=sorted(set(wi)|set(we)|set(marks));ix={v:i for i,v in enumerate(W)}
    assert not(set(wi)&set(we)) and not(set(marks)&(set(wi)|set(we)))
    R=np.empty((len(ri)*len(re)*9,len(W)),dtype=np.uint8)
    R[:,[ix[v] for v in wi]]=np.repeat(ri,len(re)*9,axis=0)
    R[:,[ix[v] for v in we]]=np.tile(np.repeat(re,9,axis=0),(len(ri),1))
    R[:,[ix[v] for v in marks]]=np.tile(np.array(list(product(range(3),repeat=2)),dtype=np.uint8),(len(ri)*len(re),1))
    raw=len(R);assert len(np.unique(code(R)))==raw
    # Every row uses all three colors by the marked residual condition. Normalize
    # by first occurrence, then compare the normalized images of the stabilizer.
    R=R[(R[:,0]==0)&(np.argmax(R==1,axis=1)<np.argmax(R==2,axis=1))]
    assert 6*len(R)==raw
    c=code(R);good=np.ones(len(R),dtype=bool)
    for g in stab:
        S=R[:,[ix[g[v]] for v in W]]
        first=np.stack([np.argmax(S==k,axis=1) for k in range(3)],axis=1)
        ren=np.argsort(np.argsort(first,axis=1),axis=1).astype(np.uint8)
        T=ren[np.arange(len(S))[:,None],S]
        good &= c<=code(T)
    R=R[good];c=c[good];canonical=len(c);assert len(np.unique(c))==canonical
    forced=np.zeros(canonical,dtype=bool)
    for s,t in FF:
        a=set(SV[s])-set(SV[t]);b=set(SV[t])-set(SV[s]);assert len(a)==len(b)
        if a|b<=set(W):
            A=R[:,[ix[v] for v in sorted(a)]];B=R[:,[ix[v] for v in sorted(b)]]
            forced |= np.all(np.sort(A,axis=1)==np.sort(B,axis=1),axis=1)
    nonforced=np.sort(c[~forced]);n=len(nonforced)
    digest=hashlib.sha256(nonforced.astype('<u8').tobytes()).hexdigest()
    print(f'mask={mask} marks={marks} stab={len(stab)} views={len(W)} interior={len(ri)} endpoint={len(re)} raw={raw} canonical={canonical} fixed={forced.sum()} nonforced={n} code-sha256={digest}')
    if prefixes:
        rows=[]
        for p in prefixes:
            for line in Path(p+'.fails').read_text().splitlines():
                _,w=line.split();assert len(w)==100 and {v for v,x in enumerate(w) if x!='-'}==set(W)
                rows.append([int(w[v]) for v in W])
        actual=np.sort(code(np.array(rows,dtype=np.uint8)))
        assert np.array_equal(nonforced,actual),(len(nonforced),len(actual))
        print('EXACT NONFORCED SET EQUALITY: PASS')
if __name__=='__main__':main(int(sys.argv[1]),sys.argv[2:])
