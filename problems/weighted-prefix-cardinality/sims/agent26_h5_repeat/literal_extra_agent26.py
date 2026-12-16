"""Exact finite dictionary capacity and repeated-type occupancy cuts."""
import numpy as np
from collections import defaultdict,Counter
from functools import lru_cache
import math
def literal_caps(words,I=12,T=8):
    """Count distinct literal strings in D*, not factorizations."""
    leaves=set(words);pref={''}
    for w in words:pref.update(w[:i] for i in range(1,len(w)+1))
    idx={};nodes=[];at={}
    for w in sorted(pref,key=lambda w:(-len(w),w)):
        sig=(w in leaves,at.get(w+'a',-1),at.get(w+'b',-1))
        if sig not in idx:idx[sig]=len(nodes);nodes.append(sig)
        at[w]=idx[sig]
    root=at[''];init=frozenset({root})
    states=[init];ids={init:0};edges=[];accept=[]
    for s in states:
        accept.append(root in s);row=[]
        for c in (1,2):
            nxt={nodes[w][c] for w in s};nxt.discard(-1)
            if any(nodes[w][0] for w in nxt):nxt.add(root)
            nxt=frozenset(w for w in nxt if nodes[w][1]>=0 or nodes[w][2]>=0)
            if not nxt:row.append(-1);continue
            if nxt not in ids:ids[nxt]=len(states);states.append(nxt)
            row.append(ids[nxt])
        edges.append(row)
        if len(states)>10000:return None
    n=len(states);E=np.array(edges);A=np.zeros((I+1,T+1,n),dtype=np.int64);A[0,0,0]=1
    src=[np.flatnonzero(E[:,c]>=0) for c in range(2)]
    dst=[E[src[c],c] for c in range(2)]
    cap=np.zeros((I+1,T+1),dtype=np.int64);acc=np.array(accept,dtype=bool)
    for i in range(I+1):
        for t in range(T+1):
            a=A[i,t];cap[i,t]=a[acc].sum()
            assert 0<=cap[i,t]<=math.comb(i+t,i)
            if i<I:np.add.at(A[i+1,t],dst[0],a[src[0]])
            if t<T:np.add.at(A[i,t+1],dst[1],a[src[1]])
    return cap
def repeated_type_cuts(R,base,ws,m,counts,info,frac,cap=None,I=12,T=8):
    """Disjoint families using only one candidate signature type.
    Each count f_tau(q) is a polynomial with nonnegative coefficients.
    At integers q, a secant between q0 and q0+1 is a global lower bound.
    """
    sig=tuple(sorted(info(w) for w in base if 'a' in w));old=counts(sig,m,I,T)
    groups=defaultdict(list)
    for i,w in enumerate(ws):groups[info(w)].append(i)
    literal=defaultdict(list)
    for k,ids in groups.items():literal[k[:2]].extend(ids)
    modes=[(0,literal)]
    if m:modes.append((1,groups))
    nnew=0
    for mode,G in modes:
        caps=cap if mode==0 and cap is not None else np.array(
            [[math.comb(i+t,i) if mode==0 else m*(math.comb(t+i-2,i-2) if i>=2 else int(i==1 and t==0))
              for t in range(T+1)] for i in range(I+1)],dtype=np.int64)
        mats=[];rhs=caps-old[mode]
        assert np.all(rhs[1:]>=0)
        for k,ids in G.items():
            q=min(len(ids),max(0,int(sum(frac[i] for i in ids))))
            rep=k if mode else (k[0],k[1],0,0)
            A=counts(tuple(sorted(sig+(rep,)*q)),m,I,T)[mode] if q else old[mode]
            B=counts(tuple(sorted(sig+(rep,)*(q+1))),m,I,T)[mode]
            slope=B-A;inter=A-old[mode]-q*slope
            assert np.all(slope>=0) and np.all(inter<=0)
            rhs=rhs-inter
            mats.append((ids,slope))
        for i in range(1,I+1):
            for t in range(T+1):
                row=np.zeros(len(ws),dtype=np.int64)
                for ids,A in mats:row[ids]=A[i,t]
                b=int(rhs[i,t])
                if float(row@frac)>b+1e-6:
                    nnew+=bool(R.add(row,b,('secant',mode,i,t)))
    counts.cache_clear()
    return nnew
def literal_conditioned_rows(R,base,ws,m,counts,info,I=12,T=8):
    cap=literal_caps(base+ws,I,T)
    if cap is None:return None
    sig=tuple(sorted(info(w) for w in base if 'a' in w));old=counts(sig,m,I,T)[0]
    assert np.all(old<=cap)
    ts=[info(w)[:2] for w in ws]
    data={}
    for a,b in set(ts):
        data[a,b]=counts(tuple(sorted(sig+((a,b,0,0),))),m,I,T)[0]-old
    mat=np.array([data[t] for t in ts]);rhs=cap-old
    for i in range(1,I+1):
        for t in range(T+1):
            row=mat[:,i,t];b=int(rhs[i,t])
            assert np.all(row>=0) and np.all(row<=b)
            R.add(row,b,('literal-language',i,t))
    counts.cache_clear()
    return cap
