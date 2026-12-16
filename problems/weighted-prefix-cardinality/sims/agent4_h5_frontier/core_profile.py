"""Exact normalized-core language capacity and single-signature occupancy.
Each input phase admits at most one normalized realization for a row-functional
bb code. All capacities are counts of distinct observable gap tuples, not paths.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
import numpy as np
from markov_returns import info


def profile(w):
    a,l,h,r=info(w);return a,l+sum(h)+r,l,r


def capacity(W,N,T):
    """cap[p,q,n,b], q=0/1 output parity, 2=any output. Exact subset DFA."""
    W=list(map(info,W));keys={((),r) for a,l,h,r in W}
    for a,l,h,r in W:
        keys.update((h[k:],r) for k in range(len(h)))
    states=sorted(keys);ix={z:i for i,z in enumerate(states)};K=len(states)
    W=[(l,h,r) for a,l,h,r in W];edges=[[0]*(T+1) for i in states]
    for i,(h,r) in enumerate(states):
        if h:
            if h[0]<=T:edges[i][h[0]]=1<<ix[(h[1:],r)]
        else:
            for l,g,s in W:
                for j in range(r+l,T+1,2):edges[i][j]|=1<<ix[(g,s)]
    accept=[sum(1<<i for i,(h,r) in enumerate(states) if not h and r%2==q) for q in (0,1)];accept.append(accept[0]|accept[1])
    @lru_cache(None)
    def move(z,j):
        v=0
        while z:
            t=z&-z;i=t.bit_length()-1;z^=t;v|=edges[i][j]
        return v
    cap=np.zeros((2,3,N+1,T+1),dtype=np.int64)
    for p in (0,1):
        init=0
        for l,h,r in W:
            if l%2==p:init|=1<<ix[(h,r)]
        if not init:continue
        cur={(init,0):1}
        for n in range(1,N+1):
            nxt=defaultdict(int)
            for (z,b),cnt in cur.items():
                for q,m in enumerate(accept):
                    if z&m:cap[p,q,n,b]+=cnt
                if n<N:
                    for j in range(T-b+1):
                        u=move(z,j)
                        if u:nxt[u,b+j]+=cnt
            cur=nxt
    return cap


def counts(P,N,T):
    """Normalized list generating function; P is multiset of (a,b,l,r)."""
    assert N+T<40 # exact counts fit int64 for the UD input families below
    I=np.zeros((N+1,T+1),dtype=np.int64);I[0,0]=1
    types=Counter((a,b) for a,b,l,r in P);types[0,2]+=1 # marker bb
    for b in range(1,T+1):
        for (a,k),m in types.items():
            if k<=b and a<=N:I[a:,b]+=m*I[:N+1-a,b-k]
    ans=np.zeros((2,3,N+1,T+1),dtype=np.int64)
    for a,b,l,r in P:
        if a<=N and b-l-r<=T:ans[l%2,r%2,a,b-l-r]+=1
    first=Counter((a,b-l,l%2) for a,b,l,r in P)
    last=Counter((a,b-r,r%2) for a,b,l,r in P)
    for (a,b,p),m in first.items():
        for (c,d,q),k in last.items():
            e=a+c;f=b+d
            if e<=N and f<=T:ans[p,q,e:,f:]+=m*k*I[:N+1-e,:T+1-f]
    ans[:,2]=ans[:,0]+ans[:,1]
    return ans


def rows(F,V,N=10,T=6):
    """Each row comes from disjoint lists over F plus one candidate.
    Integer coefficient and right side; only nontrivial rows returned."""
    cap=capacity(F+V,N,T);P=list(map(profile,F));fixed=counts(P,N,T);rhs=cap-fixed
    assert np.all(rhs>=0),(F,N,T)
    typ=list(map(profile,V));types=list(dict.fromkeys(typ));ti={p:i for i,p in enumerate(types)}
    coeff=np.stack([counts(P+[p],N,T)-fixed for p in types],axis=-1)
    assert np.all(coeff>=0)
    ix=[ti[p] for p in typ];multip=np.bincount(ix,minlength=len(types))
    for key in zip(*np.where(coeff@multip>rhs)):
        yield coeff[key][ix].tolist(),int(rhs[key]),tuple(int(i) for i in key)


def test():
    from fast_graph import graph,valid
    from screen import typ
    import random
    random.seed(42022335);tests=0
    W=[''.join(w) for k in range(2,9) for w in product('ab',repeat=k) if 1<=w.count('a')<=5 and 1<=w.count('b')<=3]
    for k in range(200):
        F=[]
        for w in random.sample(W,30):
            if valid(F+[w],3):F.append(w)
        N,T=8,5
        cap=capacity(F,N,T);cnt=counts(list(map(profile,F)),N,T)
        assert np.array_equal(cap,cnt),(F,np.argwhere(cap!=cnt))
        tests+=1
    print('PASS',tests,'exact normalized profile comparisons')
if __name__=='__main__':test()
