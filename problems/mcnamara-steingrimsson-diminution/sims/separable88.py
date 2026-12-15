#!/usr/bin/env python3
"""Independent exact census and reduced-tree normal-embedding checks (0-based words)."""
from functools import lru_cache
import argparse

def std(w):
    d={v:i for i,v in enumerate(sorted(w))}
    return tuple(d[v] for v in w)
def comp(w):return tuple(len(w)-1-x for x in w)
def direct(a,b):return a+tuple(x+len(a) for x in b)
@lru_cache(None)
def blocks(p):
    out=[]; start=0; mx=-1
    for i,x in enumerate(p):
        mx=max(mx,x)
        if mx==i:
            out.append(tuple(x-start for x in p[start:i+1]));start=i+1
    return tuple(out)
@lru_cache(None)
def sep(n):
    if n==0:return ((),)
    if n==1:return ((0,),)
    plus={direct(a,b) for k in range(1,n) for a in sep(k) for b in sep(n-k)}
    return tuple(sorted(plus|{comp(p) for p in plus}))
@lru_cache(None)
def tree(p):
    if len(p)==1:return (0,())
    b=blocks(p)
    if len(b)>1:return (1,tuple(tree(q) for q in b))
    b=blocks(comp(p));assert len(b)>1,p
    return (-1,tuple(tree(comp(q)) for q in b))
@lru_cache(None)
def leaves(t):return 1 if t[0]==0 else sum(map(leaves,t[1]))
def runs(t,start=0):
    if t[0]==0:return
    children=t[1]; offsets=[start]
    for c in children:offsets.append(offsets[-1]+leaves(c))
    i=0
    while i<len(children):
        j=i+1
        while j<len(children) and children[j]==children[i]:j+=1
        if j-i>=2 and leaves(children[i])>=3:yield offsets[i],leaves(children[i]),j-i
        i=j
    for i,c in enumerate(children):yield from runs(c,offsets[i])
def run_count(s,t):
    r=len(t)-len(s);assert r>=3 and s
    hits=[k for i,m,k in runs(tree(t)) if m==r and std(t[:i]+t[i+m:])==s]
    assert len(set(hits))<=1,(s,t,hits)
    return hits[0] if hits else 1

def patterns(t):
    n=len(t);return [std(tuple(t[i] for i in range(n) if mask>>i&1)) for mask in range(1<<n)]
def direct_components(pm,embeddings,n):
    """Exact atom/coatom incidence via Boolean intervals of all embeddings."""
    full=(1<<n)-1;ids={};parent=[]
    def get(x):
        if x not in ids:ids[x]=len(parent);parent.append(len(parent))
        return ids[x]
    def root(x):
        while x!=parent[x]:parent[x]=parent[parent[x]];x=parent[x]
        return x
    def join(x,y):
        x,y=root(x),root(y)
        if x!=y:parent[y]=x
    for E in embeddings:
        miss=full^E; rem=miss; idsE=[]
        while rem:
            bit=rem&-rem; rem-=bit
            idsE.extend((get(pm[E|bit]),get(pm[full^bit])))
        for u in idsE[1:]:join(idsE[0],u)
    return len({root(u) for u in range(len(parent))})

def normal(t,mask,start=0,leader=True):
    n=leaves(t);used=bool(mask&(((1<<n)-1)<<start))
    if not used:
        if t[0]==0:return (1,0) if leader else None
        return (0,n) if not leader else None
    if t[0]==0:return (0,0)
    d=0;long=0;last=None
    for c in t[1]:
        z=normal(c,mask,start,c!=last)
        if z is None:return None
        d+=z[0];long=max(long,z[1]);start+=leaves(c);last=c
    return d,long

def witness(t,mask,start=0):
    """Construct rank>=3 duplicated-block obstruction from a long normal omission."""
    if t[0]==0 or not mask&(((1<<leaves(t))-1)<<start):return None
    last=None;earlier=None
    for c in t[1]:
        n=leaves(c);cm=((1<<n)-1)<<start
        if c!=last:earlier=None
        if mask&cm:earlier=cm
        elif n>=3 and earlier is not None:return mask|earlier,mask|earlier|cm
        w=witness(c,mask,start)
        if w is not None:return w
        start+=n;last=c
    return None
BAD={tuple(int(c)-1 for c in s) for s in ('231564','312645','321654','546213','465132','456123')}
def main(N):
    total=normal_total=witness_total=0;principal_bad={}
    for n in range(1,N+1):
        here=disc=signs=principal=0
        for t in sep(n):
            pm=patterns(t);emb={}
            for m,p in enumerate(pm):
                if p:emb.setdefault(p,[]).append(m)
            any_disc=False
            for s,ms in emb.items():
                r=n-len(s)
                if r>=3:
                    c=direct_components(pm,ms,n);pred=run_count(s,t)
                    assert c==pred,(s,t,c,pred)
                    here+=1;disc+=c>1;any_disc|=c>1
                for m in ms:
                    info=normal(tree(t),m)
                    if info is None:continue
                    normal_total+=1;d,long=info
                    if long>=3:
                        w=witness(tree(t),m);assert w is not None,(s,t,m,info)
                        lo,hi=w;lower,upper=pm[lo],pm[hi]
                        assert len(upper)-len(lower)>=3 and lo&m==m and hi&lo==lo
                        assert run_count(lower,upper)>1,(t,m,w,lower,upper)
                        witness_total+=1
                    else:
                        assert (d-r)%2==0,(s,t,m,info);signs+=1
            sub_bad=any(principal_bad[p] for p in emb if len(p)<n)
            principal_bad[t]=any_disc or sub_bad
            assert principal_bad[t]==bool(BAD.intersection(emb)),t
            principal+=principal_bad[t]
        total+=here
        print(f'n={n}: sep={len(sep(n))}, rank>=3 intervals={here}, disconnected={disc}, principal obstruction={principal}, short normal embeddings={signs}',flush=True)
    print(f'PASS {total} rank>=3 intervals, {normal_total} normal embeddings, {witness_total} long-omission witnesses',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=8);main(p.parse_args().n)
