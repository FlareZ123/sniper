from itertools import product,combinations
from functools import lru_cache
from collections import Counter,defaultdict
from math import comb
import time

def add(C,R,w,mask=None):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if mask is not None and r.count('b')==0 and not (mask >> len(r) & 1):return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C) or any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return frozenset(seen)
def sp(C,mask=None):
    D=[];r=frozenset('a'*i for i in range(1,6) if mask is not None and mask>>i&1)
    for w in C:
        r=add(D,r,w,mask)
        if r is None:return None
        D.append(w)
    return r
def pure_mask(R):return sum(1<<len(r) for r in R if r.count('b')==0)
def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)
def bases(rs=3,d=5):
    V=[('a'*l+'b'+'a'*(a-l),a) for a in range(1,d+1) for l in range(a+1)]
    def dfs(i,C,R,used):
        if tuple(sorted(map(enc,C)))<=tuple(sorted(enc(w[::-1]) for w in C)):yield tuple(C)
        for k in range(i,len(V)):
            w,a=V[k]
            if a<=rs and a in used:continue
            T=add(C,R,w)
            if T is not None:yield from dfs(k+1,C+[w],T,used|{a})
    return list(dfs(0,[],frozenset(),set()))
def sym(mask,k):
    return all(((mask>>i)&1)==((mask>>(k-i))&1) for i in range(1,6) if 1<=k-i<=5)
def safe(f,r):return next(k for k in range(6,11) if sym(f,k) or sym(r,k))
MASKS=[]
for m in product(range(3),repeat=5):
    f=sum(1<<i for i,x in enumerate(m,1) if x==1);r=sum(1<<i for i,x in enumerate(m,1) if x==2)
    k=safe(f,r)
    if k>6:MASKS.append((f,r,k))

def words(a,b):
    for pos in combinations(range(a+b),a):
        w=['b']*(a+b)
        for p in pos:w[p]='a'
        yield ''.join(w)
POOL=[w for a in range(1,6) for b in range(2,5) for w in words(a,b)]
if __name__=='__main__':
    start=time.time();bs=bases();print('bases',len(bs),'long masks',Counter(k for _,_,k in MASKS),flush=True)
    hist=Counter();bad=Counter();n=0;rows=[]
    for i,B in enumerate(bs):
        C=list(B)+['bb'];rev=[w[::-1] for w in C]
        f0=sp(C);r0=sp(rev)
        assert f0 is not None and r0 is not None
        ff,rr=pure_mask(f0),pure_mask(r0)
        for f,r,k in MASKS:
            if ff&~f or rr&~r:continue
            n+=1
            F=sp(C,f);R=sp(rev,r)
            if F is None or R is None:bad[k]+=1;continue
            hist[k]+=1;rows.append((i,f,r,k))
    print('compatible',hist,'rejected',bad,'eligible',n,'time',time.time()-start)
    import json
    json.dump(rows,open('maskrows.json','w'))
