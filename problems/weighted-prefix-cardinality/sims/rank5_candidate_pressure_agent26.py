"""Pressure automaton conditioned on an entire admissible finite low-degree pool.
For a finite set of allowed blocks of b-degree <= h, all blocks of higher
b-degree with at most d a's are allowed. Determinization uses trie suffix
minimization and dominance among high-block states.
"""
from rank5_t1_agent26 import F,certify
from functools import lru_cache

@lru_cache(maxsize=256)
def pool_automaton(words,h,d=5,cap=30000):
    # Bottom-up canonical trie nodes with equal continuation languages.
    leaves=set(words);pref={''}
    for w in words:pref.update(w[:i] for i in range(1,len(w)+1))
    index={};nodes=[];at={}
    for w in sorted(pref,key=lambda w:(-len(w),w)):
        sig=(w in leaves,at.get(w+'a',-1),at.get(w+'b',-1))
        if sig not in index:index[sig]=len(nodes);nodes.append(sig)
        at[w]=index[sig]
    root=at[''];init=(frozenset({(0,0)}),frozenset({root}))
    @lru_cache(None)
    def step(state,c):
        hi,lo=state;nxt=set();accept=False
        for a,b in hi:
            if c=='a':
                if a==d:continue
                aa,bb=a+1,b
            else:aa,bb=a,min(h+1,b+1)
            nxt.add((aa,bb));accept|=bb==h+1
        ln={nodes[w][2 if c=='b' else 1] for w in lo};ln.discard(-1)
        if accept or any(nodes[w][0] for w in ln):nxt.add((0,0));ln.add(root)
        least=d+1;keep=set()
        for a,b in sorted(nxt,key=lambda p:(-p[1],p[0])):
            if a<least:keep.add((a,b));least=a
        ln={w for w in ln if nodes[w][1]>=0 or nodes[w][2]>=0}
        if not keep and not ln:return None
        return frozenset(keep),frozenset(ln)
    states=[init];idx={init:0};rows=[]
    for st in states:
        row=[]
        for i in range(2*d+1):
            dst=step(st,'b')
            if dst is not None:
                if dst not in idx:
                    idx[dst]=len(states);states.append(dst)
                    if len(states)>cap:return None
                row.append((i,idx[dst]))
            st=step(st,'a')
            if st is None:break
        else:assert st is None or step(st,'b') is None
        rows.append(row)
    return rows

def extra_pressures(base,ws,s,xs):
    # j=5 => all types A<=5,B<=s have positive coefficient; full pool exact.
    rows=pool_automaton(tuple(sorted(base+ws)),s)
    if rows is None:return [],None
    pairs=[(x,certify(rows,x)) for x in xs]
    return pairs,len(rows)

# Exact LP augmentation; no solver result is accepted without integer dual verification.
from rank5_singleton_dual_agent26 import decode,pressures
import rank5_singleton_dual_agent26 as dual

@lru_cache(maxsize=256)
def poolpairs(pool,h):
    rows=pool_automaton(pool,h,cap=3000 if h==2 else 10000)
    if rows is None:return ()
    xs=[F(2,3),F(3,5),F(7,10),F(3,4),F(4,5)]
    if h>=3:xs += [F(17,20),F(1,2)]
    return tuple((x,certify(rows,x)) for x in xs)

def augment(case,result,all_degrees=False):
    ok,bound,k,num,info=result
    if ok or info is None or info[3] is None:return result
    ids,j,s,B=case;R,E,r,L=info;base=list(map(decode,ids));assert j==5 and s>=2
    for h in (range(2,s+1) if all_degrees else [2]):
        pool=tuple(sorted(w for w in base+R.words if w.count('b')<=h))
        scale=10**9
        for x,y in poolpairs(pool,h):
            budget=1-sum(x**w.count('a')*y**w.count('b') for w in base)
            R.add([int(scale*x**i*y**t) for i,t in R.types],int(scale*budget),f'pool{h}')
        r,bound,L=R.lp()
        if bound is not None and bound<B+1:return True,bound,k,len(R.rows),None
        if not r.success:break
    return False,bound,k,len(R.rows),(R,E,r,L)

original=dual.solve

def solve(case,pro,rounds=10,detail=False,excluded=()):
    return augment(case,original(case,pro,rounds,detail,excluded))
