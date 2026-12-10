"""Independent exact one-b base enumeration by incremental SP, all b² bases.
No codeword length cutoff on high-B words is used in this base census.
"""
from collections import Counter
import json
from functools import lru_cache

def sp_add(C,R,w):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C):return None
    if any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return tuple(seen)
def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)

def bases(rs):
    V=[('a'*l+'b'+'a'*(a-l),a) for a in range(1,6) for l in range(a+1)]
    def dfs(i,C,R,used):
        ids=tuple(sorted(map(enc,C)))
        rev=tuple(sorted(enc(w[::-1]) for w in C))
        if ids<=rev:yield C.copy()
        for k in range(i,len(V)):
            w,a=V[k]
            if a<=rs and a in used:continue
            T=sp_add(C,R,w)
            if T is not None:yield from dfs(k+1,C+[w],T,used|{a})
    return list(dfs(0,['bb'],(),set()))
if __name__=='__main__':
    for rs in [2,3]:
        B=bases(rs);print('sparse',rs,'base count',len(B),flush=True)
        for j in [4,5]:
            c=Counter(sum(w.count('a')<=j and w.count('b')==1 for w in C) for C in B)
            print('S1 H',j,'score distribution',sorted(c.items()),'threshold',j+3,flush=True)
            M=max(c);print('max example',next(C for C in B if sum(w.count('a')<=j and w.count('b')==1 for w in C)==M),flush=True)
        json.dump([list(map(enc,C)) for C in B],open(f'bases-rs{rs}.json','w'),separators=(',',':'))
