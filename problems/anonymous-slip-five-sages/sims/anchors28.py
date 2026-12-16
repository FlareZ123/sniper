#!/usr/bin/env python3
"""Reconstruct the A107 two-stage canonical anchors (independent implementation)."""
from itertools import permutations, product, combinations
from pathlib import Path
import sys, hashlib
import numpy as np

P=list(permutations(range(5)))
W=[tuple(zip((-1,)+p[:-1],p,p[1:]+(-1,))) for p in P]
V=sorted(set(sum((list(w) for w in W),[])))
ix={v:i for i,v in enumerate(V)}
S=[tuple(ix[v] for v in w) for w in W]
stars=[[j for j,s in enumerate(S) if v in s] for v in range(100)]
T=[ix[t] for t in permutations(range(5),3)]
F=sorted({p for star in stars for p in combinations(star,2)})
assert (len(V),len(F))==(100,1260)


def choices(pairs,n):
    vv=sorted(set(sum((list(p) for p in pairs),[])))
    idx={v:i for i,v in enumerate(vv)}
    ps=[tuple(idx[v] for v in p) for p in pairs]
    return [dict(zip(vv,r)) for r in product(range(3),repeat=len(vv))
            if len({tuple(sorted((r[a],r[b]))) for a,b in ps})==n]


def join(a,b):
    return [x|y for x in a for y in b if all(x.get(v,c)==c for v,c in y.items())]


def anchors(mask,out):
    marks=[v for j,v in enumerate(T) if mask>>j&1]
    assert len(marks)==2
    I=join(*(choices([tuple(v for v in S[s][1:4] if v!=m) for s in stars[m]],6) for m in marks))
    E=join(*(choices([(S[s][0],S[s][4]) for s in stars[m]],1) for m in marks))
    vi=sorted(I[0]);ve=sorted(E[0]);vv=sorted(vi+ve+marks)
    assert len(vv)==len(set(vv)) and len(vv)<=40
    iix={v:i for i,v in enumerate(vi)};vvix={v:i for i,v in enumerate(vv)}
    acts=[]
    for p in P:
        for rev in (0,1):
            g=[ix[tuple(p[x] if x>=0 else -1 for x in (v[::-1] if rev else v))] for v in V]
            if {g[m] for m in marks}==set(marks):
                for c in permutations(range(3)):
                    acts.append((np.array(c,dtype=np.uint8),[iix[g[v]] for v in vi],[vvix[g[v]] for v in vv]))
    assert len(acts)==24 if mask==4104 else len(acts)>0
    I=np.array([[r[v] for v in vi] for r in I],dtype=np.uint8)
    E=np.array([[r[v] for v in ve] for r in E],dtype=np.uint8)
    def code(a): return a@np.array([3**i for i in range(a.shape[1]-1,-1,-1)],dtype=np.uint64)
    ic=code(I);best=ic.copy()
    for c,gi,gv in acts:best=np.minimum(best,code(c[I[:,gi]]))
    I=I[ic==best];I=I[np.argsort(code(I))]
    pairs=[]
    for s,t in F:
        l=set(S[s])-set(S[t]);r=set(S[t])-set(S[s])
        if (l|r)<=set(vv):pairs.append(([vvix[v] for v in sorted(l)],[vvix[v] for v in sorted(r)]))
    nn=0;bad=0;ids=[];rows=[];orbits=[];lines=[]
    for i in I:
        o=int(code(i[None,:])[0]);A=np.empty((len(E)*9,len(vv)),dtype=np.uint8)
        A[:,[vvix[v] for v in vi]]=i
        A[:,[vvix[v] for v in ve]]=np.repeat(E,9,axis=0)
        A[:,vvix[marks[0]]]=np.tile(np.repeat(np.arange(3,dtype=np.uint8),3),len(E))
        A[:,vvix[marks[1]]]=np.tile(np.arange(3,dtype=np.uint8),3*len(E))
        a=code(A);b=a.copy()
        for c,gi,gv in acts:
            if np.array_equal(c[i[gi]],i):b=np.minimum(b,code(c[A[:,gv]]))
        A=A[a==b];A=A[np.argsort(code(A))]
        ok=np.ones(len(A),dtype=bool)
        for l,r in pairs:
            eq=np.ones(len(A),dtype=bool)
            for c in range(3):eq&=((A[:,l]==c).sum(1)==(A[:,r]==c).sum(1))
            ok&=~eq
        bad+=int((~ok).sum())
        for j in np.flatnonzero(ok):
            w=['-']*100
            for v,c in zip(vv,A[j]):w[v]=str(c)
            lines.append(f'{nn+j} '+''.join(w)+'\n')
            ids.append(nn+j);rows.append(A[j]);orbits.append(o)
        nn+=len(A)
    raw=''.join(lines).encode()
    print('canonical',nn,'fixed',bad,'remaining',len(ids),'interior',len(I),'sha',hashlib.sha256(raw).hexdigest(),flush=True)
    if mask==4104:assert (nn,bad,len(ids),len(I),hashlib.sha256(raw).hexdigest())==(73692,22233,51459,32,'aeeb840e165d64f0849ec89d93e302d849894b4f719b19854b931517df3ab002')
    Path(out+'.words').write_bytes(raw)
    np.savez(out+'.npz',mask=mask,vs=vv,A=rows,orbits=orbits,ids=ids)

if __name__=='__main__':anchors(int(sys.argv[1]),sys.argv[2])
