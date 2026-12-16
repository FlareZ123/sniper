"""Exact certificate replay after scan.cpp's complete short/seven census.
Run in scanner output directory: python short_saving_certificate.py
SciPy/HiGHS proposes covers; every cover used is checked in integer arithmetic.
"""
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from functools import lru_cache
from pathlib import Path
import sys
import warnings
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
warnings.filterwarnings('ignore', message='Unrecognized options detected')
M=10567**3; N=629; BASE=3697; D=10**6
inv=[pow(x,-1,M) for x in range(BASE,BASE+N)]
def read(p):
    out=[]
    for line in Path(p).read_text().splitlines():
        k,*a=map(int,line.split())
        e=tuple(x-BASE for x in a)
        assert len(e)==k and e==tuple(sorted(set(e))) and all(0<=x<N for x in e)
        assert sum(inv[x] for x in e)%M==0
        out.append(e)
    return out
S=read('short.txt')
E=[e for p in sorted(Path('.').glob('seven-*.txt')) for e in read(p)]
assert Counter(map(len,S))=={5:1,6:76} and len(set(S))==77
assert len(E)==len(set(E))==6304 and all(len(e)==7 for e in E)
assert sum(inv)%M==0
n=len(S); W=[7-len(e) for e in S]
SM=[sum(1<<x for x in e) for e in S]; EM=[sum(1<<x for x in e) for e in E]
G=[sum(1<<j for j,f in enumerate(SM) if i!=j and e&f) for i,e in enumerate(SM)]
EA=np.array(E,dtype=np.int32)
def bits(mask):
    while mask:
        q=mask&-mask;yield q.bit_length()-1;mask^=q
@lru_cache(None)
def poly(mask):
    if not mask:return (1,)
    q=mask&-mask;C=q;todo=q
    while todo:
        q=todo&-todo;todo^=q;new=G[q.bit_length()-1]&mask&~C;C|=new;todo|=new
    if C!=mask:
        a,b=poly(C),poly(mask^C);z=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):z[i+j]+=x*y
        return tuple(z)
    v=max(bits(mask),key=lambda j:(mask&G[j]).bit_count());q=1<<v
    a,b=poly(mask^q),poly(mask&~(q|G[v]));z=list(a)+[0]*max(0,len(b)+W[v]-len(a))
    for i,x in enumerate(b):z[i+W[v]]+=x
    return tuple(z)
def enum(mask,s,chosen=()):
    if s==0:
        yield chosen;return
    if not mask or s>=len(poly(mask)) or not poly(mask)[s]:return
    v=max(bits(mask),key=lambda j:(mask&G[j]).bit_count());q=1<<v
    if s>=W[v]:yield from enum(mask&~(q|G[v]),s-W[v],chosen+(v,))
    yield from enum(mask^q,s,chosen)
def cover(ids):
    if not ids:return 0
    Z=EA[ids];m=len(Z)
    B=csr_matrix((np.ones(m*7),(np.repeat(np.arange(m),7),Z.ravel())),shape=(m,N))
    R=linprog(np.ones(N),A_ub=-B,b_ub=-np.ones(m),bounds=(0,1),method='highs',options={'threads':1})
    assert R.success and np.isfinite(R.x).all() and (R.x>=-1e-7).all() and (R.x<=1+1e-7).all()
    y=np.clip(np.ceil(R.x*D-1e-7),0,D).astype(np.int64)
    for j in np.nonzero(y[Z].sum(axis=1)<D)[0]:
        gap=D-int(y[Z[j]].sum())
        if gap>0:y[Z[j,0]]+=gap
    # Nonnegative bounded integers; 7*D and N*D fit int64.
    assert (y>=0).all() and (y<=D).all() and (y[Z].sum(axis=1)>=D).all()
    return int(y.sum())
branch_edge=tuple(x-BASE for x in (3893,3934,3951,3975,4169,4244,4308))
branch_id=E.index(branch_edge)
def check(item):
    s,A=item;used=sum(SM[j] for j in A)
    assert used.bit_count()==sum(len(S[j]) for j in A) and sum(W[j] for j in A)==s
    ids=[j for j,m in enumerate(EM) if not m&used];need=123-s-len(A)
    v=cover(ids)
    if v<need*D:return s,0,v-need*D
    # Exact disjunction: a packing contains the named edge, or not.
    assert branch_id in ids,(s,A,v,need)
    b=EM[branch_id]
    inc=D+cover([j for j in ids if not EM[j]&b]);exc=cover([j for j in ids if j!=branch_id])
    assert max(inc,exc)<need*D,(s,A,v,need,inc,exc)
    return s,1,max(inc,exc)-need*D
F=(1<<n)-1;p=poly(F)
assert len(p)-1==33 and p[25:]==(72842035111,18777994218,3843042917,606124818,70613948,5696956,285570,7154,46)
print('short saving polynomial tail',p[25:],flush=True)
# Optional slice for distributed/debug runs. No slice is full certificate replay.
SAVINGS=[33,32] if len(sys.argv)==1 else [int(sys.argv[1])]
for s in SAVINGS:
    P=list(enum(F,s));assert len(P)==p[s] and len(set(tuple(sorted(A)) for A in P))==p[s]
    if len(sys.argv)>2:P=P[int(sys.argv[2]):int(sys.argv[3])]
    count=branch=0;worst=-10**18
    with ThreadPoolExecutor(max_workers=4) as ex:
        for _,b,gap in ex.map(check,((s,A) for A in P)):
            count+=1;branch+=b;worst=max(worst,gap)
    print('saving',s,'checked',count,'two-way certificates',branch,'worst signed gap (millionths)',worst,flush=True)
    if len(sys.argv)==1:assert count==p[s]
