#!/usr/bin/env python3
"""Rank-six all-bias frontier under per-type multiplicity <=2.

The rank-five companion supplies exact polynomial and greedy routines.
We close the entire degree<=5 graph, not a length-limited search.
Bitmask antichains record which positive ranks ever have multiplicity two.
"""
from array import array
from collections import Counter, deque, defaultdict
from functools import lru_cache
from math import comb
import rank_five_pareto121 as b

D = 6

@lru_cache(None)
def rows(w,j):
    if j==D:
        return ((w,),) if w<=2 else ()
    u=1<<(D-j)
    return tuple((n,)+v for n in range(min(1 if j==0 else 2,w//u)+1)
                 for v in rows(w-n*u,j+1))

def mask(v):
    return sum(1<<(j-1) for j in range(1,7) if v[j]==2)|(64 if v[0] else 0)

def graph():
    Q=[b.ROOT];ids={b.ROOT:0};offsets=array('I',[0])
    to=array('I');flag=array('B');term=defaultdict(list);cnt=Counter()
    for idx,s in enumerate(Q):
        for typ,t,v in b.successors(s):
            cnt[typ]+=1;fl=mask(v)
            if typ!='step':
                term[idx].append((typ,fl,v))
                continue
            k=ids.get(t)
            if k is None:
                k=len(Q);ids[t]=k;Q.append(t)
                assert len(Q)<=120310 # fail-closed, not a search cutoff
            to.append(k);flag.append(fl)
        offsets.append(len(to))
    assert len(Q)==120310
    assert cnt=={'step':461860,'fail':28,'overflow':12}
    return Q,offsets,to,flag,term

def insert(L,v):
    if any(u&v==u for u in L):return False
    L[:]=[u for u in L if v&u!=v];L.append(v);return True

def pareto(Q,offsets,to,flag,term,no_a):
    L=[None]*len(Q);L[0]=[0];dq=deque([(0,0)])
    term_min=defaultdict(list)
    while dq:
        s,c=dq.popleft()
        if c not in L[s]:continue
        for typ,fl,v in term.get(s,()):
            if no_a and fl&64:continue
            insert(term_min[typ],c|(fl&63))
        for i in range(offsets[s],offsets[s+1]):
            fl=flag[i]
            if no_a and fl&64:continue
            d=c|(fl&63);t=to[i]
            if L[t] is None:L[t]=[]
            if insert(L[t],d):dq.append((t,d))
    n=sum(map(len,(l for l in L if l is not None)))
    assert n==(82283 if no_a else 171871)
    assert dict(term_min)=={'fail':[1],'overflow':[1]}
    print('no_pure_a=',no_a,'labels=',n,'terminal minimal double masks=',dict(term_min))

WITNESS=[
    (0,0,0,0,0,0,0),
    (0,1,0,0,0,0,0),
    (0,1,1,0,0,0,0),
    (0,2,1,0,1,0,0),
    (0,2,1,0,1,0,0),
    (0,2,1,0,1,1,0),
    (0,0,0,0,0,1,0),
    (0,0,0,0,0,0,1),
]

def witness():
    s=b.ROOT
    for k,v in enumerate(WITNESS,1):
        assert v[0]==0
        assert all(c<=comb(k,j) if j<=k else c==0 for j,c in enumerate(v))
        assert not mask(v)&~1
        found=[(typ,t) for typ,t,w in b.successors(s) if w==v]
        assert len(found)==1
        typ,s=found[0]
        assert typ==('step' if k<len(WITNESS) else 'fail')
        print('witness depth',k,'row',v,'state',s)
    print('explicit no-pure-a rank-six obstruction verified')

def main():
    b.D=D;b.M=D-2;b.rows=rows
    Q,offsets,to,flag,term=graph()
    for no_a in (False,True):pareto(Q,offsets,to,flag,term,no_a)
    witness()
    print('PASS 120310 states, 461860 internal, 28 fail, 12 overflow; rank1 is the only minimal doubled type.')

if __name__=='__main__':main()
