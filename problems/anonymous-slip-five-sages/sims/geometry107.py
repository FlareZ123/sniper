from itertools import permutations,combinations,product
import numpy as np
import hashlib
P=list(permutations(range(5)))
W=[tuple(((-1,)+p+(-1,))[i:i+3] for i in range(5)) for p in P]
V=sorted({v for w in W for v in w}); vi={v:i for i,v in enumerate(V)}
SV=[tuple(vi[v] for v in w) for w in W]
VS=[[i for i,w in enumerate(SV) if v in w] for v in range(100)]
TV=[vi[t] for t in permutations(range(5),3)]
FF=sorted({(s,t) for ss in VS for s,t in combinations(ss,2)})
ACT=[tuple(vi[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V) for g in P for rev in (0,1)]
COL=list(permutations(range(3)))
PR=[(tuple(v for v in SV[s] if v not in SV[t]),tuple(v for v in SV[t] if v not in SV[s])) for s,t in FF]
assert (len(P),len(V),len(FF),len(ACT))==(120,100,1260,240)
assert all(len(x)==6 for x in VS)

def pair_rows(pairs,kind):
    vs=sorted({v for p in pairs for v in p}); ix={v:i for i,v in enumerate(vs)}
    pp=[tuple(ix[v] for v in p) for p in pairs]
    rows=[]
    for t in product(range(3),repeat=len(vs)):
        h={tuple(sorted((t[a],t[b]))) for a,b in pp}
        if len(h)==kind: rows.append(dict(zip(vs,t)))
    assert len(rows)==(24 if kind==6 else 51)
    return rows

def join(rows):
    out=[{}]
    for block in rows:out=[a|b for a in out for b in block if all(v not in a or a[v]==c for v,c in b.items())]
    return out

def census(mask=20):
    marks=[v for j,v in enumerate(TV) if mask>>j&1]
    I=join([pair_rows([tuple(w for w in SV[s][1:4] if w!=v) for s in VS[v]],6) for v in marks]); E=join([pair_rows([(SV[s][0],SV[s][4]) for s in VS[v]],1) for v in marks]); stab=[a for a in ACT if {a[v] for v in marks}==set(marks)]
    a,b=marks
    def keyI(v,d):
        w=sorted({x for s in VS[v] for x in SV[s][1:4] if x!=v}); return sum(d[x]*3**i for i,x in enumerate(w))
    def keyE(v,d):
        w=sorted({SV[s][j] for s in VS[v] for j in (0,4)}); lo=min(d[x] for x in w); hi=max(d[x] for x in w)
        return lo,hi,sum((d[x]==lo)*2**i for i,x in enumerate(w)) if lo!=hi else 0
    I.sort(key=lambda d:(keyI(a,d),keyI(b,d))); E.sort(key=lambda d:(keyE(a,d),keyE(b,d)))
    vs=sorted(set(I[0])|set(E[0])|set(marks));ix={v:i for i,v in enumerate(vs)}
    N=len(I)*len(E)*9; A=np.empty((N,36),dtype=np.uint8)
    for v in I[0]:A[:,ix[v]]=np.repeat(np.array([d[v] for d in I],dtype=np.uint8),len(E)*9)
    for v in E[0]:A[:,ix[v]]=np.tile(np.repeat(np.array([d[v] for d in E],dtype=np.uint8),9),len(I))
    A[:,ix[a]]=np.tile(np.repeat(np.arange(3,dtype=np.uint8),3),len(I)*len(E));A[:,ix[b]]=np.tile(np.arange(3,dtype=np.uint8),len(I)*len(E)*3)
    weights=np.array([3**i for i in range(35,-1,-1)],dtype=np.uint64)
    C=A@weights;minimum=C.copy()
    for g in stab:
        B=A[:,[ix[g[v]] for v in vs]]
        for p in COL:minimum=np.minimum(minimum,np.array(p,dtype=np.uint8)[B]@weights)
    A=A[C==minimum]; C=C[C==minimum]
    bad=np.zeros(len(A),dtype=bool)
    for l,r in PR:
        if all(v in ix for v in l+r):
            eq=np.ones(len(A),dtype=bool)
            for c in range(3):eq&=(A[:,[ix[v] for v in l]]==c).sum(axis=1)==(A[:,[ix[v] for v in r]]==c).sum(axis=1)
            bad|=eq
    assert (len(A),int(bad.sum()),len(stab))==(146916,49241,2)
    print('census',len(A),sum(~bad),'hash',hashlib.sha256(np.sort(C[~bad]).astype('<u8').tobytes()).hexdigest(),flush=True)
    return vs,A,C,bad,stab

def word(vs,colors):
    w=['-']*100
    for v,c in zip(vs,colors): w[v]=str(c)
    return ''.join(w)

if __name__=='__main__':
    vs,A,C,bad,stab=census();np.savez('anchor.npz',vs=vs,A=A,C=C,bad=bad,stab=stab)
    print('mask',TV[2],V[TV[2]],TV[4],V[TV[4]],'target low high',sum(~bad[:35000]),sum(~bad[140000:]),flush=True)
