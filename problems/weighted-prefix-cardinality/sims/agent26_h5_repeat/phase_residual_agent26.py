"""Phase-conditioned normalized gap residual search.
For fixed symmetric D not containing 0, arcs from input differences in
D union {0} must end in D for distinct equal-core realizations.
Ordinary marker-free dictionaries of B<=S admit b^M, M>2S, so only
the signs of differences 1..S matter. No extra research assumptions.
"""
import itertools
from functools import lru_cache

@lru_cache(None)
def parts(w):
    s=w.split('a');assert len(s)>=2
    return len(s[0]),tuple(map(len,s[1:-1])),len(s[-1])

HIT=()
def cancel(g,r,h,s,m,D):
    k=min(len(g),len(h))
    if g[:k]!=h[:k]:return None
    if len(g)==len(h):return None if (s-r)%m in D else HIT
    if len(g)>len(h):return g[k:],r,s
    return h[k:],s,r

def start(w,v,m,D):
    l,g,r=parts(w);L,h,s=parts(v)
    if (L-l)%m not in D and (L-l)%m!=0:return None
    return cancel(g,r,h,s,m,D)

def advance(state,w,m,D):
    g,r,s=state;l,h,t=parts(w)
    delta=g[0]-s-l
    if delta<0 or delta%m:return None
    return cancel(g[1:],r,h,t,m,D)

def add(C,R,w,m,D):
    """Incremental phase residual closure, None is an exact D contradiction."""
    Q=set(R);todo=[]
    def push(t):
        if t==HIT:return False
        if t is not None and t not in Q:Q.add(t);todo.append(t)
        return True
    for v in C:
        if not push(start(v,w,m,D)):return None
    for s in R:
        if not push(advance(s,w,m,D)):return None
    for s in todo:
        for v in itertools.chain(C,(w,)):
            if not push(advance(s,v,m,D)):return None
    return Q

def closure(C,m,D):
    R=set();base=[]
    for w in C:
        R=add(base,R,w,m,D)
        if R is None:return None
        base.append(w)
    return R

def graph(base,ws,m,D):
    words=[w for w in base if 'a' in w]+ws;n0=len(words)-len(ws)
    states={};queue=[]
    def state(s):
        if s is None:return -1
        if s==HIT:return -2
        if s not in states:states[s]=len(states);queue.append(s)
        return states[s]
    starts=[]
    for j,w in enumerate(words):
        for i,v in enumerate(words[:j]):
            t=state(start(v,w,m,D))
            if t!=-1:starts.append((i,j,t))
    edges=[]
    for s in queue:
        u=states[s]
        for i,w in enumerate(words):
            t=state(advance(s,w,m,D))
            if t!=-1 and t!=u:edges.append((u,i,t))
    return words,n0,states,starts,edges

def differences(m,S):
    """All possible relevant symmetric sets. For m=0 use safe M=2S+1."""
    M=m or 2*S+1
    ds=[{r,(-r)%M} for r in range(1,min(S,M//2)+1)]
    for mask in range(1<<len(ds)):
        D=frozenset(r for i,g in enumerate(ds) if mask>>i&1 for r in g)
        yield M,D

def phase_pool(base,ws,m,D,rs,typ):
    C=[w for w in base if 'a' in w];R=closure(C,m,D)
    if R is None:return None,None,None
    W=[];Rs=[]
    for w in ws:
        t=add(C,R,w,m,D)
        if t is not None:W.append(w);Rs.append(t)
    return W,R,Rs

def incompat(base,ws,Rs,m,D,rs,typ):
    C=[w for w in base if 'a' in w];adj=[0]*len(ws)
    for i,w in enumerate(ws):
        B=C+[w]
        for j,v in enumerate(ws[:i]):
            if (typ(w)==typ(v) and typ(w)[0]<=rs) or add(B,Rs[i],v,m,D) is None:
                adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def self_test():
    from residual_lrat import full_ud
    import random
    rng=random.Random(92655);count=0
    W=[''.join(w) for k in range(2,7) for w in itertools.product('ab',repeat=k)
       if 'a' in w and 'b' in w and w.count('b')<=4 and w.count('a')<=5]
    for m in [0,1,2,3,4,5]:
        for _ in range(500):
            C=rng.sample(W,rng.randrange(2,13))
            S=max(w.count('b') for w in C)
            u=full_ud(C+(['b'*m] if m else []))
            v=any(closure(C,M,D) is not None for M,D in differences(m,S))
            assert u==v,(m,C,u,v)
            if m==0:assert full_ud(C+['b'*(2*S+1)])==u
            count+=1
    print('PASS',count,'literal UD / phase residual comparisons')

if __name__=='__main__':self_test()
