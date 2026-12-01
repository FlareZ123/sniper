"""Parsimonious 3CNF-to-321-avoiding Boolean mask compiler.
Run from the same directory as gridmask-agent11.py.
"""
from pathlib import Path
import importlib.util
from itertools import product, combinations
from collections import defaultdict
from random import Random
spec=importlib.util.spec_from_file_location('gridmask',Path(__file__).with_name('gridmask-agent11.py'))
g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
ALL=g.ALL; EQ=g.EQ
A3=('100000','011000','010100','001000','000001','001010')
B3=('100000','010100','000000','011000','000101','000010')
TRIPLES=set(product(range(2),repeat=3))

def exclusion3(m,k,excluded):
    flip=[EQ]*m
    for w,b in zip(range(k,k+3),excluded):
        if b==0: flip[w]={(0,1),(1,0)}
    F=g.unary(m,flip);G=g.guard(m)
    def local(mat):
        return g.blockdiag(m,[(i,('01','10')) for i in range(m) if not k<=i<k+3]+[(k,mat)])
    return [G,F,G,local(A3),local(B3),G,F,G]

def guard_unary(m,R):return [g.guard(m),g.unary(m,R),g.guard(m)]

def reset(m,w,value=None):
    R=[EQ]*m
    R[w]=ALL if value is None else {(b,value) for b in range(2)}
    return guard_unary(m,R)

def copy_bit(m,source,target):
    """Unique path overwrites target by source, at distance at most 2."""
    assert 1<=abs(source-target)<=2
    k=min(source,target)
    ts=reset(m,target)
    if abs(source-target)==1:
        for p in [(0,1),(1,0)]:ts+=g.exclusion(m,k,p)
    else:
        for p in sorted(TRIPLES):
            if p[0]!=p[2]:ts+=exclusion3(m,k,p)
    return ts

def swap_data(m,i):
    # Wires 2i and 2i+2 hold the neighboring data, 2i+1 is scratch.
    a,s,b=2*i,2*i+1,2*i+2
    return copy_bit(m,a,s)+copy_bit(m,b,a)+copy_bit(m,s,b)+reset(m,s,0)

def compile_cnf(v,clauses):
    """Each clause is a sequence of at most three signed 1-based literals."""
    assert v>=1
    m=2*v-1; order=list(range(1,v+1));ts=[g.guard(m)]
    R=[EQ if i%2==0 else {(0,0)} for i in range(m)]
    ts+=guard_unary(m,R) # Reject (not reset) nonzero initial scratch.
    for clause in clauses:
        assert len(clause)<=3 and all(1<=abs(x)<=v for x in clause)
        signs={abs(l):int(l<0) for l in clause}
        if any(-l in clause for l in clause):continue # tautology
        chosen=list(signs)
        for slot,name in enumerate(chosen):
            j=order.index(name)
            while j>slot:
                ts+=swap_data(m,j-1);order[j-1],order[j]=order[j],order[j-1];j-=1
        false=tuple(signs[x] for x in chosen)
        if len(chosen)==0:
            R=[EQ]*m;R[0]=set();ts+=guard_unary(m,R)
        elif len(chosen)==1:
            R=[EQ]*m;R[0]={(1-false[0],1-false[0])};ts+=guard_unary(m,R)
        elif len(chosen)==2:
            # Data are physical wires 0 and 2, scratch wire 1.
            for s in range(2):ts+=exclusion3(m,0,(false[0],s,false[1]))
        else:
            # Copy the first and third data to their adjacent scratch wires.
            # Physical wires 1,2,3 now hold the clause variables.
            ts+=copy_bit(m,0,1)+copy_bit(m,4,3)
            ts+=exclusion3(m,1,false)
            ts+=reset(m,1,0)+reset(m,3,0)
    if len(ts)%2:ts.append(g.guard(m))
    return m,ts

def fast_state_count(m,ts):
    N=2*m
    states=[tuple(2*i+b for i,b in enumerate(bits)) for bits in product(range(2),repeat=m)]
    dp={s:1 for s in states}
    for M in ts:
        allowed=[tuple(j for j,x in enumerate(row) if x) for row in M]
        nxt=defaultdict(int)
        for s,cnt in dp.items():
            a=sorted(set(range(N))-set(s))
            def visit(i,last,t):
                if i==m:nxt[t]+=cnt;return
                for j in allowed[a[i]]:
                    if j>last:visit(i+1,j,t+(j,))
            visit(0,-1,())
        dp=nxt
        if not dp:return 0
    return sum(dp.get(s,0) for s in states)

def brute_cnf(v,C):
    return sum(all(any((b[abs(l)-1]==1)==(l>0) for l in clause) for clause in C) for b in product(range(2),repeat=v))

if __name__=='__main__':
    import sys
    sys.setrecursionlimit(10000)
    states=list(combinations(range(6),3))
    split=[tuple(2*i+b for i,b in enumerate(bits)) for bits in product(range(2),repeat=3)]
    def ok(a,b,M):return all(M[x][y]=='1' for x,y in zip(sorted(set(range(6))-set(a)),b))
    for i,a in enumerate(split):
        for j,b in enumerate(split):
            assert sum(ok(a,t,A3) and ok(t,b,B3) for t in states)==int(i==j and i!=7)
    print('64 ternary transition counts verified',flush=True)
    for p in sorted(TRIPLES):
        ts=exclusion3(3,0,p)
        assert fast_state_count(3,ts)==7
        assert g.brute_mask(g.anchored_mask(3,ts))==7
    print('8 full anchored ternary exclusions verified',flush=True)
    rng=Random(513002);tested=0
    for v in range(1,6):
      for _ in range(16):
        C=[tuple(rng.choice((-1,1))*rng.randint(1,v) for _ in range(rng.randint(0,3))) for _ in range(rng.randint(0,8))]
        m,ts=compile_cnf(v,C)
        got=fast_state_count(m,ts);want=brute_cnf(v,C)
        assert got==want,(v,C,got,want)
        tested+=1
    # Nontrivial 3-literal clause with reordering and all signs.
    C=[(4,-2,1),(-4,3,-1),(2,3,-4),(1,-2)]
    m,ts=compile_cnf(4,C)
    assert fast_state_count(m,ts)==brute_cnf(4,C)
    print(tested+1,'3CNF compiler comparisons passed',flush=True)
